/// 移动端通知保活看门狗、旧端自适应、前台半开黑洞探活与 60s 有界重连测试（`spec/0003` <= 400 行）。
library;

import 'dart:async';
import 'dart:io';

import 'package:fixnum/fixnum.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:grpc/grpc.dart';
import 'package:verdor_mobile/core/errors/verdor_error.dart';
import 'package:verdor_mobile/core/gen/verdor/core/v1/node.pbgrpc.dart' as nodev1;
import 'package:verdor_mobile/core/gen/verdor/core/v1/notice.pbgrpc.dart' as noticev1;
import 'package:verdor_mobile/core/gen/verdor/core/v1/project.pbgrpc.dart' as projv1;
import 'package:verdor_mobile/core/gen/verdor/core/v1/session.pbgrpc.dart' as sessionv1;
import 'package:verdor_mobile/domain/recovery/notice_liveness_policy.dart';
import 'package:verdor_mobile/features/workspace_state.dart';
import 'package:verdor_mobile/platform/platform_ports.dart';
import 'package:verdor_mobile/transport/device_connection_manager.dart';
import 'package:verdor_mobile/transport/grpc_channel_factory.dart';
import 'package:verdor_mobile/transport/hub_oauth_service.dart';
import 'package:verdor_mobile/transport/transport_contracts.dart';

Duration _ms(int value) => Duration(milliseconds: value);

void main() {
  test('软探活成功保持在线，软探活超时触发重连，重连成功后恢复 activePluginRepo', () async {
    final env = await _WatchdogTestEnv.start(
      config: NoticeLivenessConfig(
        softTimeout: _ms(110),
        hardTimeout: _ms(280),
        probeTimeout: _ms(90),
        reconnectBackoffDelays: <Duration>[_ms(25), _ms(50)],
        reconnectMaxWindow: _ms(300),
      ),
    );
    try {
      await env.connectDirect();
      expect(env.state.connectionStatus, DeviceConnectionStatus.connected);
      expect(env.notifier.activePluginRepo, isNotNull);

      // 1. 静默超 softTimeout(110ms) 但 Handshake 正常 -> 保持 connected，无误报重连。
      final handshakesBefore = env.ctl.handshakeCalls;
      await _waitUntil(() => env.ctl.handshakeCalls > handshakesBefore);
      await Future<void>.delayed(_ms(40));
      expect(env.state.connectionStatus, DeviceConnectionStatus.connected);

      // 2. Handshake 挂起超 probeTimeout(90ms) 触发底层流取消并重连，第 2 次恢复且重建 activePluginRepo。
      final (sawReconnecting, sub) = env.watchFirstReconnecting();
      env.ctl.stallHandshake = true;
      env.manager.remainingConnectFailures = 1;

      await sawReconnecting.future.timeout(const Duration(seconds: 3));
      env.ctl.stallHandshake = false;
      await _waitUntil(() =>
          env.state.connectionStatus == DeviceConnectionStatus.connected &&
          env.manager.connectCalls >= 3);
      expect(env.notifier.activePluginRepo, isNotNull);
      sub.close();
    } finally {
      await env.dispose();
    }
  });

  test('旧版 25s Daemon 周期下首次软探活不刷心跳间隔，升档后零误报且不再重复探活', () async {
    final env = await _WatchdogTestEnv.start(
      config: NoticeLivenessConfig(
        softTimeout: _ms(110),
        legacySoftTimeout: _ms(260),
        hardTimeout: _ms(280),
        legacyHardTimeout: _ms(420),
        legacyHeartbeatMinInterval: _ms(100),
        legacyHeartbeatMaxInterval: _ms(240),
        probeTimeout: _ms(80),
      ),
    );
    try {
      env.ctl.heartbeatInterval = _ms(150);
      await env.connectDirect();
      final (sawReconnecting, sub) = env.watchFirstReconnecting();
      final initialHandshakes = env.ctl.handshakeCalls;
      // 覆盖 3+ 个 150ms 旧端心跳周期：首周期 110ms 仅软探活 1 次，升档至 260ms 后零额外探活与误报。
      await _waitUntil(() => env.ctl.emittedHeartbeats >= 4);
      expect(sawReconnecting.isCompleted, isFalse);
      expect(env.state.connectionStatus, DeviceConnectionStatus.connected);
      expect(env.ctl.handshakeCalls - initialHandshakes, lessThanOrEqualTo(1));
      sub.close();
    } finally {
      await env.dispose();
    }
  });

  test('后台挂起暂停看门狗防误杀，前台恢复静默 >= 15s 单飞 Handshake 穿透半开黑洞', () async {
    var fakeNowMs = 100000;
    final env = await _WatchdogTestEnv.start(
      config: NoticeLivenessConfig(
        softTimeout: _ms(100),
        hardTimeout: _ms(260),
        probeTimeout: _ms(80),
        foregroundResumeProbeThreshold: const Duration(seconds: 15),
        reconnectBackoffDelays: <Duration>[_ms(30)],
        reconnectMaxWindow: _ms(120),
      ),
      clockMs: () => fakeNowMs,
    );
    try {
      await env.connectDirect();
      final handshakesAfterConnect = env.ctl.handshakeCalls;

      // 1. 切入后台超过 softTimeout(100ms) 且无心跳，纯计时器已挂起不误杀。
      env.notifier.handleAppBackgrounded();
      await Future<void>.delayed(_ms(160));
      expect(env.ctl.handshakeCalls, handshakesAfterConnect);
      expect(env.state.connectionStatus, DeviceConnectionStatus.connected);

      // 2. 静默 5s (< 15s) 切回前台免发 Handshake。
      fakeNowMs += 5000;
      await env.notifier.handleAppResumed();
      expect(env.ctl.handshakeCalls, handshakesAfterConnect);
      expect(env.state.connectionStatus, DeviceConnectionStatus.connected);

      // 3. 切后台静默 20s (>= 15s) 且远端陷入半开黑洞（isTransportAlive 仍为 true），
      // 并发调用两次 handleAppResumed 仅触发 1 次单飞 Handshake，超时后立转 reconnecting。
      env.notifier.handleAppBackgrounded();
      fakeNowMs += 20000;
      env.ctl.stallHandshake = true;
      env.manager.alwaysFailConnect = true;

      final (sawReconnecting, sub) = env.watchFirstReconnecting();
      final probesBefore = env.ctl.handshakeCalls;
      await Future.wait(<Future<void>>[
        env.notifier.handleAppResumed(),
        env.notifier.handleAppResumed(),
      ]);
      await sawReconnecting.future.timeout(const Duration(seconds: 2));
      expect(env.ctl.handshakeCalls - probesBefore, 1);
      sub.close();
    } finally {
      await env.dispose();
    }
  });

  test('有界预算窗末档循环退避耗尽后收敛至 error 终态并清零重连轮次', () async {
    final env = await _WatchdogTestEnv.start(
      config: NoticeLivenessConfig(
        softTimeout: _ms(80),
        hardTimeout: _ms(220),
        probeTimeout: _ms(60),
        reconnectBackoffDelays: <Duration>[_ms(20), _ms(35), _ms(45)],
        reconnectMaxWindow: _ms(185),
      ),
    );
    try {
      await env.connectDirect();
      final attempts = <int>{};
      final sub = env.container.listen(mobileWorkspaceProvider, (_, next) {
        if (next.connectionStatus == DeviceConnectionStatus.reconnecting &&
            next.reconnectAttempt > 0) {
          attempts.add(next.reconnectAttempt);
        }
      });

      env.ctl.stallHandshake = true;
      env.manager.alwaysFailConnect = true;

      await _waitUntil(() => env.state.connectionStatus == DeviceConnectionStatus.error);
      expect(attempts.length, greaterThanOrEqualTo(4));
      expect(env.state.reconnectAttempt, 0);
      expect(env.state.connectionError, isNotEmpty);
      expect(env.notifier.activePluginRepo, isNull);
      sub.close();
    } finally {
      await env.dispose();
    }
  });
}

// ==============================
// 私有环回 gRPC 与测试环境装配辅助
// ==============================

Future<void> _waitUntil(bool Function() predicate, {Duration timeout = const Duration(seconds: 5)}) async {
  final deadline = DateTime.now().add(timeout);
  while (DateTime.now().isBefore(deadline)) {
    if (predicate()) return;
    await Future<void>.delayed(_ms(15));
  }
  fail('等待条件达成超时（${timeout.inSeconds}s）');
}

class _WatchdogTestEnv {
  _WatchdogTestEnv._(this.server, this.ctl, this.manager, this.container);
  final Server server;
  final _WatchdogGrpcController ctl;
  final _ControllableConnectionManager manager;
  final ProviderContainer container;

  MobileWorkspaceNotifier get notifier => container.read(mobileWorkspaceProvider.notifier);
  MobileWorkspaceState get state => container.read(mobileWorkspaceProvider);

  (Completer<void>, ProviderSubscription<MobileWorkspaceState>) watchFirstReconnecting() {
    final done = Completer<void>();
    final sub = container.listen(mobileWorkspaceProvider, (_, next) {
      if (next.connectionStatus == DeviceConnectionStatus.reconnecting && !done.isCompleted) {
        done.complete();
      }
    });
    return (done, sub);
  }

  static Future<_WatchdogTestEnv> start({
    required NoticeLivenessConfig config,
    int Function()? clockMs,
  }) async {
    final ctl = _WatchdogGrpcController();
    final server = Server.create(
      services: <Service>[ctl, _MinimalProjectService(), _MinimalSessionService(), _WatchdogNoticeService(ctl)],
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
    final manager = _ControllableConnectionManager(port: server.port!, trustStore: trust, oauthService: oauth);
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
            noticeLivenessConfig: config,
            clockMs: clockMs,
          ),
        ),
      ],
    );
    container.read(mobileWorkspaceProvider.notifier);
    await _waitUntil(() => !container.read(mobileWorkspaceProvider).isBootstrapping);
    return _WatchdogTestEnv._(server, ctl, manager, container);
  }

  Future<void> connectDirect() => notifier.addDevice(
    EndpointProfile(
      daemonId: 'dev-liveness-1',
      displayName: '测试主机',
      routeMode: ConnectionRouteMode.directTls,
      endpoint: '127.0.0.1:${server.port}',
      pinnedFingerprintHex: 'aa',
    ),
    directCredential: 'vdir_liveness_token',
  );

  Future<void> dispose() async {
    ctl.stopping = true;
    container.dispose();
    await Future<void>.delayed(_ms(40));
    await manager.closeAllChannels();
    await manager.dispose();
    await server.shutdown().timeout(_ms(400), onTimeout: () {});
  }
}

class _ControllableConnectionManager extends DeviceConnectionManager {
  _ControllableConnectionManager({required this.port, required super.trustStore, required super.oauthService});
  final int port;
  final List<ClientChannel> _channels = <ClientChannel>[];
  int connectCalls = 0;
  int remainingConnectFailures = 0;
  bool alwaysFailConnect = false;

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
    connectCalls++;
    if (alwaysFailConnect || remainingConnectFailures > 0) {
      if (remainingConnectFailures > 0) remainingConnectFailures--;
      throw const VerdorError(kind: VerdorErrorKind.network, userMessage: '远端服务暂不可达');
    }
    final ch = GrpcChannelFactory.createInsecureLoopbackChannel(port: port);
    _channels.add(ch);
    return ActiveDaemonConnection(profile: profile, channel: ch, daemonVersion: '0.9.9', latencyMs: 5);
  }
}

class _WatchdogGrpcController extends nodev1.NodeServiceBase {
  int handshakeCalls = 0;
  int emittedHeartbeats = 0;
  bool stallHandshake = false;
  bool stopping = false;
  Duration? heartbeatInterval;

  @override
  Future<nodev1.HandshakeResponse> handshake(ServiceCall call, nodev1.HandshakeRequest req) async {
    handshakeCalls++;
    while (stallHandshake && !call.isCanceled && !stopping) {
      await Future<void>.delayed(_ms(15));
    }
    return nodev1.HandshakeResponse(
      daemonId: 'dev-liveness-1',
      daemonEpoch: 'epoch-1',
      daemonVersion: '0.9.9',
      protocolVersion: 1,
    );
  }

  @override
  Future<nodev1.ListHarnessesResponse> listHarnesses(ServiceCall c, nodev1.ListHarnessesRequest r) async =>
      nodev1.ListHarnessesResponse();
  @override
  dynamic noSuchMethod(Invocation i) => super.noSuchMethod(i);
}

class _WatchdogNoticeService extends noticev1.NoticeServiceBase {
  _WatchdogNoticeService(this._ctl);
  final _WatchdogGrpcController _ctl;

  @override
  Stream<noticev1.NoticeFrame> watchNotices(ServiceCall call, noticev1.WatchNoticesRequest req) async* {
    var seq = 1;
    final interval = _ctl.heartbeatInterval;
    while (!call.isCanceled && !_ctl.stopping) {
      if (interval != null) {
        _ctl.emittedHeartbeats++;
        yield noticev1.NoticeFrame(
          noticeId: Int64(seq++),
          heartbeat: noticev1.NoticeHeartbeat(daemonEpoch: 'epoch-1'),
        );
        await Future<void>.delayed(interval);
      } else {
        await Future<void>.delayed(_ms(30));
      }
    }
  }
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

class _MinimalSessionService extends sessionv1.SessionServiceBase {
  @override
  Future<sessionv1.ListSessionsResponse> listSessions(ServiceCall c, sessionv1.ListSessionsRequest r) async =>
      sessionv1.ListSessionsResponse();
  @override
  dynamic noSuchMethod(Invocation i) => super.noSuchMethod(i);
}

class _NoopSystemLink implements SystemLinkPort {
  @override
  Future<bool> openExternalUrl(String url) async => true;
  @override
  Future<String?> getInitialDeepLink() async => null;
  @override
  Stream<String> get onDeepLink => const Stream<String>.empty();
}
