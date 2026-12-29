/// 移动端 `edit_diff_changed` 通知原地更新、单调防回退与零 `ListSessions` 回声风暴测试（`design/0098`，`spec/0003` <= 400 行）。
library;

import 'dart:async';
import 'dart:io';

import 'package:fixnum/fixnum.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:grpc/grpc.dart';
import 'package:verdor_mobile/core/gen/verdor/core/v1/common.pb.dart'
    as commonpb;
import 'package:verdor_mobile/core/gen/verdor/core/v1/node.pbgrpc.dart'
    as nodev1;
import 'package:verdor_mobile/core/gen/verdor/core/v1/notice.pbgrpc.dart'
    as noticev1;
import 'package:verdor_mobile/core/gen/verdor/core/v1/project.pbgrpc.dart'
    as projv1;
import 'package:verdor_mobile/core/gen/verdor/core/v1/session.pbgrpc.dart'
    as sessionv1;
import 'package:verdor_mobile/features/workspace_state.dart';
import 'package:verdor_mobile/platform/platform_ports.dart';
import 'package:verdor_mobile/transport/device_connection_manager.dart';
import 'package:verdor_mobile/transport/grpc_channel_factory.dart';
import 'package:verdor_mobile/transport/hub_oauth_service.dart';
import 'package:verdor_mobile/transport/transport_contracts.dart';

noticev1.NoticeFrame _diffNotice(
  int id, {
  String sessionId = 'sess-1',
  String action = 'edit_diff_changed',
  int? additions,
  int? deletions,
  int? files,
  int? updatedMs,
}) => noticev1.NoticeFrame(
  noticeId: Int64(id),
  sessionChanged: noticev1.SessionChangedNotice(
    sessionId: sessionId,
    action: action,
    editDiff: updatedMs == null
        ? null
        : commonpb.SessionEditDiffSummary(
            additions: additions ?? 0,
            deletions: deletions ?? 0,
            filesChanged: files ?? 0,
            updatedUnixMs: Int64(updatedMs),
          ),
  ),
);

void main() {
  test('edit_diff_changed 原地单调更新且零次触发 listSessions，turn_settled 平滑兼容防旧包回弹', () async {
    final env = await _EditDiffNoticeTestEnv.start();
    try {
      await env.connectDirect();
      await _waitUntil(
        () =>
            env.state.connectionStatus == DeviceConnectionStatus.connected &&
            env.state.sessions.length == 1 &&
            env.noticeSvc.watchStarted,
      );

      final baselineListCalls = env.sessionSvc.listSessionsCalls;
      expect(baselineListCalls, greaterThanOrEqualTo(1));

      var stateEmissions = 0;
      final sub = env.container.listen(
        mobileWorkspaceProvider,
        (_, _) => stateEmissions++,
      );
      addTearDown(sub.close);

      // 1. 推送非零活跃 edit_diff_changed：原地更新 state.sessions 与 activeSession。
      env.noticeSvc.push(
        _diffNotice(10, additions: 48, deletions: 12, files: 3, updatedMs: 1000),
      );
      await _waitUntil(() => env.state.sessions.first.editDiffAdditions == 48);
      expect(env.state.sessions.first.editDiffDeletions, 12);
      expect(env.state.sessions.first.editDiffFiles, 3);
      expect(env.state.sessions.first.editDiffUpdatedUnixMs, 1000);
      expect(env.state.activeSession?.editDiffAdditions, 48);

      // 2. 相同四元组重复到达：跳过 state.copyWith 不产生额外重建。
      final emissionsAfterFirst = stateEmissions;
      env.noticeSvc.push(
        _diffNotice(11, additions: 48, deletions: 12, files: 3, updatedMs: 1000),
      );
      await _waitUntil(() => env.observedNoticeIds.contains(11));
      expect(stateEmissions, emissionsAfterFirst);

      // 3. 提交核销归零（保留更新时间戳 2000）：原地清零增删行与文件数。
      env.noticeSvc.push(
        _diffNotice(12, additions: 0, deletions: 0, files: 0, updatedMs: 2000),
      );
      await _waitUntil(
        () => env.state.sessions.first.editDiffUpdatedUnixMs == 2000,
      );
      expect(env.state.sessions.first.editDiffAdditions, 0);
      expect(env.state.sessions.first.editDiffDeletions, 0);
      expect(env.state.sessions.first.editDiffFiles, 0);

      // 4. 乱序旧包（updatedUnixMs=1500 < 2000）与空 sessionId 均被忽略，不回退且零重拉。
      final emissionsAfterSettle = stateEmissions;
      env.noticeSvc.push(
        _diffNotice(13, additions: 99, deletions: 88, files: 7, updatedMs: 1500),
      );
      env.noticeSvc.push(_diffNotice(14, sessionId: ''));
      await _waitUntil(() => env.observedNoticeIds.contains(14));
      await Future<void>.delayed(const Duration(milliseconds: 50));
      expect(stateEmissions, emissionsAfterSettle);
      expect(env.state.sessions.first.editDiffAdditions, 0);
      expect(env.state.sessions.first.editDiffUpdatedUnixMs, 2000);
      expect(
        env.sessionSvc.listSessionsCalls,
        baselineListCalls,
        reason: 'edit_diff_changed 必须原地短路，零次触发 listSessions',
      );

      // 5. turn_settled 携带新 editDiff(ts=3000) 且 listSessions 返回旧快照(ts=1200)：
      // 保留原有静默刷新链路，且单调合并阻止旧列表快照回弹覆盖 ts=3000。
      env.sessionSvc.nextEditDiff = commonpb.SessionEditDiffSummary(
        additions: 77,
        deletions: 66,
        filesChanged: 6,
        updatedUnixMs: Int64(1200),
      );
      env.noticeSvc.push(
        _diffNotice(
          15,
          action: 'turn_settled',
          additions: 5,
          deletions: 1,
          files: 1,
          updatedMs: 3000,
        ),
      );
      await _waitUntil(
        () => env.sessionSvc.listSessionsCalls == baselineListCalls + 1,
      );
      await Future<void>.delayed(const Duration(milliseconds: 40));
      expect(env.state.sessions.first.editDiffAdditions, 5);
      expect(env.state.sessions.first.editDiffDeletions, 1);
      expect(env.state.sessions.first.editDiffFiles, 1);
      expect(env.state.sessions.first.editDiffUpdatedUnixMs, 3000);
    } finally {
      await env.dispose();
    }
  });
}

// ==============================
// 私有环回 gRPC 与通知测试夹具
// ==============================

Future<void> _waitUntil(
  bool Function() predicate, {
  Duration timeout = const Duration(seconds: 5),
}) async {
  final deadline = DateTime.now().add(timeout);
  while (DateTime.now().isBefore(deadline)) {
    if (predicate()) return;
    await Future<void>.delayed(const Duration(milliseconds: 15));
  }
  fail('等待条件达成超时（${timeout.inSeconds}s）');
}

class _EditDiffNoticeTestEnv {
  _EditDiffNoticeTestEnv._(
    this.server,
    this.sessionSvc,
    this.noticeSvc,
    this.manager,
    this.container,
  ) {
    _noticeSub = notifier.noticeFrames.listen(
      (f) => observedNoticeIds.add(f.noticeId.toInt()),
    );
  }

  final Server server;
  final _CountingSessionService sessionSvc;
  final _PushNoticeService noticeSvc;
  final _LoopbackConnectionManager manager;
  final ProviderContainer container;
  final Set<int> observedNoticeIds = <int>{};
  late final StreamSubscription<noticev1.NoticeFrame> _noticeSub;

  MobileWorkspaceNotifier get notifier => container.read(mobileWorkspaceProvider.notifier);
  MobileWorkspaceState get state => container.read(mobileWorkspaceProvider);

  static Future<_EditDiffNoticeTestEnv> start() async {
    final sessionSvc = _CountingSessionService();
    final noticeSvc = _PushNoticeService();
    final server = Server.create(
      services: <Service>[_MinimalNodeService(), _MinimalProjectService(), sessionSvc, noticeSvc],
    );
    final ready = Completer<void>();
    runZonedGuarded(() async {
      await server.serve(address: InternetAddress.loopbackIPv4, port: 0);
      ready.complete();
    }, (Object _, StackTrace _) {});
    await ready.future;

    final storage = InMemorySecureStorage();
    final oauth = HubOAuthService();
    final trust = TofuTrustStore(storage);
    final manager = _LoopbackConnectionManager(port: server.port!, trustStore: trust, oauthService: oauth);
    final container = ProviderContainer(
      overrides: [
        mobileRuntimeServicesProvider.overrideWithValue(
          MobileRuntimeServices(
            storage: storage,
            biometric: const StubBiometricPort(),
            systemLink: _NoopSystemLink(),
            oauthService: oauth,
            trustStore: trust,
            connectionManager: manager,
          ),
        ),
      ],
    );
    container.read(mobileWorkspaceProvider.notifier);
    await _waitUntil(() => !container.read(mobileWorkspaceProvider).isBootstrapping);
    return _EditDiffNoticeTestEnv._(server, sessionSvc, noticeSvc, manager, container);
  }

  Future<void> connectDirect() => notifier.addDevice(
    EndpointProfile(
      daemonId: 'dev-diff-1',
      displayName: '测试主机',
      routeMode: ConnectionRouteMode.directTls,
      endpoint: '127.0.0.1:${server.port}',
      pinnedFingerprintHex: 'aa',
    ),
    directCredential: 'vdir_diff_token',
  );

  Future<void> dispose() async {
    await _noticeSub.cancel();
    await noticeSvc.close();
    container.dispose();
    await Future<void>.delayed(const Duration(milliseconds: 30));
    await manager.closeAllChannels();
    await manager.dispose();
    await server.shutdown().timeout(const Duration(milliseconds: 400), onTimeout: () {});
  }
}

class _LoopbackConnectionManager extends DeviceConnectionManager {
  _LoopbackConnectionManager({required this.port, required super.trustStore, required super.oauthService});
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
    return ActiveDaemonConnection(profile: profile, channel: ch, daemonVersion: '0.9.9', latencyMs: 5);
  }
}

class _MinimalNodeService extends nodev1.NodeServiceBase {
  @override
  Future<nodev1.HandshakeResponse> handshake(ServiceCall c, nodev1.HandshakeRequest r) async =>
      nodev1.HandshakeResponse(daemonId: 'dev-diff-1', daemonEpoch: 'epoch-1', daemonVersion: '0.9.9', protocolVersion: 1);
  @override
  Future<nodev1.ListHarnessesResponse> listHarnesses(ServiceCall c, nodev1.ListHarnessesRequest r) async =>
      nodev1.ListHarnessesResponse();
  @override
  dynamic noSuchMethod(Invocation i) => super.noSuchMethod(i);
}

class _MinimalProjectService extends projv1.ProjectServiceBase {
  @override
  Future<projv1.ListProjectsResponse> listProjects(ServiceCall c, projv1.ListProjectsRequest r) async =>
      projv1.ListProjectsResponse();
  @override
  Future<projv1.ListRegisteredReposResponse> listRegisteredRepos(ServiceCall c, projv1.ListRegisteredReposRequest r) async =>
      projv1.ListRegisteredReposResponse();
  @override
  dynamic noSuchMethod(Invocation i) => super.noSuchMethod(i);
}

class _CountingSessionService extends sessionv1.SessionServiceBase {
  int listSessionsCalls = 0;
  commonpb.SessionEditDiffSummary? nextEditDiff;

  @override
  Future<sessionv1.ListSessionsResponse> listSessions(ServiceCall c, sessionv1.ListSessionsRequest r) async {
    listSessionsCalls++;
    return sessionv1.ListSessionsResponse(
      sessions: <sessionv1.SessionSummary>[
        sessionv1.SessionSummary(
          sessionId: 'sess-1',
          workspaceRoot: '/repo/verdor',
          worktreeBranch: 'main',
          title: '编辑差异防风暴测试',
          editDiff: nextEditDiff,
        ),
      ],
    );
  }

  @override
  Future<sessionv1.GetSessionSnapshotResponse> getSessionSnapshot(ServiceCall c, sessionv1.GetSessionSnapshotRequest r) async =>
      sessionv1.GetSessionSnapshotResponse(
        session: sessionv1.SessionSummary(sessionId: r.sessionId, workspaceRoot: '/repo/verdor', title: '编辑差异防风暴测试'),
        latestSeq: Int64(1),
      );

  @override
  Stream<sessionv1.SessionServerFrame> watchSession(ServiceCall c, sessionv1.WatchSessionRequest r) async* {
    yield sessionv1.SessionServerFrame(
      sessionId: r.sessionId,
      seq: r.afterSeq,
      heartbeat: sessionv1.SessionHeartbeatEvent(latestSeq: r.afterSeq),
    );
  }

  @override
  dynamic noSuchMethod(Invocation i) => super.noSuchMethod(i);
}

class _PushNoticeService extends noticev1.NoticeServiceBase {
  final StreamController<noticev1.NoticeFrame> _controller =
      StreamController<noticev1.NoticeFrame>.broadcast();
  bool watchStarted = false;

  void push(noticev1.NoticeFrame frame) {
    if (!_controller.isClosed) _controller.add(frame);
  }

  Future<void> close() => _controller.close();

  @override
  Stream<noticev1.NoticeFrame> watchNotices(ServiceCall c, noticev1.WatchNoticesRequest r) {
    watchStarted = true;
    return _controller.stream;
  }
}

class _NoopSystemLink implements SystemLinkPort {
  @override
  Future<bool> openExternalUrl(String url) async => true;
  @override
  Future<String?> getInitialDeepLink() async => null;
  @override
  Stream<String> get onDeepLink => const Stream<String>.empty();
}
