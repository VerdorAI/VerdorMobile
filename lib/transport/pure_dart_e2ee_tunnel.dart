/// 一期主力纯 Dart 零知识 E2EE 隧道（WebSocket + Noise `NK` + Yamux v0）。
///
/// 依据 `design/0004`、`design/0018` 与 `BUG 0184`：
/// 1. 建连前强制经 [TofuTrustStore] 校验远端静态公钥摘要；
/// 2. 在单条 WebSocket Binary 信道上完成 `Noise_NK_25519_ChaChaPoly_SHA256` 2-RTT 握手；
/// 3. 在解密字节流之上拉起 [YamuxSession]（带 `25s / 45s` 错峰保活、高优控制帧与实时 RTT 回调），
///    出站经 `WebSocket.addStream` 感知底层 TCP 背压并设 `30s` 排空熔断超时；
/// 4. 严禁设置无条件高频 `ws.pingInterval`（规避弱网下行背压期间触发 Hub/Daemon
///    `coder/websocket` `writeControl(5s)` 回写 `opPong` 抢锁误杀）；
/// 5. 底层断链、解密失败、排空超时或 Yamux 保活失败时精确触发一次 [onDisconnected]，消除「假在线」。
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
    this.keepAliveInterval = YamuxProtocol.defaultKeepAliveInterval,
    this.keepAliveTimeout = YamuxProtocol.defaultKeepAliveTimeout,
    this.drainTimeout = const Duration(seconds: 30),
    this.onPingRtt,
    this.onDisconnected,
    Future<WebSocket> Function(Uri uri)? webSocketConnector,
  }) : _webSocketConnector =
           webSocketConnector ?? ((Uri u) => WebSocket.connect(u.toString()));

  /// 目标远端设备唯一标识。
  final String daemonId;

  /// TOFU 公钥信任库。
  final TofuTrustStore trustStore;

  /// Noise 握手超时时间（与 `VerdorDaemon` 15 秒一致）。
  final Duration handshakeTimeout;

  /// Yamux 会话级保活 Ping 周期（默认 25 秒）。
  final Duration keepAliveInterval;

  /// Yamux 单次保活 Ping 超时上限（默认 45 秒）。
  final Duration keepAliveTimeout;

  /// 底层 WebSocket 单批次加密帧发送排空超时（默认 30 秒，快速熔断半开死连接）。
  final Duration drainTimeout;

  /// 每次 Yamux Ping ACK 到达时的实时往返延迟回调（毫秒）。
  final void Function(int rttMs)? onPingRtt;

  /// 隧道在建连成功后因非主动关闭而中断时的唯一通知回调。
  final void Function(Object? reason)? onDisconnected;

  final Future<WebSocket> Function(Uri uri) _webSocketConnector;

  WebSocket? _ws;
  StreamSubscription<dynamic>? _wsSub;
  YamuxSession? _yamux;
  StreamController<List<int>>? _decryptedRx;
  Future<void> _sendChain = Future<void>.value();
  Future<void> _recvChain = Future<void>.value();
  bool _established = false;
  bool _manualClose = false;
  bool _disconnectNotified = false;

  @override
  bool get isConnected =>
      _established &&
      !_manualClose &&
      _ws != null &&
      _ws!.readyState == WebSocket.open &&
      _yamux != null &&
      !_yamux!.isClosed;

  @override
  Future<void> connect({
    required Uri relayWssUri,
    required List<int> daemonStaticPubkey,
    required List<int> expectedPinSha256,
  }) async {
    _established = false;
    _manualClose = false;
    _disconnectNotified = false;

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

    final ws = await _webSocketConnector(relayWssUri).timeout(handshakeTimeout);
    // 严守 BUG 0184：不启用 ws.pingInterval，避免弱网背压下触发 Hub/Daemon writeControl(5s) 锁冲突误杀。
    ws.pingInterval = null;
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
    final pendingEncryptedFrames = <Uint8List>[];

    void enqueueDecrypt(NoiseTransportPair pair, Uint8List cipherFrame) {
      // 严格串行化入站解密与写入顺序，确保 Noise Nonce 与 Yamux 帧边界完全同步。
      _recvChain = _recvChain.then((_) async {
        if (_manualClose || decryptedRx.isClosed) {
          return;
        }
        try {
          final plain = await pair.decryptFrame(cipherFrame);
          if (!decryptedRx.isClosed) {
            decryptedRx.add(plain);
          }
        } catch (err) {
          await _handleUnexpectedClose(err);
        }
      });
    }

    _wsSub = ws.listen(
      (dynamic rawFrame) {
        if (rawFrame is! List<int>) {
          return;
        }
        final frameCopy = Uint8List.fromList(rawFrame);
        if (!msg2Completer.isCompleted) {
          msg2Completer.complete(frameCopy);
          return;
        }
        final pair = transportPair;
        if (pair == null) {
          // msg2 已接收但 readMessage2 尚未完成异步密钥派生：暂存早到密文帧，严禁丢弃导致 Nonce 失步！
          pendingEncryptedFrames.add(frameCopy);
          return;
        }
        enqueueDecrypt(pair, frameCopy);
      },
      onError: (Object err) {
        if (!msg2Completer.isCompleted) {
          msg2Completer.completeError(
            const VerdorError(
              kind: VerdorErrorKind.network,
              userMessage: '加密中继连接中断，请稍后重试。',
            ),
          );
        }
        unawaited(_handleUnexpectedClose(err));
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
        unawaited(_handleUnexpectedClose(StateError('Relay WebSocket closed')));
      },
    );

    final msg2 = await msg2Completer.future.timeout(handshakeTimeout);
    final activePair = await handshake.readMessage2(msg2);

    _yamux = YamuxSession(
      isClient: true,
      incomingBytes: decryptedRx.stream,
      keepAliveInterval: keepAliveInterval,
      keepAliveTimeout: keepAliveTimeout,
      onPingRtt: onPingRtt,
      onClosed: (Object? reason) {
        if (!_manualClose) {
          unawaited(_handleUnexpectedClose(reason ?? StateError('Yamux closed')));
        }
      },
      sendBytes: (Uint8List frameBytes) =>
          _sendEncryptedWithBackpressure(activePair, frameBytes),
    );

    // 在同一同步事件轮次内按严格到达顺序排空暂存密文帧并切换至实时传输态，零丢包、零乱序。
    for (final buffered in pendingEncryptedFrames) {
      enqueueDecrypt(activePair, buffered);
    }
    pendingEncryptedFrames.clear();
    transportPair = activePair;
    _established = true;
  }

  @override
  Future<TunnelByteStream> openStream() async {
    final yamux = _yamux;
    if (yamux == null || yamux.isClosed) {
      throw const VerdorError(
        kind: VerdorErrorKind.network,
        userMessage: '加密隧道尚未就绪，请先建立设备连接。',
      );
    }
    return yamux.openStream();
  }

  @override
  Future<int> measureRtt({
    Duration timeout = const Duration(seconds: 10),
  }) async {
    final yamux = _yamux;
    if (yamux == null || yamux.isClosed) {
      throw const VerdorError(
        kind: VerdorErrorKind.network,
        userMessage: '加密隧道尚未就绪，无法测量网络延迟。',
      );
    }
    return yamux.ping(timeout: timeout);
  }

  @override
  Future<void> close() async {
    _manualClose = true;
    await _closeResources();
  }

  // ==========================================================================
  // 私有背压发送与意外断链收口
  // ==========================================================================

  Future<void> _sendEncryptedWithBackpressure(
    NoiseTransportPair pair,
    Uint8List frameBytes,
  ) {
    final task = _sendChain.then((_) async {
      final currentWs = _ws;
      if (currentWs == null ||
          currentWs.readyState != WebSocket.open ||
          _manualClose) {
        throw StateError('Relay WebSocket is not open');
      }
      final encryptedFrames = await pair.encryptChunks(frameBytes);
      if (encryptedFrames.isEmpty) {
        return;
      }
      if (_ws == null || currentWs.readyState != WebSocket.open) {
        throw StateError('Relay WebSocket closed before send');
      }
      // 使用 addStream 接入 Dart VM 底层 Socket pause/resume 真实背压，并附加排空熔断超时。
      await currentWs
          .addStream(Stream<List<int>>.fromIterable(encryptedFrames))
          .timeout(
            drainTimeout,
            onTimeout: () => throw TimeoutException(
              'Relay WebSocket send drain timed out after ${drainTimeout.inSeconds}s',
            ),
          );
    });
    _sendChain = task.catchError((Object _) {});
    return task;
  }

  Future<void> _handleUnexpectedClose(Object? reason) async {
    final shouldNotify = _established && !_manualClose && !_disconnectNotified;
    if (shouldNotify) {
      _disconnectNotified = true;
    }
    await _closeResources(error: reason);
    if (shouldNotify) {
      onDisconnected?.call(reason);
    }
  }

  Future<void> _closeResources({Object? error}) async {
    _established = false;
    final wsSub = _wsSub;
    _wsSub = null;
    if (wsSub != null) {
      try {
        await wsSub.cancel();
      } catch (_) {}
    }
    final yamux = _yamux;
    _yamux = null;
    if (yamux != null) {
      await yamux.close(error: error);
    }
    final rx = _decryptedRx;
    _decryptedRx = null;
    if (rx != null && !rx.isClosed) {
      await rx.close();
    }
    final ws = _ws;
    _ws = null;
    if (ws != null) {
      try {
        await ws.close();
      } catch (_) {}
    }
    _sendChain = Future<void>.value();
    _recvChain = Future<void>.value();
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
