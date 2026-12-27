/// 移动端权威执行计划 gRPC 能力协商、槽位流转、回退重做与旧版平滑降级测试（`design/0075`，`spec/0003` <= 400 行）。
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
import 'package:verdor_mobile/features/workspace_state.dart';
import 'package:verdor_mobile/platform/platform_ports.dart';
import 'package:verdor_mobile/transport/device_connection_manager.dart';
import 'package:verdor_mobile/transport/grpc_channel_factory.dart';
import 'package:verdor_mobile/transport/hub_oauth_service.dart';
import 'package:verdor_mobile/transport/transport_contracts.dart';

sessionv1.SessionPlanSnapshot _snap({
  String planId = 'default',
  String subagentId = '',
  sessionv1.PlanKind kind = sessionv1.PlanKind.PLAN_KIND_CHECKLIST,
  String explanation = '',
  int revision = 1,
  int updatedUnixMs = 1000,
  List<sessionv1.SessionPlanEntry> entries = const <sessionv1.SessionPlanEntry>[],
}) => sessionv1.SessionPlanSnapshot(
  planId: planId,
  subagentId: subagentId,
  kind: kind,
  explanation: explanation,
  revision: Int64(revision),
  updatedUnixMs: Int64(updatedUnixMs),
  entries: entries,
);

sessionv1.SessionPlanEntry _entry(
  String content, {
  String id = '',
  String activeLabel = '',
  sessionv1.PlanEntryStatus status = sessionv1.PlanEntryStatus.PLAN_ENTRY_STATUS_IN_PROGRESS,
}) => sessionv1.SessionPlanEntry(id: id, content: content, activeLabel: activeLabel, status: status);

EndpointProfile _direct(String id, String name, int port, String fp) => EndpointProfile(
  daemonId: id,
  displayName: name,
  routeMode: ConnectionRouteMode.directTls,
  endpoint: '127.0.0.1:$port',
  pinnedFingerprintHex: fp,
);

void main() {
  test('gRPC 端到端：能力协商、权威快照/planUpdated、回退重做与旧版平滑降级', () async {
    final ctl = _PlanGrpcController();
    final server = Server.create(services: <Service>[_PlanNodeService(ctl), _PlanProjectService(), _PlanSessionService(ctl), _PlanNoticeService(ctl)]);
    await server.serve(address: InternetAddress.loopbackIPv4, port: 0);

    final storage = InMemorySecureStorage();
    final manager = _PlanConnectionManager(port: server.port!, trustStore: TofuTrustStore(storage), oauthService: HubOAuthService());
    final container = ProviderContainer(
      overrides: [
        mobileRuntimeServicesProvider.overrideWithValue(
          MobileRuntimeServices(
            storage: storage,
            biometric: _NoopBiometric(),
            systemLink: _NoopSystemLink(),
            oauthService: manager.oauthService,
            trustStore: manager.trustStore,
            connectionManager: manager,
          ),
        ),
      ],
    );

    try {
      final notifier = container.read(mobileWorkspaceProvider.notifier);
      await Future<void>.delayed(const Duration(milliseconds: 20));

      // 1. 新版 Daemon 声明 session_plans.v1：水合主会话清单并隔离 subagent / markdown 与窗口内旧帧
      ctl.capabilities = <String>['session_plans.v1'];
      ctl.snapshotPlans = <sessionv1.SessionPlanSnapshot>[
        _snap(explanation: '先同步核心状态机', revision: 10, entries: <sessionv1.SessionPlanEntry>[_entry('建立计划槽位', id: 's1', activeLabel: '正在建立计划槽位')]),
        _snap(subagentId: 'sub-1', revision: 99, updatedUnixMs: 9999, entries: <sessionv1.SessionPlanEntry>[_entry('子代理私有步骤')]),
        _snap(planId: 'proposed:1', kind: sessionv1.PlanKind.PLAN_KIND_MARKDOWN, revision: 99, updatedUnixMs: 9999),
      ];
      await notifier.addDevice(_direct('dev-new', '新版主机', server.port!, 'aa'), directCredential: 'vdir_new');
      await Future<void>.delayed(const Duration(milliseconds: 40));

      var st = container.read(mobileWorkspaceProvider);
      expect(st.daemonSupportsServerPlans, isTrue);
      expect(st.activePlan?.explanation, '先同步核心状态机');
      expect(st.planSteps.single.title, '建立计划槽位');
      expect(st.planSteps.single.activeLabel, '正在建立计划槽位');

      // 2. planUpdated：忽略旧 revision(8)，removed(15) 清空后后续工具帧绝不复活
      ctl.pushFrame(sessionv1.SessionServerFrame(
        sessionId: 'sess-plan',
        seq: Int64(11),
        planUpdated: sessionv1.PlanUpdatedEvent(plan: _snap(revision: 8, updatedUnixMs: 2000, entries: <sessionv1.SessionPlanEntry>[_entry('过期旧帧')])),
      ));
      await Future<void>.delayed(const Duration(milliseconds: 25));
      expect(container.read(mobileWorkspaceProvider).planSteps.single.title, '建立计划槽位');

      ctl.pushFrame(sessionv1.SessionServerFrame(
        sessionId: 'sess-plan',
        seq: Int64(15),
        planUpdated: sessionv1.PlanUpdatedEvent(removed: true, plan: _snap(revision: 15)),
      ));
      ctl.pushFrame(sessionv1.SessionServerFrame(
        sessionId: 'sess-plan',
        seq: Int64(16),
        toolCallStarted: sessionv1.ToolCallStartedEvent(
          toolCallId: 'tc-zombie',
          toolName: 'update_steps',
          inputJson: '{"steps":[{"title":"不得复活步骤","status":"pending"}]}',
        ),
      ));
      await Future<void>.delayed(const Duration(milliseconds: 40));
      st = container.read(mobileWorkspaceProvider);
      expect(st.hasServerPlans, isTrue);
      expect(st.activePlan, isNull);
      expect(st.planSteps, isEmpty);

      // 3. sessionRolledBack 与 sessionRedone 后衔接服务端重建后的权威计划快照
      ctl.snapshotPlans = <sessionv1.SessionPlanSnapshot>[
        _snap(revision: 20, updatedUnixMs: 3000, entries: <sessionv1.SessionPlanEntry>[_entry('回退后重建计划', status: sessionv1.PlanEntryStatus.PLAN_ENTRY_STATUS_COMPLETED)]),
      ];
      ctl.pushFrame(sessionv1.SessionServerFrame(
        sessionId: 'sess-plan',
        seq: Int64(20),
        sessionRolledBack: sessionv1.SessionRolledBackEvent(mode: sessionv1.RollbackMode.ROLLBACK_MODE_CONVERSATION_ONLY),
      ));
      await Future<void>.delayed(const Duration(milliseconds: 60));
      expect(container.read(mobileWorkspaceProvider).planSteps.single.title, '回退后重建计划');

      ctl.snapshotPlans = <sessionv1.SessionPlanSnapshot>[
        _snap(revision: 25, updatedUnixMs: 4000, entries: <sessionv1.SessionPlanEntry>[_entry('重做后恢复计划')]),
      ];
      ctl.pushFrame(sessionv1.SessionServerFrame(
        sessionId: 'sess-plan',
        seq: Int64(25),
        sessionRedone: sessionv1.SessionRedoneEvent(mode: sessionv1.RollbackMode.ROLLBACK_MODE_CONVERSATION_ONLY),
      ));
      await Future<void>.delayed(const Duration(milliseconds: 60));
      expect(container.read(mobileWorkspaceProvider).planSteps.single.title, '重做后恢复计划');

      // 4. 切换连接旧版 Daemon（无 session_plans.v1 且 plans=[]）时平滑降级至工具载荷提取
      ctl.capabilities = const <String>[];
      ctl.snapshotPlans = const <sessionv1.SessionPlanSnapshot>[];
      ctl.legacyToolJson = '{"steps":[{"title":"旧版兜底步骤","status":"in_progress"}]}';
      await notifier.addDevice(_direct('dev-legacy', '旧版主机', server.port!, 'bb'), directCredential: 'vdir_legacy');
      await Future<void>.delayed(const Duration(milliseconds: 50));
      st = container.read(mobileWorkspaceProvider);
      expect(st.daemonSupportsServerPlans, isFalse);
      expect(st.hasServerPlans, isFalse);
      expect(st.planSteps.single.title, '旧版兜底步骤');
    } finally {
      ctl.dispose();
      container.dispose();
      await manager.closeAll();
      await manager.dispose();
      await server.shutdown().timeout(const Duration(milliseconds: 400), onTimeout: () {});
    }
  });
}

class _PlanGrpcController {
  List<String> capabilities = <String>['session_plans.v1'];
  List<sessionv1.SessionPlanSnapshot> snapshotPlans = const <sessionv1.SessionPlanSnapshot>[];
  String legacyToolJson = '';
  StreamController<sessionv1.SessionServerFrame>? _watchCtrl;
  bool disposed = false;

  Stream<sessionv1.SessionServerFrame> openWatch(String sessionId) {
    unawaited(_watchCtrl?.close());
    final ctrl = StreamController<sessionv1.SessionServerFrame>();
    _watchCtrl = ctrl;
    ctrl.add(
      sessionv1.SessionServerFrame(
        sessionId: sessionId,
        seq: Int64(1),
        watchAttached: sessionv1.WatchAttachedEvent(plans: snapshotPlans),
      ),
    );
    return ctrl.stream;
  }

  void pushFrame(sessionv1.SessionServerFrame frame) {
    if (!disposed && _watchCtrl != null && !_watchCtrl!.isClosed) {
      _watchCtrl!.add(frame);
    }
  }

  void dispose() {
    disposed = true;
    unawaited(_watchCtrl?.close());
  }
}

class _PlanConnectionManager extends DeviceConnectionManager {
  _PlanConnectionManager({required this.port, required super.trustStore, required super.oauthService});
  final int port;
  final List<ClientChannel> _channels = <ClientChannel>[];

  Future<void> closeAll() async {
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
    final resp = await nodev1.NodeServiceClient(ch).handshake(
      nodev1.HandshakeRequest(clientKind: 'mobile', clientId: clientId),
    );
    return ActiveDaemonConnection(
      profile: profile,
      channel: ch,
      daemonVersion: resp.daemonVersion,
      latencyMs: 5,
      daemonCapabilities: List<String>.unmodifiable(resp.capabilities),
    );
  }
}

class _PlanNodeService extends nodev1.NodeServiceBase {
  _PlanNodeService(this._ctl);
  final _PlanGrpcController _ctl;
  @override
  Future<nodev1.HandshakeResponse> handshake(ServiceCall c, nodev1.HandshakeRequest r) async =>
      nodev1.HandshakeResponse(daemonId: 'daemon-plan', daemonVersion: '0.10.0', capabilities: _ctl.capabilities);
  @override
  Future<nodev1.ListHarnessesResponse> listHarnesses(ServiceCall c, nodev1.ListHarnessesRequest r) async =>
      nodev1.ListHarnessesResponse();
  @override
  dynamic noSuchMethod(Invocation i) => super.noSuchMethod(i);
}

class _PlanProjectService extends projv1.ProjectServiceBase {
  @override
  Future<projv1.ListProjectsResponse> listProjects(ServiceCall c, projv1.ListProjectsRequest r) async =>
      projv1.ListProjectsResponse();
  @override
  Future<projv1.ListRegisteredReposResponse> listRegisteredRepos(ServiceCall c, projv1.ListRegisteredReposRequest r) async =>
      projv1.ListRegisteredReposResponse();
  @override
  dynamic noSuchMethod(Invocation i) => super.noSuchMethod(i);
}

class _PlanSessionService extends sessionv1.SessionServiceBase {
  _PlanSessionService(this._ctl);
  final _PlanGrpcController _ctl;
  @override
  Future<sessionv1.ListSessionsResponse> listSessions(ServiceCall c, sessionv1.ListSessionsRequest r) async =>
      sessionv1.ListSessionsResponse(
        sessions: <sessionv1.SessionSummary>[sessionv1.SessionSummary(sessionId: 'sess-plan', title: '计划测试会话')],
      );

  @override
  Future<sessionv1.GetSessionSnapshotResponse> getSessionSnapshot(
    ServiceCall c,
    sessionv1.GetSessionSnapshotRequest r,
  ) async => sessionv1.GetSessionSnapshotResponse(
    session: sessionv1.SessionSummary(sessionId: r.sessionId),
    latestSeq: Int64(10),
    plans: _ctl.snapshotPlans,
    messages: _ctl.legacyToolJson.isEmpty
        ? const <sessionv1.StoredMessage>[]
        : <sessionv1.StoredMessage>[
            sessionv1.StoredMessage(
              messageId: 'm-tool',
              seq: Int64(2),
              role: sessionv1.MessageRole.MESSAGE_ROLE_ASSISTANT,
              blocks: <sessionv1.ContentBlock>[
                sessionv1.ContentBlock(
                  toolUse: sessionv1.ToolUseContentBlock(
                    toolCallId: 'tc-legacy',
                    toolName: 'update_steps',
                    inputJson: _ctl.legacyToolJson,
                  ),
                ),
              ],
            ),
          ],
    recentEvents: <sessionv1.SessionServerFrame>[
      sessionv1.SessionServerFrame(
        sessionId: r.sessionId,
        seq: Int64(9),
        planUpdated: sessionv1.PlanUpdatedEvent(
          plan: _snap(revision: 99, entries: <sessionv1.SessionPlanEntry>[_entry('窗口内历史帧不可覆盖')]),
        ),
      ),
    ],
  );

  @override
  Stream<sessionv1.SessionServerFrame> watchSession(ServiceCall c, sessionv1.WatchSessionRequest r) =>
      _ctl.openWatch(r.sessionId);
  @override
  Future<sessionv1.UpdateSessionMetadataResponse> updateSessionMetadata(
    ServiceCall c,
    sessionv1.UpdateSessionMetadataRequest r,
  ) async => sessionv1.UpdateSessionMetadataResponse(session: sessionv1.SessionSummary(sessionId: r.sessionId));
  @override
  dynamic noSuchMethod(Invocation i) => super.noSuchMethod(i);
}

class _PlanNoticeService extends noticev1.NoticeServiceBase {
  _PlanNoticeService(this._ctl);
  final _PlanGrpcController _ctl;
  @override
  Stream<noticev1.NoticeFrame> watchNotices(ServiceCall c, noticev1.WatchNoticesRequest r) async* {
    while (!c.isCanceled && !_ctl.disposed) {
      await Future<void>.delayed(const Duration(milliseconds: 50));
    }
  }
}

class _NoopBiometric implements BiometricPort {
  @override
  Future<bool> canAuthenticate() async => true;
  @override
  Future<bool> authenticate({required String reason}) async => true;
}

class _NoopSystemLink implements SystemLinkPort {
  @override
  Future<bool> openExternalUrl(String url) async => true;
  @override
  Future<String?> getInitialDeepLink() async => null;
  @override
  Stream<String> get onDeepLink => const Stream<String>.empty();
}
