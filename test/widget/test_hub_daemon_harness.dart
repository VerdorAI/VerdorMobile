/// 端到端真实 Hub + Noise NK + Yamux + gRPC 进程内测试脚手架（`spec/0003` <= 400 行）。
library;

import 'dart:async';
import 'dart:convert';
import 'dart:io';
import 'dart:typed_data';

import 'package:cryptography/cryptography.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:grpc/grpc.dart';
import 'package:verdor_mobile/features/workspace_state.dart';
import 'package:verdor_mobile/platform/platform_ports.dart';
import 'package:verdor_mobile/transport/device_connection_manager.dart';
import 'package:verdor_mobile/transport/hub_oauth_service.dart';
import 'package:verdor_mobile/transport/noise_nk_session.dart';
import 'package:verdor_mobile/transport/transport_contracts.dart';
import 'package:verdor_mobile/transport/yamux_codec.dart';

import 'test_mock_grpc_services.dart';

/// 轮询等待异步真实网络/gRPC 帧渲染出目标 [finder]。
Future<void> waitUntilFound(
  WidgetTester tester,
  Finder finder, {
  Duration timeout = const Duration(seconds: 6),
}) async {
  final deadline = DateTime.now().add(timeout);
  while (DateTime.now().isBefore(deadline)) {
    await tester.pump(const Duration(milliseconds: 40));
    if (finder.evaluate().isNotEmpty) {
      return;
    }
    await Future<void>.delayed(const Duration(milliseconds: 25));
  }
  await tester.pump();
}

/// 进程内真实 VerdorHub（HTTP+WSS）与 VerdorDaemon（Noise NK + Yamux + gRPC）测试桩。
class TestHubDaemonHarness {
  TestHubDaemonHarness._({
    required this.hubServer,
    required this.grpcServer,
    required this.hubUrl,
    required this.resolvedApprovals,
    required this.sessions,
  });

  final HttpServer hubServer;
  final Server grpcServer;
  final String hubUrl;
  final List<String> resolvedApprovals;
  final List<YamuxSession> sessions;

  static Future<TestHubDaemonHarness> start() async {
    final resolvedApprovals = <String>[];
    final grpcServer = Server.create(
      services: buildHarnessGrpcServices(resolvedApprovals),
    );
    await grpcServer.serve(address: InternetAddress.loopbackIPv4, port: 0);
    final grpcPort = grpcServer.port!;

    final x25519 = X25519();
    final daemonKeyPair = await x25519.newKeyPair();
    final daemonStaticPub = (await daemonKeyPair.extractPublicKey()).bytes;
    final sessions = <YamuxSession>[];

    final hubServer = await HttpServer.bind(InternetAddress.loopbackIPv4, 0);
    hubServer.listen((HttpRequest req) async {
      final path = req.uri.path;
      if (path.startsWith('/bridge/v1/relay/client') &&
          WebSocketTransformer.isUpgradeRequest(req)) {
        final ws = await WebSocketTransformer.upgrade(req);
        unawaited(_serveNoiseYamuxWs(ws, daemonKeyPair, grpcPort, sessions));
        return;
      }

      await utf8.decodeStream(req);
      req.response.headers.contentType = ContentType.json;
      if (path == '/oauth/token') {
        req.response.statusCode = HttpStatus.ok;
        req.response.write(
          jsonEncode(<String, dynamic>{
            'access_token': 'real-jwt',
            'token_type': 'Bearer',
            'expires_in': 3600,
            'access_expires_ms':
                DateTime.now().millisecondsSinceEpoch + 3600 * 1000,
            'refresh_token': 'real-refresh',
            'refresh_expires_ms':
                DateTime.now().millisecondsSinceEpoch + 86400 * 1000,
            'scope': 'relay',
            'grant_id': 'g-1',
            'user_id': 'u-1',
            'username': 'xiao_lfeng',
            'role': 'owner',
          }),
        );
      } else if (path == '/verdor.hub.v1.NodeDirectoryService/ListMyNodes') {
        req.response.statusCode = HttpStatus.ok;
        req.response.write(
          jsonEncode(<String, dynamic>{
            'nodes': <Map<String, dynamic>>[
              <String, dynamic>{
                'daemonId': 'daemon-real-1',
                'hostname': 'MacBook-Studio',
                'osArch': 'darwin/arm64',
                'daemonStaticPubkey': base64Encode(daemonStaticPub),
                'pubkeyFingerprint': 'b7e3-91a4',
                'online': true,
              },
            ],
          }),
        );
      } else if (path ==
          '/verdor.hub.v1.NodeDirectoryService/OpenRelaySession') {
        req.response.statusCode = HttpStatus.ok;
        req.response.write(
          jsonEncode(<String, dynamic>{
            'sessionId': 'relay-1',
            'clientTicket': 'ticket-once',
            'daemonStaticPubkey': base64Encode(daemonStaticPub),
            'pubkeyFingerprint': 'b7e3-91a4',
            'relayWsPath': '/bridge/v1/relay/client',
          }),
        );
      } else {
        req.response.statusCode = HttpStatus.notFound;
      }
      await req.response.close();
    });

    return TestHubDaemonHarness._(
      hubServer: hubServer,
      grpcServer: grpcServer,
      hubUrl: 'http://127.0.0.1:${hubServer.port}',
      resolvedApprovals: resolvedApprovals,
      sessions: sessions,
    );
  }

  static Future<void> _serveNoiseYamuxWs(
    WebSocket ws,
    SimpleKeyPair daemonKeyPair,
    int grpcPort,
    List<YamuxSession> sessions,
  ) async {
    final responder = await NoiseNkHandshake.createResponder(
      localStaticKeyPair: daemonKeyPair,
    );
    NoiseTransportPair? pair;
    final decrypted = StreamController<List<int>>();
    var sendChain = Future<void>.value();
    var recvChain = Future<void>.value();
    YamuxSession? yamux;

    ws.listen(
      (dynamic raw) {
        if (raw is! List<int>) {
          return;
        }
        if (pair == null) {
          unawaited(() async {
            await responder.readMessage1(raw);
            final (msg2, p) = await responder.writeMessage2();
            pair = p;
            ws.add(msg2);
            final y = YamuxSession(
              isClient: false,
              incomingBytes: decrypted.stream,
              sendBytes: (Uint8List plain) {
                sendChain = sendChain.then((_) async {
                  for (final cipher in await p.encryptChunks(plain)) {
                    ws.add(cipher);
                  }
                });
              },
              onIncomingStream: (stream) {
                unawaited(() async {
                  final tcp = await Socket.connect(
                    InternetAddress.loopbackIPv4,
                    grpcPort,
                  );
                  stream.incoming.listen(
                    tcp.add,
                    onDone: () => unawaited(tcp.close()),
                  );
                  tcp.listen(
                    stream.add,
                    onDone: () => unawaited(stream.close()),
                  );
                }());
              },
            );
            sessions.add(y);
            yamux = y;
          }());
          return;
        }
        final activePair = pair!;
        recvChain = recvChain.then((_) async {
          final plain = await activePair.decryptFrame(raw);
          if (!decrypted.isClosed) {
            decrypted.add(plain);
          }
        });
      },
      onDone: () {
        unawaited(yamux?.close());
        if (!decrypted.isClosed) {
          unawaited(decrypted.close());
        }
      },
    );
  }

  Future<void> dispose() async {
    for (final s in sessions) {
      await s.close();
    }
    await hubServer.close(force: true);
    await grpcServer.shutdown();
  }
}

/// 构造隔离的测试用 [MobileRuntimeServices]。
MobileRuntimeServices createTestRuntimeServices({
  required Stream<String> deepLinkStream,
  required Future<bool> Function(String url) onOpenExternalUrl,
  InMemorySecureStorage? storage,
  String? qrScanResult,
}) {
  final store = storage ?? InMemorySecureStorage();
  final oauth = HubOAuthService();
  final trust = TofuTrustStore(store);
  return MobileRuntimeServices(
    storage: store,
    biometric: const StubBiometricPort(),
    liveActivity: const StubLiveActivityPort(),
    qrScanner: _TestQrScannerPort(qrScanResult),
    systemLink: _TestSystemLinkPort(
      deepLinkStream: deepLinkStream,
      onOpenExternalUrl: onOpenExternalUrl,
    ),
    oauthService: oauth,
    trustStore: trust,
    connectionManager: DeviceConnectionManager(
      trustStore: trust,
      oauthService: oauth,
    ),
  );
}

class _TestQrScannerPort implements QrScannerPort {
  const _TestQrScannerPort(this.result);
  final String? result;

  @override
  Future<String?> scanPairingQr() async => result;
}

class _TestSystemLinkPort implements SystemLinkPort {
  const _TestSystemLinkPort({
    required this.deepLinkStream,
    required this.onOpenExternalUrl,
  });

  final Stream<String> deepLinkStream;
  final Future<bool> Function(String url) onOpenExternalUrl;

  @override
  Future<bool> openExternalUrl(String url) => onOpenExternalUrl(url);

  @override
  Future<String?> getInitialDeepLink() async => null;

  @override
  Stream<String> get onDeepLink => deepLinkStream;
}
