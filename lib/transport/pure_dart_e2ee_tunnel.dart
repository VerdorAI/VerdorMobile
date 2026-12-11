/// 一期主力纯 Dart 零知识 E2EE 隧道（WebSocket + Noise `NK` + Yamux v0）。
///
/// 依据 `design/0018`：
/// 1. 建连前强制经 [TofuTrustStore] 校验远端静态公钥摘要；
/// 2. 在单条 WebSocket Binary 信道上完成 `Noise_NK_25519_ChaChaPoly_SHA256` 2-RTT 握手；
/// 3. 在解密字节流之上拉起 [YamuxSession] 实现多路复用，对上层暴露 [TunnelTransport]。
library;

import 'dart:async';
import 'dart:io';
import 'dart:typed_data';

import 'package:crypto/crypto.dart';
import 'package:verdor_mobile/core/errors/verdor_error.dart';
import 'package:verdor_mobile/transport/noise_nk_session.dart';
import 'package:verdor_mobile/transport/transport_contracts.dart';
import 'package:verdor_mobile/transport/yamux_codec.dart';

/// 纯 Dart 实现的零知识多路复用加密隧道。
class PureDartE2eeTunnel implements TunnelTransport {
  /// 构造纯 Dart 隧道实例，[trustStore] 用于强制执行 TOFU 指纹钉扎。
  PureDartE2eeTunnel({
    required this.daemonId,
    required this.trustStore,
    this.handshakeTimeout = const Duration(seconds: 15),
  });

  /// 目标远端设备唯一标识。
  final String daemonId;

  /// TOFU 公钥信任库。
  final TofuTrustStore trustStore;

  /// Noise 握手超时时间（与 `VerdorDaemon` 15 秒一致）。
  final Duration handshakeTimeout;

  WebSocket? _ws;
  YamuxSession? _yamux;
  StreamController<List<int>>? _decryptedRx;
  Future<void> _sendChain = Future<void>.value();
  Future<void> _recvChain = Future<void>.value();

  @override
  Future<void> connect({
    required Uri relayWssUri,
    required List<int> daemonStaticPubkey,
    required List<int> expectedPinSha256,
  }) async {
    final observedSha = sha256.convert(daemonStaticPubkey).bytes;
      if (expectedPinSha256.isNotEmpty &&
        !_bytesEqual(observedSha, expectedPinSha256)) {
      throw VerdorError(
        kind: VerdorErrorKind.trustPinMismatch,
        userMessage: '远端设备公钥指纹校验失败，已中止加密连接。',
        daemonId: daemonId,
      );
    }
    await trustStore.verifyOrPin(
      daemonId: daemonId,
      observedSha256: observedSha,
    );

    final ws = await WebSocket.connect(relayWssUri.toString()).timeout(
      handshakeTimeout,
    );
    _ws = ws;

    final handshake = await NoiseNkHandshake.createInitiator(
      remoteStaticPubkey: daemonStaticPubkey,
    );
    final msg1 = await handshake.writeMessage1();
    ws.add(msg1);

    final msg2Completer = Completer<List<int>>();
    final decryptedRx = StreamController<List<int>>();
    _decryptedRx = decryptedRx;
    NoiseTransportPair? transportPair;

    ws.listen(
      (dynamic rawFrame) {
        if (rawFrame is! List<int>) {
          return;
        }
        if (!msg2Completer.isCompleted) {
          msg2Completer.complete(rawFrame);
          return;
        }
        final pair = transportPair;
        if (pair == null) {
          return;
        }
        // 严格串行化入站解密与写入顺序，确保 Noise Nonce 与 Yamux 帧边界完全同步。
        _recvChain = _recvChain.then((_) async {
          try {
            final plain = await pair.decryptFrame(rawFrame);
            if (!decryptedRx.isClosed) {
              decryptedRx.add(plain);
            }
          } catch (_) {
            await close();
          }
        });
      },
      onError: (_) {
        if (!msg2Completer.isCompleted) {
          msg2Completer.completeError(
            const VerdorError(
              kind: VerdorErrorKind.network,
              userMessage: '加密中继连接中断，请稍后重试。',
            ),
          );
        }
        unawaited(close());
      },
      onDone: () {
        if (!msg2Completer.isCompleted) {
          msg2Completer.completeError(
            const VerdorError(
              kind: VerdorErrorKind.network,
              userMessage: '远端设备在加密握手完成前关闭了连接。',
            ),
          );
        }
        unawaited(close());
      },
    );

    final msg2 = await msg2Completer.future.timeout(handshakeTimeout);
    transportPair = await handshake.readMessage2(msg2);

    _yamux = YamuxSession(
      isClient: true,
      incomingBytes: decryptedRx.stream,
      sendBytes: (Uint8List frameBytes) {
        final pair = transportPair!;
        // 串行化加密发帧，确保 Noise Nonce 严格单调递增。
        _sendChain = _sendChain.then((_) async {
          final currentWs = _ws;
          if (currentWs == null || currentWs.readyState != WebSocket.open) {
            return;
          }
          try {
            final encryptedFrames = await pair.encryptChunks(frameBytes);
            for (final ef in encryptedFrames) {
              if (_ws == null || currentWs.readyState != WebSocket.open) {
                break;
              }
              currentWs.add(ef);
            }
          } on StateError {
            // 连接已关闭时静默终止发帧，避免异步 Zone 抛未捕获异常。
          } on SocketException {
            // 底层通道断开，由 onDone/onError 统一收口关闭。
          }
        });
      },
    );
  }

  @override
  Future<TunnelByteStream> openStream() async {
    final yamux = _yamux;
    if (yamux == null) {
      throw const VerdorError(
        kind: VerdorErrorKind.network,
        userMessage: '加密隧道尚未就绪，请先建立设备连接。',
      );
    }
    return yamux.openStream();
  }

  @override
  Future<void> close() async {
    final yamux = _yamux;
    _yamux = null;
    if (yamux != null) {
      await yamux.close();
    }
    final rx = _decryptedRx;
    _decryptedRx = null;
    if (rx != null && !rx.isClosed) {
      await rx.close();
    }
    final ws = _ws;
    _ws = null;
    if (ws != null) {
      await ws.close();
    }
  }

  static bool _bytesEqual(List<int> a, List<int> b) {
    if (a.length != b.length) {
      return false;
    }
    var diff = 0;
    for (var i = 0; i < a.length; i++) {
      diff |= a[i] ^ b[i];
    }
    return diff == 0;
  }
}
