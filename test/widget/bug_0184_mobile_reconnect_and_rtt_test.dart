/// BUG 0184 移动端端到端回归测试：真 RTT 拆分、断链自动换票自愈与 TOFU 篡改硬阻断（`spec/0003` <= 400 行）。
library;

import 'dart:async';
import 'dart:convert';
import 'dart:io';

import 'package:cryptography/cryptography.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:grpc/grpc.dart';
import 'package:verdor_mobile/core/gen/verdor/core/v1/node.pbgrpc.dart'
    as nodev1;
import 'package:verdor_mobile/core/gen/verdor/core/v1/notice.pbgrpc.dart'
    as noticev1;
import 'package:verdor_mobile/core/gen/verdor/core/v1/session.pbgrpc.dart'
    as sessionv1;
import 'package:verdor_mobile/features/workspace_state.dart';
import 'package:verdor_mobile/platform/platform_ports.dart';
import 'package:verdor_mobile/transport/device_connection_manager.dart';
import 'package:verdor_mobile/transport/hub_oauth_service.dart';
import 'package:verdor_mobile/transport/hub_relay_client.dart';
import 'package:verdor_mobile/transport/noise_nk_session.dart';
import 'package:verdor_mobile/transport/transport_contracts.dart';
import 'package:verdor_mobile/transport/yamux_codec.dart';

void main() {
  test('BUG 0184：拆分冷启动建连耗时与纯净 RTT、断链自动换票恢复与 TOFU 篡改第 1 轮硬阻断', () async {
    HubRelayClient.clearConnectPreferredHubsForTest();
    final harness = await _ReconnectRelayHarness.start();
    final storage = InMemorySecureStorage();
    final nowMs = DateTime.now().millisecondsSinceEpoch;
    final hubSession = HubSessionRecord(
      hubUrl: harness.hubUrl,
      username: 'xiaolfeng',
      accessToken: 'acc-live-1',
      accessExpiresMs: nowMs + 3600 * 1000,
      refreshToken: 'ref-live-1',
      refreshExpiresMs: nowMs + 86400 * 1000,
      userId: 'u-1',
      role: 'owner',
    );
    await storage.write(
      'verdor.mobile.hub_session.v1',
      jsonEncode(hubSession.toJson()),
    );

    final oauth = HubOAuthService();
    final trust = TofuTrustStore(storage);
    final manager = DeviceConnectionManager(
      trustStore: trust,
      oauthService: oauth,
      keepAliveInterval: const Duration(milliseconds: 60),
      keepAliveTimeout: const Duration(seconds: 3),
    );
    final container = ProviderContainer(
      overrides: [
        mobileRuntimeServicesProvider.overrideWithValue(
          MobileRuntimeServices(
            storage: storage,
            biometric: const StubBiometricPort(),
            systemLink: _NoopSystemLinkPort(),
            oauthService: oauth,
            trustStore: trust,
            connectionManager: manager,
            reconnectDelays: const <Duration>[
              Duration(milliseconds: 40),
              Duration(milliseconds: 80),
              Duration(milliseconds: 120),
            ],
          ),
        ),
      ],
    );

    try {
      final notifier = container.read(mobileWorkspaceProvider.notifier);

      // 1. 故意给 OpenRelaySession 注入 320ms 延迟，验证 latencyMs 测得纯净隧道 RTT（< 180ms）而非建连总耗时。
      harness.openRelayDelay = const Duration(milliseconds: 320);
      await _waitUntil(
        () =>
            container.read(mobileWorkspaceProvider).connectionStatus ==
            DeviceConnectionStatus.connected,
      );
      final connectedState = container.read(mobileWorkspaceProvider);
      final initialLatency = connectedState.activeDevice?.latencyMs;
      expect(initialLatency, isNotNull);
      expect(initialLatency!, lessThan(180));
      expect(harness.openRelayCalls, equals(1));

      // 验证 EWMA 平滑计算函数。
      expect(
        MobileWorkspaceNotifier.smoothLatencyMs(previousMs: null, sampleMs: 40),
        equals(40),
      );
      expect(
        MobileWorkspaceNotifier.smoothLatencyMs(previousMs: 40, sampleMs: 100),
        equals(58),
      );

      // 2. 服务端强制掐断第 1 条中继 WebSocket，验证先离开假在线态并自动换新票据自愈回 connected。
      harness.openRelayDelay = Duration.zero;
      final sawReconnecting = Completer<void>();
      final sub = container.listen(mobileWorkspaceProvider, (_, next) {
        if (next.connectionStatus == DeviceConnectionStatus.reconnecting &&
            !sawReconnecting.isCompleted) {
          sawReconnecting.complete();
        }
      });

      await harness.dropActiveWebSockets();
      await sawReconnecting.future.timeout(const Duration(seconds: 3));
      await _waitUntil(
        () =>
            container.read(mobileWorkspaceProvider).connectionStatus ==
                DeviceConnectionStatus.connected &&
            harness.openRelayCalls >= 2,
      );
      expect(harness.openRelayCalls, equals(2));
      expect(container.read(mobileWorkspaceProvider).reconnectAttempt, equals(0));
      sub.close();

      // 3. 安全红线：更换远端公钥后再次掐断隧道，第 1 轮重连必须因 TOFU 不匹配立即硬阻断并弹校验挑战。
      await harness.rotateDaemonKeyPair();
      final callsBeforeTamper = harness.openRelayCalls;
      await harness.dropActiveWebSockets();

      await _waitUntil(
        () =>
            container.read(mobileWorkspaceProvider).connectionStatus ==
                DeviceConnectionStatus.error &&
            container.read(mobileWorkspaceProvider).pendingTofuChallenge != null,
      );
      // 等待超过完整退避窗口，确认没有反复重试第 2 轮。
      await Future<void>.delayed(const Duration(milliseconds: 220));
      expect(harness.openRelayCalls, equals(callsBeforeTamper + 1));
      final tamperState = container.read(mobileWorkspaceProvider);
      expect(tamperState.connectionStatus, DeviceConnectionStatus.error);
      expect(tamperState.pendingTofuChallenge?.daemonId, equals('daemon-r1'));
      expect(notifier.activeNodeRepo, isNull);
    } finally {
      container.dispose();
      await harness.dispose();
      HubRelayClient.clearConnectPreferredHubsForTest();
    }
  });
}

Future<void> _waitUntil(
  bool Function() predicate, {
  Duration timeout = const Duration(seconds: 8),
}) async {
  final deadline = DateTime.now().add(timeout);
  while (DateTime.now().isBefore(deadline)) {
    if (predicate()) {
      return;
    }
    await Future<void>.delayed(const Duration(milliseconds: 20));
  }
  fail('等待条件达成超时（${timeout.inSeconds}s）');
}

class _ReconnectRelayHarness {
  _ReconnectRelayHarness._(
    this.hubServer,
    this.grpcServer,
    this.grpcPort,
    this._daemonKeyPair,
    this._daemonPubKey,
  );

  final HttpServer hubServer;
  final Server grpcServer;
  final int grpcPort;
  SimpleKeyPair _daemonKeyPair;
  List<int> _daemonPubKey;

  Duration openRelayDelay = Duration.zero;
  int openRelayCalls = 0;
  final List<WebSocket> _activeSockets = <WebSocket>[];
  final List<YamuxSession> _sessions = <YamuxSession>[];

  String get hubUrl => 'http://127.0.0.1:${hubServer.port}';

  static Future<_ReconnectRelayHarness> start() async {
    final grpcServer = Server.create(
      services: <Service>[
        _MinimalNodeService(),
        _MinimalSessionService(),
        _HoldingNoticeService(),
      ],
    );
    await grpcServer.serve(address: InternetAddress.loopbackIPv4, port: 0);

    final x25519 = X25519();
    final kp = await x25519.newKeyPair();
    final pub = (await kp.extractPublicKey()).bytes;

    final httpServer = await HttpServer.bind(InternetAddress.loopbackIPv4, 0);
    final harness = _ReconnectRelayHarness._(
      httpServer,
      grpcServer,
      grpcServer.port!,
      kp,
      pub,
    );
    httpServer.listen(harness._handleRequest);
    return harness;
  }

  Future<void> rotateDaemonKeyPair() async {
    final kp = await X25519().newKeyPair();
    _daemonKeyPair = kp;
    _daemonPubKey = (await kp.extractPublicKey()).bytes;
  }

  Future<void> dropActiveWebSockets() async {
    for (final ws in List<WebSocket>.from(_activeSockets)) {
      try {
        await ws.close();
      } catch (_) {}
    }
    _activeSockets.clear();
    for (final s in List<YamuxSession>.from(_sessions)) {
      await s.close();
    }
    _sessions.clear();
  }

  Future<void> _handleRequest(HttpRequest req) async {
    final path = req.uri.path;
    if (path == '/verdor.hub.v1.NodeDirectoryService/ListMyNodes') {
      await _writeJson(req, <String, dynamic>{
        'nodes': <Map<String, dynamic>>[
          <String, dynamic>{
            'daemonId': 'daemon-r1',
            'hostname': 'Mac-Studio',
            'osArch': 'darwin/arm64',
            'daemonStaticPubkey': base64Encode(_daemonPubKey),
            'pubkeyFingerprint': '',
            'online': true,
          },
        ],
      });
      return;
    }
    if (path == '/verdor.hub.v1.NodeDirectoryService/OpenRelaySession') {
      openRelayCalls++;
      if (openRelayDelay > Duration.zero) {
        await Future<void>.delayed(openRelayDelay);
      }
      await _writeJson(req, <String, dynamic>{
        'sessionId': 'rel-$openRelayCalls',
        'clientTicket': 'ticket-$openRelayCalls',
        'daemonStaticPubkey': base64Encode(_daemonPubKey),
        'pubkeyFingerprint': '',
        'relayWsPath': '/bridge/v1/relay/client',
      });
      return;
    }

    if (path == '/bridge/v1/relay/client' &&
        WebSocketTransformer.isUpgradeRequest(req)) {
      final ws = await WebSocketTransformer.upgrade(req);
      _activeSockets.add(ws);
      final responder = await NoiseNkHandshake.createResponder(
        localStaticKeyPair: _daemonKeyPair,
      );
      NoiseTransportPair? pair;
      final decrypted = StreamController<List<int>>();
      var sendChain = Future<void>.value();
      var recvChain = Future<void>.value();
      late YamuxSession session;

      ws.listen(
        (dynamic raw) {
          if (raw is! List<int>) {
            return;
          }
          recvChain = recvChain.then((_) async {
            if (pair == null) {
              await responder.readMessage1(raw);
              final (msg2, noise) = await responder.writeMessage2();
              pair = noise;
              ws.add(msg2);
              session = YamuxSession(
                isClient: false,
                incomingBytes: decrypted.stream,
                sendBytes: (plain) {
                  sendChain = sendChain.then((_) async {
                    if (ws.readyState != WebSocket.open) {
                      return;
                    }
                    for (final c in await noise.encryptChunks(plain)) {
                      if (ws.readyState == WebSocket.open) {
                        try {
                          ws.add(c);
                        } catch (_) {}
                      }
                    }
                  });
                },
                onIncomingStream: (ys) {
                  unawaited(() async {
                    final tcp = await Socket.connect(
                      InternetAddress.loopbackIPv4,
                      grpcPort,
                    );
                    ys.incoming.listen(
                      tcp.add,
                      onDone: () => unawaited(tcp.close()),
                    );
                    tcp.listen(ys.add, onDone: () => unawaited(ys.close()));
                  }());
                },
              );
              _sessions.add(session);
              return;
            }
            final plain = await pair!.decryptFrame(raw);
            if (!decrypted.isClosed) {
              decrypted.add(plain);
            }
          });
        },
        onDone: () {
          if (!decrypted.isClosed) {
            unawaited(decrypted.close());
          }
        },
      );
      return;
    }

    req.response.statusCode = HttpStatus.notFound;
    await req.response.close();
  }

  Future<void> _writeJson(HttpRequest req, Map<String, dynamic> body) async {
    req.response.statusCode = HttpStatus.ok;
    req.response.headers.contentType = ContentType.json;
    req.response.write(jsonEncode(body));
    await req.response.close();
  }

  Future<void> dispose() async {
    await dropActiveWebSockets();
    await hubServer.close(force: true);
    await grpcServer.shutdown();
  }
}

class _MinimalNodeService extends nodev1.NodeServiceBase {
  @override
  Future<nodev1.HandshakeResponse> handshake(
    ServiceCall call,
    nodev1.HandshakeRequest request,
  ) async => nodev1.HandshakeResponse(
    daemonId: 'daemon-r1',
    daemonVersion: '0.2.3-rc.14',
    protocolVersion: 1,
  );
  @override
  dynamic noSuchMethod(Invocation invocation) => super.noSuchMethod(invocation);
}

class _MinimalSessionService extends sessionv1.SessionServiceBase {
  @override
  Future<sessionv1.ListSessionsResponse> listSessions(
    ServiceCall call,
    sessionv1.ListSessionsRequest request,
  ) async => sessionv1.ListSessionsResponse();
  @override
  dynamic noSuchMethod(Invocation invocation) => super.noSuchMethod(invocation);
}

class _HoldingNoticeService extends noticev1.NoticeServiceBase {
  @override
  Stream<noticev1.NoticeFrame> watchNotices(
    ServiceCall call,
    noticev1.WatchNoticesRequest request,
  ) async* {
    while (!call.isCanceled) {
      await Future<void>.delayed(const Duration(milliseconds: 50));
    }
  }
}

class _NoopSystemLinkPort implements SystemLinkPort {
  @override
  Future<bool> openExternalUrl(String url) async => true;
  @override
  Future<String?> getInitialDeepLink() async => null;
  @override
  Stream<String> get onDeepLink => const Stream<String>.empty();
}
