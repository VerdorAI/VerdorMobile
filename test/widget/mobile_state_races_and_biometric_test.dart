/// `[MOB-03 & MOB-04]` 会话/通知/跨机二级页竞态防护、回调释放与高危审批生物识别 `&&` 门禁测试（`<= 400` 行）。
library;

import 'dart:async';
import 'dart:io';

import 'package:fixnum/fixnum.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:grpc/grpc.dart';
import 'package:verdor_mobile/core/gen/verdor/core/v1/node.pbgrpc.dart' as nodev1;
import 'package:verdor_mobile/core/gen/verdor/core/v1/notice.pbgrpc.dart' as noticev1;
import 'package:verdor_mobile/core/gen/verdor/core/v1/project.pbgrpc.dart' as projv1;
import 'package:verdor_mobile/core/gen/verdor/core/v1/session.pbgrpc.dart' as sessionv1;
import 'package:verdor_mobile/core/gen/verdor/core/v1/usage.pbgrpc.dart' as usagev1;
import 'package:verdor_mobile/domain/approval/approval_models.dart';
import 'package:verdor_mobile/domain/timeline/timeline_models.dart';
import 'package:verdor_mobile/features/state/preferences_state.dart';
import 'package:verdor_mobile/features/state/projects_state.dart';
import 'package:verdor_mobile/features/state/usage_state.dart';
import 'package:verdor_mobile/features/workspace_state.dart';
import 'package:verdor_mobile/platform/platform_ports.dart';
import 'package:verdor_mobile/transport/device_connection_manager.dart';
import 'package:verdor_mobile/transport/grpc_channel_factory.dart';
import 'package:verdor_mobile/transport/hub_oauth_service.dart';
import 'package:verdor_mobile/transport/hub_relay_client.dart';
import 'package:verdor_mobile/transport/transport_contracts.dart';

EndpointProfile _devProfile(String id, String name, int port, String fp) => EndpointProfile(
  daemonId: id,
  displayName: name,
  routeMode: ConnectionRouteMode.directTls,
  endpoint: '127.0.0.1:$port',
  pinnedFingerprintHex: fp,
);

void main() {
  test(
    'MOB-03 & MOB-04：selectSession 慢回包防串台、archive 停流、afterNoticeId 续订、跨机二级页防覆写与生物识别 && 门禁',
    () async {
      final ctl = _RaceGrpcController();
    final server = Server.create(
      services: [ctl, _RaceProjectService(ctl), _RaceSessionService(ctl), _RaceNoticeService(ctl), _RaceUsageService(ctl)],
    );
      final serverReady = Completer<void>();
      runZonedGuarded(() async {
        await server.serve(address: InternetAddress.loopbackIPv4, port: 0);
        serverReady.complete();
      }, (Object _, StackTrace _) {});
      await serverReady.future;

      final storage = InMemorySecureStorage();
      final bioSpy = _SpyBiometricPort();
      final manager = _LoopbackConnectionManager(
        port: server.port!,
        trustStore: TofuTrustStore(storage),
        oauthService: HubOAuthService(),
      );
      final container = ProviderContainer(
        overrides: [
          mobileRuntimeServicesProvider.overrideWithValue(
            MobileRuntimeServices(
              storage: storage,
              biometric: bioSpy,
              systemLink: _EmptySystemLink(),
              oauthService: manager.oauthService,
              trustStore: manager.trustStore,
              connectionManager: manager,
            ),
          ),
        ],
      );

      try {
        final wsNotifier = container.read(mobileWorkspaceProvider.notifier);
        await Future<void>.delayed(const Duration(milliseconds: 30));
        expect(HubRelayClient.onConnectPreferredDetected, isNotNull);

        await wsNotifier.addDevice(
          _devProfile('dev-a', '开发机 A', 4820, 'aa'),
          directCredential: 'vdir_dev_a',
        );
        expect(
          container.read(mobileWorkspaceProvider).connectionStatus,
          DeviceConnectionStatus.connected,
        );

        // 1. selectSession 竞态：先请求慢会话 sess-slow，立即切至快会话 sess-fast；慢回包不得覆写
        final slowSelect = wsNotifier.selectSession('sess-slow');
        await Future<void>.delayed(const Duration(milliseconds: 20));
        await wsNotifier.selectSession('sess-fast');
        ctl.slowSnapshotCompleter.complete();
        await slowSelect;

        final afterRace = container.read(mobileWorkspaceProvider);
        expect(afterRace.activeSessionId, 'sess-fast');
        expect((afterRace.timeline.single as AssistantMarkdownItem).markdown, '快会话正文');

        // 2. MOB-04 生物识别 && 门禁：低风险不拦截，高风险默认拦截，关闭开关后高风险免拦截
        expect(bioSpy.authCalls, 0);
        await wsNotifier.decideApproval('appr-low', allow: true);
        expect(bioSpy.authCalls, 0);
        expect(
          container
              .read(mobileWorkspaceProvider)
              .approvals
              .firstWhere((a) => a.approvalId == 'appr-low')
              .state,
          ApprovalDecisionState.allowed,
        );
        await wsNotifier.decideApproval('appr-high-1', allow: true);
        expect(bioSpy.authCalls, 1);

        await container
            .read(mobilePreferencesProvider.notifier)
            .setBiometricRequired(false);
        await wsNotifier.decideApproval('appr-high-2', allow: true);
        expect(bioSpy.authCalls, 1);

        // 3. archiveSession 归档当前活跃会话时立即清理时间线并取消流监听
        await wsNotifier.archiveSession('sess-fast');
        expect(container.read(mobileWorkspaceProvider).activeSessionId, isEmpty);
        expect(container.read(mobileWorkspaceProvider).timeline, isEmpty);

        // 4. Notice 流单流正常结束后重订时携带单调 _lastNoticeId (77)
        await Future<void>.delayed(const Duration(milliseconds: 2250));
        expect(ctl.observedAfterNoticeIds, contains(77));

        // 5. 跨电脑切换与断连时 Usage 与 Projects 立即清空旧数据并丢弃上一台电脑慢回包
        final usageNotifier = container.read(mobileUsageProvider.notifier);
        final projectsNotifier = container.read(mobileProjectsProvider.notifier);
        await Future.wait([usageNotifier.load(), projectsNotifier.load()]);
        expect(container.read(mobileProjectsProvider).projects, isNotEmpty);

        ctl.serverTag = 'OLD-A';
        ctl.turnCount = 11;
        ctl.holdSubpageRpcs = true;
        final pendingUsage = usageNotifier.load();
        final pendingProjects = projectsNotifier.load();
        await Future<void>.delayed(const Duration(milliseconds: 20));

        ctl.holdSubpageRpcs = false;
        ctl.serverTag = 'NEW-B';
        ctl.turnCount = 88;
        final switchFuture = wsNotifier.addDevice(
          _devProfile('dev-b', '开发机 B', 4821, 'bb'),
          directCredential: 'vdir_dev_b',
        );
        await Future<void>.delayed(const Duration(milliseconds: 20));
        ctl.heldUsageCompleter.complete();
        ctl.heldProjectsCompleter.complete();
        await switchFuture;
        await Future.wait([pendingUsage, pendingProjects]);
        await Future<void>.delayed(const Duration(milliseconds: 50));

        final bProjects = container.read(mobileProjectsProvider).projects;
        expect(bProjects, isNotEmpty);
        for (final p in bProjects) {
          expect(p.machineName, '开发机 B');
          expect(p.displayName, 'Repo-NEW-B');
        }
        expect(container.read(mobileUsageProvider).overview.dailyTrend.single.sessionsCount, 88);

        await wsNotifier.removeDirectDevice('dev-b');
        await wsNotifier.removeDirectDevice('dev-a');
        expect(container.read(mobileProjectsProvider).projects, isEmpty);
        expect(container.read(mobileUsageProvider).overview.dailyTrend, isEmpty);

        // 6. 销毁容器时清理 HubRelayClient.onConnectPreferredDetected 闭包引用
        ctl.stopping = true;
        container.dispose();
        expect(HubRelayClient.onConnectPreferredDetected, isNull);
      } finally {
        ctl.stopping = true;
        await Future<void>.delayed(const Duration(milliseconds: 80));
        await manager.closeAllChannels();
        await manager.dispose();
        await server.shutdown().timeout(
          const Duration(milliseconds: 400),
          onTimeout: () {},
        );
      }
    },
  );
}

class _LoopbackConnectionManager extends DeviceConnectionManager {
  _LoopbackConnectionManager({
    required this.port,
    required super.trustStore,
    required super.oauthService,
  });

  final int port;
  final List<ClientChannel> _channels = <ClientChannel>[];

  Future<void> closeAllChannels() async {
    for (final ch in _channels) {
      try {
        await ch.terminate();
      } catch (_) {}
    }
    _channels.clear();
  }

  @override
  Future<ActiveDaemonConnection> connect({
    required EndpointProfile profile,
    HubSessionRecord? hubSession,
    Future<void> Function(HubSessionRecord updated)? onHubSessionRefreshed,
    void Function(int rttMs)? onPingRtt,
    void Function(Object? reason)? onDisconnected,
    String clientId = 'verdor-mobile',
    String clientDeviceName = '幽篁移动端',
    String? directBearerToken,
  }) async {
    final ch = GrpcChannelFactory.createInsecureLoopbackChannel(port: port);
    _channels.add(ch);
    return ActiveDaemonConnection(profile: profile, channel: ch, daemonVersion: '0.9.5', latencyMs: 6);
  }
}

class _SpyBiometricPort implements BiometricPort {
  int authCalls = 0;
  @override
  Future<bool> canAuthenticate() async => true;
  @override
  Future<bool> authenticate({required String reason}) async => ++authCalls > 0;
}

class _EmptySystemLink implements SystemLinkPort {
  @override
  Future<bool> openExternalUrl(String url) async => true;
  @override
  Future<String?> getInitialDeepLink() async => null;
  @override
  Stream<String> get onDeepLink => const Stream<String>.empty();
}

class _RaceGrpcController extends nodev1.NodeServiceBase {
  final Completer<void> slowSnapshotCompleter = Completer<void>();
  final Completer<void> heldUsageCompleter = Completer<void>();
  final Completer<void> heldProjectsCompleter = Completer<void>();
  final List<int> observedAfterNoticeIds = <int>[];
  String serverTag = 'INIT-A';
  int turnCount = 5;
  bool holdSubpageRpcs = false;
  bool stopping = false;

  @override
  Future<nodev1.HandshakeResponse> handshake(ServiceCall c, nodev1.HandshakeRequest r) async =>
      nodev1.HandshakeResponse(daemonId: 'dev', daemonVersion: '0.9.5');
  @override
  Future<nodev1.ListHarnessesResponse> listHarnesses(ServiceCall c, nodev1.ListHarnessesRequest r) async =>
      nodev1.ListHarnessesResponse();
  @override
  dynamic noSuchMethod(Invocation i) => super.noSuchMethod(i);
}

class _RaceProjectService extends projv1.ProjectServiceBase {
  _RaceProjectService(this._ctl);
  final _RaceGrpcController _ctl;

  @override
  Future<projv1.ListProjectsResponse> listProjects(ServiceCall c, projv1.ListProjectsRequest r) async =>
      projv1.ListProjectsResponse();
  @override
  Future<projv1.InspectRegisteredRepoResponse> inspectRegisteredRepo(ServiceCall c, projv1.InspectRegisteredRepoRequest r) async =>
      projv1.InspectRegisteredRepoResponse();
  @override
  Future<projv1.ListRegisteredReposResponse> listRegisteredRepos(
    ServiceCall c,
    projv1.ListRegisteredReposRequest r,
  ) async {
    final tag = _ctl.serverTag;
    if (_ctl.holdSubpageRpcs && !_ctl.heldProjectsCompleter.isCompleted) {
      await _ctl.heldProjectsCompleter.future;
    }
    return projv1.ListRegisteredReposResponse(
      repos: [projv1.RegisteredRepo(repoId: 'r-$tag', displayName: 'Repo-$tag', originRootPath: '/repo/$tag')],
    );
  }

  @override
  dynamic noSuchMethod(Invocation i) => super.noSuchMethod(i);
}

class _RaceSessionService extends sessionv1.SessionServiceBase {
  _RaceSessionService(this._ctl);
  final _RaceGrpcController _ctl;

  @override
  Future<sessionv1.ListSessionsResponse> listSessions(ServiceCall c, sessionv1.ListSessionsRequest r) async =>
      sessionv1.ListSessionsResponse(
        sessions: [
          sessionv1.SessionSummary(sessionId: 'sess-fast', title: '快会话'),
          sessionv1.SessionSummary(sessionId: 'sess-slow', title: '慢会话'),
        ],
      );

  @override
  Future<sessionv1.GetSessionSnapshotResponse> getSessionSnapshot(
    ServiceCall c,
    sessionv1.GetSessionSnapshotRequest r,
  ) async {
    if (r.sessionId == 'sess-slow') await _ctl.slowSnapshotCompleter.future;
    final text = r.sessionId == 'sess-slow' ? '迟到的慢会话正文' : '快会话正文';
    return sessionv1.GetSessionSnapshotResponse(
      session: sessionv1.SessionSummary(sessionId: r.sessionId),
      latestSeq: Int64(2),
      messages: [
        sessionv1.StoredMessage(
          messageId: 'm-${r.sessionId}',
          seq: Int64(2),
          role: sessionv1.MessageRole.MESSAGE_ROLE_ASSISTANT,
          blocks: [sessionv1.ContentBlock(text: sessionv1.TextContentBlock(text: text))],
        ),
      ],
      pendingApprovals: [
        for (final (id, tool) in [('appr-low', 'read_file'), ('appr-high-1', 'bash'), ('appr-high-2', 'git_push')])
          sessionv1.PendingApproval(approvalId: id, sessionId: r.sessionId, toolName: tool),
      ],
    );
  }

  @override
  Stream<sessionv1.SessionServerFrame> watchSession(ServiceCall c, sessionv1.WatchSessionRequest r) async* {
    await Future<void>.delayed(const Duration(milliseconds: 20));
    yield sessionv1.SessionServerFrame(
      sessionId: r.sessionId,
      seq: r.afterSeq,
      heartbeat: sessionv1.SessionHeartbeatEvent(latestSeq: r.afterSeq),
    );
    while (!c.isCanceled && !_ctl.stopping) {
      await Future<void>.delayed(const Duration(milliseconds: 40));
    }
  }

  @override
  Future<sessionv1.UpdateSessionMetadataResponse> updateSessionMetadata(ServiceCall c, sessionv1.UpdateSessionMetadataRequest r) async =>
      sessionv1.UpdateSessionMetadataResponse(session: sessionv1.SessionSummary(sessionId: r.sessionId));
  @override
  Future<sessionv1.ArchiveSessionResponse> archiveSession(ServiceCall c, sessionv1.ArchiveSessionRequest r) async =>
      sessionv1.ArchiveSessionResponse();
  @override
  Future<sessionv1.SendSessionCommandResponse> sendSessionCommand(ServiceCall c, sessionv1.SendSessionCommandRequest r) async =>
      sessionv1.SendSessionCommandResponse(seq: Int64(3));
  @override
  dynamic noSuchMethod(Invocation i) => super.noSuchMethod(i);
}

class _RaceNoticeService extends noticev1.NoticeServiceBase {
  _RaceNoticeService(this._ctl);
  final _RaceGrpcController _ctl;

  @override
  Stream<noticev1.NoticeFrame> watchNotices(ServiceCall c, noticev1.WatchNoticesRequest r) async* {
    await Future<void>.delayed(const Duration(milliseconds: 20));
    _ctl.observedAfterNoticeIds.add(r.afterNoticeId.toInt());
    if (r.afterNoticeId == Int64.ZERO) {
      yield noticev1.NoticeFrame(noticeId: Int64(77));
      await Future<void>.delayed(const Duration(milliseconds: 20));
      return;
    }
    yield noticev1.NoticeFrame(noticeId: r.afterNoticeId, heartbeat: noticev1.NoticeHeartbeat());
    while (!c.isCanceled && !_ctl.stopping) {
      await Future<void>.delayed(const Duration(milliseconds: 40));
    }
  }
}

class _RaceUsageService extends usagev1.UsageServiceBase {
  _RaceUsageService(this._ctl);
  final _RaceGrpcController _ctl;

  @override
  Future<usagev1.GetUsageOverviewResponse> getUsageOverview(ServiceCall c, usagev1.GetUsageOverviewRequest r) async {
    final turns = _ctl.turnCount;
    if (_ctl.holdSubpageRpcs && !_ctl.heldUsageCompleter.isCompleted) {
      await _ctl.heldUsageCompleter.future;
    }
    return usagev1.GetUsageOverviewResponse(
      dailyBuckets: [usagev1.UsageDailyBucket(dayKey: '2026-12-26', turnCount: turns)],
    );
  }

  @override
  dynamic noSuchMethod(Invocation i) => super.noSuchMethod(i);
}
