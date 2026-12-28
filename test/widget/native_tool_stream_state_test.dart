/// `MobileWorkspaceNotifier` 原生工具流式接线、子代理过滤与终态单调锁端到端测试（`design/0093`，`spec/0003` <= 400 行）。
library;

import 'dart:async';
import 'dart:io';

import 'package:fixnum/fixnum.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:grpc/grpc.dart';
import 'package:verdor_mobile/core/gen/verdor/core/v1/native_tool.pb.dart'
    as ntpb;
import 'package:verdor_mobile/core/gen/verdor/core/v1/node.pbgrpc.dart'
    as nodev1;
import 'package:verdor_mobile/core/gen/verdor/core/v1/notice.pbgrpc.dart'
    as noticev1;
import 'package:verdor_mobile/core/gen/verdor/core/v1/project.pbgrpc.dart'
    as projv1;
import 'package:verdor_mobile/core/gen/verdor/core/v1/session.pbgrpc.dart'
    as sessionv1;
import 'package:verdor_mobile/domain/timeline/timeline_models.dart';
import 'package:verdor_mobile/features/workspace_state.dart';
import 'package:verdor_mobile/platform/platform_ports.dart';
import 'package:verdor_mobile/transport/device_connection_manager.dart';
import 'package:verdor_mobile/transport/grpc_channel_factory.dart';
import 'package:verdor_mobile/transport/hub_oauth_service.dart';
import 'package:verdor_mobile/transport/transport_contracts.dart';

void main() {
  test('gRPC 流式事件：过滤子代理、高低信号分流、nativeToolUpdated WAITING_HUMAN 与终态防倒灌', () async {
    final ctl = _StreamCtl();
    final server = Server.create(
      services: <Service>[
        _NodeSvc(),
        _ProjSvc(),
        _SessSvc(ctl),
        _NoticeSvc(ctl),
      ],
    );
    await server.serve(address: InternetAddress.loopbackIPv4, port: 0);

    final storage = InMemorySecureStorage();
    final mgr = _DirectMgr(
      port: server.port!,
      trustStore: TofuTrustStore(storage),
      oauthService: HubOAuthService(),
    );
    final container = ProviderContainer(
      overrides: [
        mobileRuntimeServicesProvider.overrideWithValue(
          MobileRuntimeServices(
            storage: storage,
            biometric: _StubBio(),
            systemLink: _StubLink(),
            oauthService: mgr.oauthService,
            trustStore: mgr.trustStore,
            connectionManager: mgr,
          ),
        ),
      ],
    );

    try {
      final notifier = container.read(mobileWorkspaceProvider.notifier);
      await Future<void>.delayed(const Duration(milliseconds: 20));
      await notifier.addDevice(
        EndpointProfile(
          daemonId: 'dev-nt',
          displayName: '测试电脑',
          routeMode: ConnectionRouteMode.directTls,
          endpoint: '127.0.0.1:${server.port!}',
          pinnedFingerprintHex: 'cc',
        ),
        directCredential: 'vdir_nt',
      );
      await Future<void>.delayed(const Duration(milliseconds: 40));

      // 1. 外部子代理帧必须被过滤，不污染主时间线
      ctl.push(
        sessionv1.SessionServerFrame(
          sessionId: 'sess-nt',
          turnId: 'turn-1',
          seq: Int64(2),
          nativeToolUpdated: ntpb.NativeToolUpdatedEvent(
            toolCallId: 'tc_sub',
            subagentId: 'sub-42',
            toolMeta: ntpb.ToolInvocationMeta(
              origin: ntpb.ToolOrigin.TOOL_ORIGIN_VERDOR_NATIVE,
              nativeDomain: ntpb.NativeToolDomain.NATIVE_TOOL_DOMAIN_ARTIFACT,
              nativeAction: 'create',
              phase: ntpb.NativeToolPhase.NATIVE_TOOL_PHASE_RUNNING,
              artifact: ntpb.ArtifactToolDetail(
                action: ntpb.ArtifactToolAction.ARTIFACT_TOOL_ACTION_CREATE,
                title: '子代理产物',
              ),
            ),
          ),
        ),
      );

      // 2. 低信号 Browser snapshot 归入 ProcessTraceGroupItem
      ctl.push(
        sessionv1.SessionServerFrame(
          sessionId: 'sess-nt',
          turnId: 'turn-1',
          seq: Int64(3),
          toolCallStarted: sessionv1.ToolCallStartedEvent(
            toolCallId: 'tc_snap',
            toolName: 'verdor_browser_snapshot',
            toolMeta: ntpb.ToolInvocationMeta(
              origin: ntpb.ToolOrigin.TOOL_ORIGIN_VERDOR_NATIVE,
              nativeDomain: ntpb.NativeToolDomain.NATIVE_TOOL_DOMAIN_BROWSER,
              nativeAction: 'snapshot',
              phase: ntpb.NativeToolPhase.NATIVE_TOOL_PHASE_RUNNING,
              browser: ntpb.BrowserToolDetail(
                action: ntpb.BrowserToolAction.BROWSER_TOOL_ACTION_SNAPSHOT,
                displayHost: 'verdor.dev',
              ),
            ),
          ),
        ),
      );

      // 3. 高信号 Browser temporary_release -> WAITING_HUMAN -> SUCCEEDED -> 迟到 RUNNING 拒倒退
      ctl.push(
        sessionv1.SessionServerFrame(
          sessionId: 'sess-nt',
          turnId: 'turn-1',
          seq: Int64(4),
          nativeToolUpdated: ntpb.NativeToolUpdatedEvent(
            toolCallId: 'tc_rel',
            nativeExecutionId: 'nt_rel',
            toolMeta: ntpb.ToolInvocationMeta(
              origin: ntpb.ToolOrigin.TOOL_ORIGIN_VERDOR_NATIVE,
              nativeDomain: ntpb.NativeToolDomain.NATIVE_TOOL_DOMAIN_BROWSER,
              nativeAction: 'temporary_release',
              nativeExecutionId: 'nt_rel',
              phase: ntpb.NativeToolPhase.NATIVE_TOOL_PHASE_WAITING_HUMAN,
              browser: ntpb.BrowserToolDetail(
                action: ntpb.BrowserToolAction
                    .BROWSER_TOOL_ACTION_TEMPORARY_RELEASE,
                displayHost: 'login.verdor.dev',
                releaseReason: '请完成人机验证',
              ),
            ),
          ),
        ),
      );
      await Future<void>.delayed(const Duration(milliseconds: 30));

      var timeline = container.read(mobileWorkspaceProvider).timeline;
      expect(timeline.any((e) => e.id.contains('tc_sub')), isFalse);
      final trace = timeline.whereType<ProcessTraceGroupItem>().single;
      expect(trace.steps, contains('读取页面结构 · verdor.dev'));
      final waitingCard = timeline
          .whereType<NativeToolCardItem>()
          .single
          .card as BrowserNativeToolCard;
      expect(waitingCard.phase, NativeToolPhase.waitingHuman);
      expect(waitingCard.releaseReason, '请完成人机验证');

      // 终态落定后，迟到非终态 RUNNING 被终态单调锁拒收
      ctl.push(
        sessionv1.SessionServerFrame(
          sessionId: 'sess-nt',
          turnId: 'turn-1',
          seq: Int64(5),
          toolCallCompleted: sessionv1.ToolCallCompletedEvent(
            toolCallId: 'tc_rel',
            toolName: 'verdor_browser_temporary_release',
            toolMeta: ntpb.ToolInvocationMeta(
              origin: ntpb.ToolOrigin.TOOL_ORIGIN_VERDOR_NATIVE,
              nativeDomain: ntpb.NativeToolDomain.NATIVE_TOOL_DOMAIN_BROWSER,
              nativeAction: 'temporary_release',
              nativeExecutionId: 'nt_rel',
              phase: ntpb.NativeToolPhase.NATIVE_TOOL_PHASE_SUCCEEDED,
              browser: ntpb.BrowserToolDetail(
                action: ntpb.BrowserToolAction
                    .BROWSER_TOOL_ACTION_TEMPORARY_RELEASE,
                displayHost: 'login.verdor.dev',
              ),
            ),
          ),
        ),
      );
      ctl.push(
        sessionv1.SessionServerFrame(
          sessionId: 'sess-nt',
          turnId: 'turn-1',
          seq: Int64(6),
          nativeToolUpdated: ntpb.NativeToolUpdatedEvent(
            toolCallId: 'tc_rel',
            nativeExecutionId: 'nt_rel',
            toolMeta: ntpb.ToolInvocationMeta(
              origin: ntpb.ToolOrigin.TOOL_ORIGIN_VERDOR_NATIVE,
              nativeDomain: ntpb.NativeToolDomain.NATIVE_TOOL_DOMAIN_BROWSER,
              nativeAction: 'temporary_release',
              nativeExecutionId: 'nt_rel',
              phase: ntpb.NativeToolPhase.NATIVE_TOOL_PHASE_RUNNING,
              browser: ntpb.BrowserToolDetail(
                action: ntpb.BrowserToolAction
                    .BROWSER_TOOL_ACTION_TEMPORARY_RELEASE,
              ),
            ),
          ),
        ),
      );
      await Future<void>.delayed(const Duration(milliseconds: 30));

      timeline = container.read(mobileWorkspaceProvider).timeline;
      final settled = timeline
          .whereType<NativeToolCardItem>()
          .single
          .card as BrowserNativeToolCard;
      expect(settled.phase, NativeToolPhase.succeeded);
      expect(settled.displayHost, 'login.verdor.dev');
    } finally {
      ctl.dispose();
      container.dispose();
      await mgr.closeAll();
      await mgr.dispose();
      await server.shutdown().timeout(
        const Duration(milliseconds: 400),
        onTimeout: () {},
      );
    }
  });
}

class _StreamCtl {
  StreamController<sessionv1.SessionServerFrame>? _ctrl;
  bool disposed = false;

  Stream<sessionv1.SessionServerFrame> watch(String sessionId) {
    unawaited(_ctrl?.close());
    final c = StreamController<sessionv1.SessionServerFrame>();
    _ctrl = c;
    c.add(
      sessionv1.SessionServerFrame(
        sessionId: sessionId,
        seq: Int64(1),
        watchAttached: sessionv1.WatchAttachedEvent(),
      ),
    );
    return c.stream;
  }

  void push(sessionv1.SessionServerFrame f) {
    if (!disposed && _ctrl != null && !_ctrl!.isClosed) {
      _ctrl!.add(f);
    }
  }

  void dispose() {
    disposed = true;
    unawaited(_ctrl?.close());
  }
}

class _DirectMgr extends DeviceConnectionManager {
  _DirectMgr({
    required this.port,
    required super.trustStore,
    required super.oauthService,
  });
  final int port;
  final List<ClientChannel> _chs = <ClientChannel>[];

  Future<void> closeAll() async {
    for (final ch in _chs) {
      try {
        await ch.terminate();
      } catch (_) {}
    }
    _chs.clear();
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
    _chs.add(ch);
    return ActiveDaemonConnection(
      profile: profile,
      channel: ch,
      daemonVersion: '0.11.0',
      latencyMs: 3,
    );
  }
}

class _NodeSvc extends nodev1.NodeServiceBase {
  @override
  Future<nodev1.HandshakeResponse> handshake(ServiceCall c, nodev1.HandshakeRequest r) async =>
      nodev1.HandshakeResponse(daemonId: 'd-nt', daemonVersion: '0.11.0');
  @override
  Future<nodev1.ListHarnessesResponse> listHarnesses(ServiceCall c, nodev1.ListHarnessesRequest r) async =>
      nodev1.ListHarnessesResponse();
  @override
  dynamic noSuchMethod(Invocation i) => super.noSuchMethod(i);
}

class _ProjSvc extends projv1.ProjectServiceBase {
  @override
  Future<projv1.ListProjectsResponse> listProjects(ServiceCall c, projv1.ListProjectsRequest r) async =>
      projv1.ListProjectsResponse();
  @override
  Future<projv1.ListRegisteredReposResponse> listRegisteredRepos(ServiceCall c, projv1.ListRegisteredReposRequest r) async =>
      projv1.ListRegisteredReposResponse();
  @override
  dynamic noSuchMethod(Invocation i) => super.noSuchMethod(i);
}

class _SessSvc extends sessionv1.SessionServiceBase {
  _SessSvc(this._ctl);
  final _StreamCtl _ctl;
  @override
  Future<sessionv1.ListSessionsResponse> listSessions(ServiceCall c, sessionv1.ListSessionsRequest r) async =>
      sessionv1.ListSessionsResponse(
        sessions: <sessionv1.SessionSummary>[
          sessionv1.SessionSummary(sessionId: 'sess-nt', title: '原生工具会话'),
        ],
      );
  @override
  Future<sessionv1.GetSessionSnapshotResponse> getSessionSnapshot(ServiceCall c, sessionv1.GetSessionSnapshotRequest r) async =>
      sessionv1.GetSessionSnapshotResponse(
        session: sessionv1.SessionSummary(sessionId: r.sessionId),
        latestSeq: Int64(1),
      );
  @override
  Stream<sessionv1.SessionServerFrame> watchSession(ServiceCall c, sessionv1.WatchSessionRequest r) =>
      _ctl.watch(r.sessionId);
  @override
  Future<sessionv1.UpdateSessionMetadataResponse> updateSessionMetadata(ServiceCall c, sessionv1.UpdateSessionMetadataRequest r) async =>
      sessionv1.UpdateSessionMetadataResponse(session: sessionv1.SessionSummary(sessionId: r.sessionId));
  @override
  dynamic noSuchMethod(Invocation i) => super.noSuchMethod(i);
}

class _NoticeSvc extends noticev1.NoticeServiceBase {
  _NoticeSvc(this._ctl);
  final _StreamCtl _ctl;
  @override
  Stream<noticev1.NoticeFrame> watchNotices(ServiceCall c, noticev1.WatchNoticesRequest r) async* {
    while (!c.isCanceled && !_ctl.disposed) {
      await Future<void>.delayed(const Duration(milliseconds: 50));
    }
  }
}

class _StubBio implements BiometricPort {
  @override
  Future<bool> canAuthenticate() async => true;
  @override
  Future<bool> authenticate({required String reason}) async => true;
}

class _StubLink implements SystemLinkPort {
  @override
  Future<bool> openExternalUrl(String url) async => true;
  @override
  Future<String?> getInitialDeepLink() async => null;
  @override
  Stream<String> get onDeepLink => const Stream<String>.empty();
}
