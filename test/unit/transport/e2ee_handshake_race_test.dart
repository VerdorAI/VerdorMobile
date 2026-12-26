/// `[MOB-03]` Noise E2EE 握手转传输态异步空窗防丢帧与订阅释放单测（`spec/0003` <= 400 行）。
library;

import 'dart:async';
import 'dart:io';
import 'dart:typed_data';

import 'package:crypto/crypto.dart';
import 'package:cryptography/cryptography.dart';
import 'package:test/test.dart';
import 'package:verdor_mobile/platform/platform_ports.dart';
import 'package:verdor_mobile/transport/noise_nk_session.dart';
import 'package:verdor_mobile/transport/pure_dart_e2ee_tunnel.dart';
import 'package:verdor_mobile/transport/transport_contracts.dart';
import 'package:verdor_mobile/transport/yamux_codec.dart';

void main() {
  test(
    'PureDartE2eeTunnel 在 msg2 与 readMessage2 异步空窗内暂存早到密文帧，零丢包且 Nonce 不失步',
    () async {
      final daemonKp = await X25519().newKeyPair();
      final daemonPub = (await daemonKp.extractPublicKey()).bytes;
      final expectedPin = sha256.convert(daemonPub).bytes;

      final server = await HttpServer.bind(InternetAddress.loopbackIPv4, 0);
      final serverYamuxSessions = <YamuxSession>[];
      final serverSockets = <WebSocket>[];
      final serverPingRtts = <int>[];

      server.listen((HttpRequest req) async {
        if (!WebSocketTransformer.isUpgradeRequest(req)) {
          req.response.statusCode = HttpStatus.notFound;
          await req.response.close();
          return;
        }
        final ws = await WebSocketTransformer.upgrade(req);
        serverSockets.add(ws);

        final responder = await NoiseNkHandshake.createResponder(
          localStaticKeyPair: daemonKp,
        );
        NoiseTransportPair? serverPair;
        final serverRx = StreamController<List<int>>();
        var sendChain = Future<void>.value();
        var recvChain = Future<void>.value();

        ws.listen(
          (dynamic raw) {
            if (raw is! List<int>) {
              return;
            }
            recvChain = recvChain.then((_) async {
              if (serverPair == null) {
                await responder.readMessage1(raw);
                final (msg2, noise) = await responder.writeMessage2();
                serverPair = noise;

                // 关键复现：在发送 msg2 的同一突发批次内立即连发多帧加密 Yamux 控制帧（消耗 Nonce 0、1...），
                // 命中客户端 msg2Completer 刚完成但 handshake.readMessage2 尚未赋值的异步空窗！
                final yamux = YamuxSession(
                  isClient: false,
                  incomingBytes: serverRx.stream,
                  keepAliveInterval: const Duration(seconds: 30),
                  onPingRtt: serverPingRtts.add,
                  sendBytes: (Uint8List plain) {
                    sendChain = sendChain.then((_) async {
                      for (final c in await noise.encryptChunks(plain)) {
                        if (ws.readyState == WebSocket.open) {
                          try {
                            ws.add(c);
                          } catch (_) {}
                        }
                      }
                    });
                  },
                );
                serverYamuxSessions.add(yamux);

                ws.add(msg2);
                // 立即紧跟发出 2 次服务端 Yamux Ping（对应服务端出站 Nonce 0 与 Nonce 1）
                unawaited(yamux.ping(timeout: const Duration(seconds: 4)));
                unawaited(yamux.ping(timeout: const Duration(seconds: 4)));
                return;
              }
              final plain = await serverPair!.decryptFrame(raw);
              if (!serverRx.isClosed) {
                serverRx.add(plain);
              }
            });
          },
          onDone: () {
            if (!serverRx.isClosed) {
              unawaited(serverRx.close());
            }
          },
        );
      });

      final disconnectReasons = <Object?>[];
      final tunnel = PureDartE2eeTunnel(
        daemonId: 'daemon-race-01',
        trustStore: TofuTrustStore(InMemorySecureStorage()),
        keepAliveInterval: const Duration(seconds: 30),
        onDisconnected: disconnectReasons.add,
      );

      try {
        final wsUri = Uri.parse('ws://127.0.0.1:${server.port}/relay');
        await tunnel.connect(
          relayWssUri: wsUri,
          daemonStaticPubkey: daemonPub,
          expectedPinSha256: expectedPin,
        );

        // 若首帧（Nonce 0）被丢弃，后续帧解密将触发 ChaCha20-Poly1305 MAC 失败断链；
        // 修复后客户端不仅能按序解密早到的 2 帧 Ping 并回 ACK，还能正常双向测距与收发流数据。
        final rtt = await tunnel.measureRtt(timeout: const Duration(seconds: 4));
        expect(rtt, greaterThanOrEqualTo(0));
        expect(tunnel.isConnected, isTrue);
        expect(disconnectReasons, isEmpty);

        // 等待服务端收齐早发 2 帧 Ping 的 ACK，确认早到帧已被客户端 Yamux 完整消费。
        final deadline = DateTime.now().add(const Duration(seconds: 3));
        while (serverPingRtts.length < 2 && DateTime.now().isBefore(deadline)) {
          await Future<void>.delayed(const Duration(milliseconds: 15));
        }
        expect(serverPingRtts.length, greaterThanOrEqualTo(2));

        // 主动关闭隧道应取消 wsSub 且绝不误报意外断链回调
        await tunnel.close();
        expect(tunnel.isConnected, isFalse);
        expect(disconnectReasons, isEmpty);
      } finally {
        await tunnel.close();
        for (final s in serverYamuxSessions) {
          await s.close();
        }
        for (final ws in serverSockets) {
          try {
            await ws.close();
          } catch (_) {}
        }
        await server.close(force: true);
      }
    },
  );
}
