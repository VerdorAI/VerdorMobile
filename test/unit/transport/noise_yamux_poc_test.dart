/// Wave 1 传输层纯 Dart PoC 单元测试：Noise NK 握手、Yamux 10 MiB 吞吐与联合加密多路复用。
library;

import 'dart:async';
import 'dart:convert';
import 'dart:typed_data';

import 'package:crypto/crypto.dart';
import 'package:cryptography/cryptography.dart';
import 'package:test/test.dart';
import 'package:verdor_mobile/data/grpc_mobile_repositories.dart';
import 'package:verdor_mobile/domain/sdui/sdui_models.dart';
import 'package:verdor_mobile/transport/direct_tls_connector.dart';
import 'package:verdor_mobile/transport/noise_nk_session.dart';
import 'package:verdor_mobile/transport/yamux_codec.dart';

void main() {
  group('Noise_NK_25519_ChaChaPoly_SHA256', () {
    test('Initiator 与 Responder 完成 NK 握手并双向加密通信，篡改密文必拒收', () async {
      final x25519 = X25519();
      final daemonStatic = await x25519.newKeyPair();
      final daemonStaticPub = (await daemonStatic.extractPublicKey()).bytes;

      final initiator = await NoiseNkHandshake.createInitiator(
        remoteStaticPubkey: daemonStaticPub,
      );
      final responder = await NoiseNkHandshake.createResponder(
        localStaticKeyPair: daemonStatic,
      );

      final msg1 = await initiator.writeMessage1();
      final msg1Payload = await responder.readMessage1(msg1);
      expect(msg1Payload, isEmpty);

      final (msg2, serverPair) = await responder.writeMessage2();
      final clientPair = await initiator.readMessage2(msg2);

      // 双向帧加密通信
      final c2sPlain = utf8.encode('verdor-mobile-hello-daemon');
      final c2sFrames = await clientPair.encryptChunks(c2sPlain);
      expect(c2sFrames.length, equals(1));
      expect(c2sFrames.first, isNot(equals(c2sPlain)));
      expect(await serverPair.decryptFrame(c2sFrames.first), equals(c2sPlain));

      final s2cPlain = utf8.encode('verdor-daemon-ack-mobile');
      final s2cFrames = await serverPair.encryptChunks(s2cPlain);
      expect(await clientPair.decryptFrame(s2cFrames.first), equals(s2cPlain));

      // 篡改单字节密文必须触发 AEAD 认证异常
      final tampered = Uint8List.fromList(
        (await clientPair.encryptChunks(c2sPlain)).first,
      );
      tampered[tampered.length - 1] ^= 0xFF;
      expect(
        () => serverPair.decryptFrame(tampered),
        throwsA(isA<SecretBoxAuthenticationError>()),
      );
    });
  });

  group('Yamux v0 多路复用与 10 MiB 连续吞吐 PoC', () {
    test('Ping/ACK 与 4 条并发逻辑流双向交错传输无串流', () async {
      final c2s = StreamController<List<int>>();
      final s2c = StreamController<List<int>>();

      final serverSession = YamuxSession(
        isClient: false,
        incomingBytes: c2s.stream,
        sendBytes: s2c.add,
        onIncomingStream: (stream) {
          stream.incoming.listen(
            stream.add,
            onDone: () => unawaited(stream.close()),
          );
        },
      );
      final clientSession = YamuxSession(
        isClient: true,
        incomingBytes: s2c.stream,
        sendBytes: c2s.add,
      );

      await clientSession.ping();

      final futures = List<Future<void>>.generate(4, (idx) async {
        final stream = clientSession.openStream();
        final payload = utf8.encode('stream-$idx-${'x' * 2048}');
        final received = BytesBuilder(copy: false);
        final done = Completer<void>();
        stream.incoming.listen(received.add, onDone: done.complete);

        await stream.writeAsync(payload);
        await stream.close();
        await done.future;

        expect(received.toBytes(), equals(payload));
      });

      await Future.wait(futures);
      await clientSession.close();
      await serverSession.close();
      await c2s.close();
      await s2c.close();
    });

    test('10 MiB 连续数据流经 8 MiB 窗口流控完整送达且 SHA-256 逐字节一致', () async {
      const totalBytes = 10 * 1024 * 1024;
      final source = Uint8List(totalBytes);
      for (var i = 0; i < totalBytes; i++) {
        source[i] = (i * 31 + 17) & 0xFF;
      }
      final expectedHash = sha256.convert(source).toString();

      final c2s = StreamController<List<int>>();
      final s2c = StreamController<List<int>>();
      final received = BytesBuilder(copy: false);
      final recvDone = Completer<void>();

      final serverSession = YamuxSession(
        isClient: false,
        incomingBytes: c2s.stream,
        sendBytes: s2c.add,
        onIncomingStream: (stream) {
          stream.incoming.listen(
            received.add,
            onDone: () {
              if (!recvDone.isCompleted) {
                recvDone.complete();
              }
              unawaited(stream.close());
            },
          );
        },
      );
      final clientSession = YamuxSession(
        isClient: true,
        incomingBytes: s2c.stream,
        sendBytes: c2s.add,
      );

      final sw = Stopwatch()..start();
      final stream = clientSession.openStream();
      await stream.writeAsync(source);
      await stream.close();
      await recvDone.future.timeout(const Duration(seconds: 20));
      sw.stop();

      final actualBytes = received.takeBytes();
      expect(actualBytes.length, equals(totalBytes));
      expect(sha256.convert(actualBytes).toString(), equals(expectedHash));
      expect(sw.elapsedMilliseconds, lessThan(15000));

      await clientSession.close();
      await serverSession.close();
      await c2s.close();
      await s2c.close();
    });

    test('Noise NK + Yamux 联合端到端加密多路复用完整往返', () async {
      final x25519 = X25519();
      final daemonStatic = await x25519.newKeyPair();
      final daemonStaticPub = (await daemonStatic.extractPublicKey()).bytes;

      final initiator = await NoiseNkHandshake.createInitiator(
        remoteStaticPubkey: daemonStaticPub,
      );
      final responder = await NoiseNkHandshake.createResponder(
        localStaticKeyPair: daemonStatic,
      );
      await responder.readMessage1(await initiator.writeMessage1());
      final (msg2, serverNoise) = await responder.writeMessage2();
      final clientNoise = await initiator.readMessage2(msg2);

      final clientDecrypted = StreamController<List<int>>();
      final serverDecrypted = StreamController<List<int>>();
      var c2sChain = Future<void>.value();
      var s2cChain = Future<void>.value();

      void sendEncryptedC2S(Uint8List plain) {
        c2sChain = c2sChain.then((_) async {
          final frames = await clientNoise.encryptChunks(plain);
          for (final cipher in frames) {
            final decoded = await serverNoise.decryptFrame(cipher);
            if (!serverDecrypted.isClosed) {
              serverDecrypted.add(decoded);
            }
          }
        });
      }

      void sendEncryptedS2C(Uint8List plain) {
        s2cChain = s2cChain.then((_) async {
          final frames = await serverNoise.encryptChunks(plain);
          for (final cipher in frames) {
            final decoded = await clientNoise.decryptFrame(cipher);
            if (!clientDecrypted.isClosed) {
              clientDecrypted.add(decoded);
            }
          }
        });
      }

      final serverYamux = YamuxSession(
        isClient: false,
        incomingBytes: serverDecrypted.stream,
        sendBytes: sendEncryptedS2C,
        onIncomingStream: (stream) {
          stream.incoming.listen(
            stream.add,
            onDone: () => unawaited(stream.close()),
          );
        },
      );
      final clientYamux = YamuxSession(
        isClient: true,
        incomingBytes: clientDecrypted.stream,
        sendBytes: sendEncryptedC2S,
      );

      final stream = clientYamux.openStream();
      final payload = Uint8List.fromList(
        List<int>.generate(200 * 1024, (i) => i & 0xFF),
      );
      final echoed = BytesBuilder(copy: false);
      final done = Completer<void>();
      stream.incoming.listen(echoed.add, onDone: done.complete);

      await stream.writeAsync(payload);
      await stream.close();
      await done.future.timeout(const Duration(seconds: 15));

      expect(echoed.toBytes(), equals(payload));

      await clientYamux.close();
      await serverYamux.close();
      await c2sChain;
      await s2cChain;
      await clientDecrypted.close();
      await serverDecrypted.close();
    });
  });

  group('DirectTlsConnector 与 UnifiedDiff 解析辅助校验', () {
    test('指纹字符串归一化兼容冒号、横线与大小写', () {
      expect(
        DirectTlsConnector.normalizeHexFingerprint('A4:F9-02C8 91bE'),
        equals('a4f902c891be'),
      );
    });

    test('parseUnifiedDiff 正确统计增删行与行号', () {
      const patch =
          '--- a/internal/payment/callback.go\n'
          '+++ b/internal/payment/callback.go\n'
          '@@ -40,4 +41,6 @@ func HandleCallback()\n'
          ' ctxLine()\n'
          '-oldCheck()\n'
          '+lock()\n'
          '+defer unlock()\n';

      final diff = GrpcWorkspaceRepository.parseUnifiedDiff(
        relativePath: 'internal/payment/callback.go',
        rawPatch: patch,
      );
      expect(diff.fileName, equals('callback.go'));
      expect(diff.additions, equals(2));
      expect(diff.deletions, equals(1));
      expect(diff.lines.length, equals(4));
      expect(diff.lines[0].kind, equals(DiffLineKind.context));
      expect(diff.lines[1].kind, equals(DiffLineKind.removed));
      expect(diff.lines[2].kind, equals(DiffLineKind.added));
      expect(diff.lines[2].lineNumber, equals(42));
      expect(diff.lines[3].lineNumber, equals(43));
    });
  });
}
