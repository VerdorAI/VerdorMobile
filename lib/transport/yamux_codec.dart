/// 独立纯 Dart HashiCorp Yamux v0 多路复用编解码器与流控状态机。
///
/// 依据 `design/0004`、`design/0018`、`spec/0013` 与 `BUG 0184`：
/// - 不整包引入重型 `dart_libp2p`，严格按 HashiCorp Yamux v0 线协议（12 字节大端帧头、
///   8 MiB 接收窗、客户端奇数流 ID、自动 Ping ACK 与 WindowUpdate 回发）与 Go 端互通；
/// - 单条 [YamuxStream] 通过串行写链严保同流 `Data` 与 `FIN` 帧顺序，彻底杜绝发送窗口
///   恢复时的并发写交错撕裂 HTTP/2 帧；
/// - [YamuxSession] 采用控制帧高优队列 + 数据帧普通队列双层发帧泵、线性双端队列分片
///   读缓冲与错峰周期保活 Ping（`25s` 间隔 / `45s` 超时），实时回调真实往返 RTT。
library;

import 'dart:async';
import 'dart:collection';
import 'dart:typed_data';

import 'package:verdor_mobile/transport/transport_contracts.dart';

/// Yamux v0 协议常量定义。
abstract final class YamuxProtocol {
  /// 协议版本号（固定为 `0`）。
  static const int version = 0;

  /// 帧头固定字节长度（12 字节）。
  static const int headerSize = 12;

  /// 初始默认接收窗口（256 KiB，协议规范硬性规定）。
  static const int initialWindowSize = 256 * 1024;

  /// 幽篁约定的单流最大接收窗口（8 MiB，与 `VerdorDaemon` 对齐）。
  static const int maxStreamWindowSize = 8 * 1024 * 1024;

  /// 单条 Data 帧最大负载分片（32 KiB，与桌面端对齐以留出控制帧高优插队间隙）。
  static const int maxFramePayload = 32 * 1024;

  /// 客户端默认保活 Ping 周期（25 秒，与 Hub 20s / Daemon 30s 错峰，BUG 0184）。
  static const Duration defaultKeepAliveInterval = Duration(seconds: 25);

  /// 单次保活 Ping 默认超时预算（45 秒，匹配 8 MiB 流窗口排空预算，BUG 0184）。
  static const Duration defaultKeepAliveTimeout = Duration(seconds: 45);

  /// 帧类型：数据帧。
  static const int typeData = 0x0;

  /// 帧类型：窗口更新帧。
  static const int typeWindowUpdate = 0x1;

  /// 帧类型：保活 Ping 帧。
  static const int typePing = 0x2;

  /// 帧类型：会话终止 GoAway 帧。
  static const int typeGoAway = 0x3;

  /// 标志位：新建流 SYN。
  static const int flagSyn = 0x1;

  /// 标志位：确认 ACK。
  static const int flagAck = 0x2;

  /// 标志位：半关闭 FIN。
  static const int flagFin = 0x4;

  /// 标志位：强制重置 RST。
  static const int flagRst = 0x8;
}

/// 已解码的 Yamux 帧结构。
class YamuxFrame {
  /// 构造 Yamux 帧。
  const YamuxFrame({
    required this.type,
    required this.flags,
    required this.streamId,
    required this.length,
    this.payload = const <int>[],
  });

  /// 帧类型（Data / WindowUpdate / Ping / GoAway）。
  final int type;

  /// 标志位掩码（SYN / ACK / FIN / RST）。
  final int flags;

  /// 流标识（会话级 Ping / GoAway 固定为 `0`）。
  final int streamId;

  /// Data 帧表示负载长度；WindowUpdate 表示窗口增量；Ping 表示不透明回显值。
  final int length;

  /// Data 帧负载字节。
  final List<int> payload;

  /// 将帧序列化为大端线字节。
  Uint8List encode() {
    final payloadLen = type == YamuxProtocol.typeData ? payload.length : 0;
    final out = Uint8List(YamuxProtocol.headerSize + payloadLen);
    final bd = ByteData.sublistView(out);
    bd.setUint8(0, YamuxProtocol.version);
    bd.setUint8(1, type);
    bd.setUint16(2, flags, Endian.big);
    bd.setUint32(4, streamId, Endian.big);
    bd.setUint32(
      8,
      type == YamuxProtocol.typeData ? payloadLen : length,
      Endian.big,
    );
    if (payloadLen > 0) {
      out.setRange(YamuxProtocol.headerSize, out.length, payload);
    }
    return out;
  }
}

/// 单条 Yamux 逻辑双向字节流，实现 [TunnelByteStream]。
///
/// 所有经 [add]、[writeAsync] 与 [close] 发起的出站操作严格挂载至同一条 FIFO 串行写链，
/// 确保发送窗口耗尽挂起后恢复时绝不会并发交错写坏上层 HTTP/2 帧结构（BUG 0184）。
class YamuxStream implements TunnelByteStream {
  YamuxStream._({
    required this.streamId,
    required this._session,
    required int initialSendWindow,
  }) : _sendWindow = initialSendWindow;

  /// 当前流的唯一 ID（客户端为奇数，服务端为偶数）。
  final int streamId;
  final YamuxSession _session;
  final StreamController<List<int>> _incomingController =
      StreamController<List<int>>();

  int _sendWindow;
  int _unackedRecvBytes = 0;
  bool _writeClosing = false;
  bool _localClosed = false;
  bool _remoteClosed = false;
  bool _resetFlag = false;
  Future<void> _writeChain = Future<void>.value();
  Future<void>? _closeFuture;
  final List<Completer<void>> _windowWaiters = <Completer<void>>[];

  @override
  Stream<List<int>> get incoming => _incomingController.stream;

  /// 当前剩余可发送窗口字节数（用于单测验证流控状态）。
  int get sendWindow => _sendWindow;

  /// 当前流是否已进入本地关闭、半关闭或远端重置态。
  bool get isLocalClosed => _writeClosing || _localClosed || _resetFlag;

  @override
  void add(List<int> data) {
    if (_writeClosing || _localClosed || _resetFlag || data.isEmpty) {
      return;
    }
    final snapshot = Uint8List.fromList(data);
    final task = _writeChain.then((_) => _writeSerial(snapshot));
    // `add` 为无返回值接口，捕获流关闭/重置导致的异步错误避免未处理 Zone 异常。
    _writeChain = task.catchError((Object _) {});
  }

  /// 按串行写链、窗口流控与最大帧分片异步写入数据，窗口耗尽时自动挂起等待 `WindowUpdate`。
  Future<void> writeAsync(List<int> data) {
    if (_resetFlag || _localClosed || _writeClosing) {
      return Future<void>.error(
        StateError('Yamux stream $streamId already closed'),
      );
    }
    if (data.isEmpty) {
      return _writeChain;
    }
    final snapshot = Uint8List.fromList(data);
    final task = _writeChain.then((_) => _writeSerial(snapshot));
    _writeChain = task.catchError((Object _) {});
    return task;
  }

  @override
  Future<void> close() {
    if (_localClosed || _resetFlag) {
      return _closeFuture ?? Future<void>.value();
    }
    if (_closeFuture != null) {
      return _closeFuture!;
    }
    _writeClosing = true;
    final task = _writeChain.then((_) async {
      if (_localClosed || _resetFlag) {
        return;
      }
      _localClosed = true;
      _wakeWindowWaiters();
      try {
        await _session._sendFrame(
          YamuxFrame(
            type: YamuxProtocol.typeWindowUpdate,
            flags: YamuxProtocol.flagFin,
            streamId: streamId,
            length: 0,
          ),
          highPriority: true,
        );
      } catch (_) {
        // 底层会话可能已同步关闭，忽略 FIN 发送失败。
      }
      _checkCleanup();
    });
    _closeFuture = task;
    _writeChain = task.catchError((Object _) {});
    return task;
  }

  Future<void> _writeSerial(Uint8List data) async {
    var offset = 0;
    while (offset < data.length) {
      if (_localClosed || _resetFlag || _session.isClosed) {
        throw StateError('Yamux stream $streamId already closed');
      }
      while (_sendWindow <= 0 &&
          !_localClosed &&
          !_resetFlag &&
          !_session.isClosed) {
        final waiter = Completer<void>();
        _windowWaiters.add(waiter);
        await waiter.future;
      }
      if (_localClosed || _resetFlag || _session.isClosed) {
        throw StateError('Yamux stream $streamId closed while waiting window');
      }
      final remaining = data.length - offset;
      var chunkLen = remaining;
      if (chunkLen > YamuxProtocol.maxFramePayload) {
        chunkLen = YamuxProtocol.maxFramePayload;
      }
      if (chunkLen > _sendWindow) {
        chunkLen = _sendWindow;
      }
      _sendWindow -= chunkLen;
      final chunk = Uint8List.sublistView(data, offset, offset + chunkLen);
      offset += chunkLen;
      await _session._sendFrame(
        YamuxFrame(
          type: YamuxProtocol.typeData,
          flags: 0,
          streamId: streamId,
          length: chunk.length,
          payload: chunk,
        ),
        highPriority: false,
      );
    }
  }

  void _onRemoteData(List<int> data) {
    if (_remoteClosed || _resetFlag || _incomingController.isClosed) {
      return;
    }
    if (data.isNotEmpty) {
      _incomingController.add(data);
      _unackedRecvBytes += data.length;
      if (_unackedRecvBytes >= YamuxProtocol.initialWindowSize ~/ 2) {
        final delta = _unackedRecvBytes;
        _unackedRecvBytes = 0;
        unawaited(
          _session
              ._sendFrame(
                YamuxFrame(
                  type: YamuxProtocol.typeWindowUpdate,
                  flags: 0,
                  streamId: streamId,
                  length: delta,
                ),
                highPriority: true,
              )
              .catchError((Object _) {}),
        );
      }
    }
  }

  void _onWindowUpdate(int delta) {
    _sendWindow += delta;
    _wakeWindowWaiters();
  }

  void _onRemoteFin() {
    if (_remoteClosed) {
      return;
    }
    _remoteClosed = true;
    if (!_incomingController.isClosed) {
      unawaited(_incomingController.close());
    }
    _checkCleanup();
  }

  void _onRemoteRst() {
    _resetFlag = true;
    _writeClosing = true;
    _localClosed = true;
    _remoteClosed = true;
    _wakeWindowWaiters();
    if (!_incomingController.isClosed) {
      unawaited(_incomingController.close());
    }
    _session._removeStream(streamId);
  }

  void _wakeWindowWaiters() {
    while (_windowWaiters.isNotEmpty) {
      final w = _windowWaiters.removeAt(0);
      if (!w.isCompleted) {
        w.complete();
      }
    }
  }

  void _checkCleanup() {
    if (_localClosed && _remoteClosed) {
      _session._removeStream(streamId);
    }
  }
}

/// 纯 Dart Yamux v0 会话管理器（支持客户端与服务端角色，供隧道及互通单测共用）。
///
/// 具备三项稳定性保障（BUG 0184）：
/// 1. 拆分高优控制帧队列（`Ping` / `WindowUpdate` / `FIN` / `RST` / `GoAway`）与普通数据帧队列，
///    确保大流量期间控制帧与保活回包在单帧间隙毫秒级插队发出；
/// 2. 采用双端队列分片读缓冲，将大包跨分片入站解析复杂度控制在严格 `O(N)`；
/// 3. 支持可配置周期保活 Ping（客户端默认 `25s` 间隔 / `45s` 超时），实时上报毫秒级 RTT
///    并在超时或对端断开时回调 [onClosed]。
class YamuxSession {
  /// 基于底层加密字节流与写回调构造 Yamux 会话。
  YamuxSession({
    required this.isClient,
    required Stream<List<int>> incomingBytes,
    required this.sendBytes,
    this.maxStreamWindowSize = YamuxProtocol.maxStreamWindowSize,
    Duration? keepAliveInterval,
    this.keepAliveTimeout = YamuxProtocol.defaultKeepAliveTimeout,
    this.onPingRtt,
    this.onClosed,
    this.onIncomingStream,
  }) : keepAliveInterval =
           keepAliveInterval ??
           (isClient
               ? YamuxProtocol.defaultKeepAliveInterval
               : Duration.zero),
       _nextStreamId = isClient ? 1 : 2 {
    _sub = incomingBytes.listen(
      _onBytes,
      onError: (Object err) => unawaited(close(error: err)),
      onDone: () => unawaited(
        close(error: StateError('Yamux incoming stream closed')),
      ),
    );
    _scheduleKeepAlive();
  }

  /// 是否为客户端角色（客户端分配奇数流 ID `1,3,5...`）。
  final bool isClient;

  /// 单流目标最大接收窗口（默认 8 MiB）。
  final int maxStreamWindowSize;

  /// 周期性保活 Ping 间隔（`Duration.zero` 表示禁用自动周期探测）。
  final Duration keepAliveInterval;

  /// 单次保活 Ping 超时上限。
  final Duration keepAliveTimeout;

  /// 每次 Ping ACK 到达时的实时往返延迟回调（毫秒）。
  final void Function(int rttMs)? onPingRtt;

  /// 会话关闭时的生命周期回调（正常主动关闭时 `error` 为 `null`，异常断链时携带原因）。
  final void Function(Object? error)? onClosed;

  /// 收到对端新建流（SYN）时的可选回调（服务端/双端测试使用）。
  final void Function(YamuxStream stream)? onIncomingStream;

  /// 底层出站加密字节写回调（支持异步背压等待）。
  final FutureOr<void> Function(Uint8List frameBytes) sendBytes;
  late final StreamSubscription<List<int>> _sub;

  final Map<int, YamuxStream> _streams = <int, YamuxStream>{};
  final Map<int, _PendingPing> _pendingPings = <int, _PendingPing>{};
  final _ChunkedByteBuffer _rxBuffer = _ChunkedByteBuffer();
  final Queue<_OutboundFrame> _controlQueue = Queue<_OutboundFrame>();
  final Queue<_OutboundFrame> _dataQueue = Queue<_OutboundFrame>();

  Timer? _keepAliveTimer;
  bool _writePumpActive = false;
  int _nextStreamId;
  int _nextPingId = 1;
  bool _closed = false;
  bool _closedNotified = false;

  /// 当前会话是否已经关闭。
  bool get isClosed => _closed;

  /// 当前活跃逻辑流数量。
  int get activeStreamCount => _streams.length;

  /// 当前待发出站队列积压帧数（供背压与优先级单测观测）。
  int get pendingOutboundCount => _controlQueue.length + _dataQueue.length;

  /// 开启一条新的多路复用逻辑流，并在首帧主动扩容窗口至 [maxStreamWindowSize]。
  YamuxStream openStream() {
    if (_closed) {
      throw StateError('Yamux session is closed');
    }
    final id = _nextStreamId;
    _nextStreamId += 2;
    final stream = YamuxStream._(
      streamId: id,
      session: this,
      initialSendWindow: YamuxProtocol.initialWindowSize,
    );
    _streams[id] = stream;

    final extraWindow = maxStreamWindowSize - YamuxProtocol.initialWindowSize;
    unawaited(
      _sendFrame(
        YamuxFrame(
          type: YamuxProtocol.typeWindowUpdate,
          flags: YamuxProtocol.flagSyn,
          streamId: id,
          length: extraWindow > 0 ? extraWindow : 0,
        ),
        highPriority: true,
      ).catchError((Object _) {}),
    );
    return stream;
  }

  /// 发送高优保活 Ping 并等待对端 ACK 回包，返回本次测得的真实往返 RTT（毫秒）。
  Future<int> ping({Duration? timeout}) async {
    if (_closed) {
      throw StateError('Yamux session is closed');
    }
    final effectiveTimeout = timeout ?? keepAliveTimeout;
    final pingId = _nextPingId;
    _nextPingId = _nextPingId >= 0x7fffffff ? 1 : _nextPingId + 1;

    final pending = _PendingPing(Stopwatch()..start());
    _pendingPings[pingId] = pending;

    try {
      await _sendFrame(
        YamuxFrame(
          type: YamuxProtocol.typePing,
          flags: YamuxProtocol.flagSyn,
          streamId: 0,
          length: pingId,
        ),
        highPriority: true,
      );
    } catch (err) {
      _pendingPings.remove(pingId);
      rethrow;
    }

    return pending.completer.future.timeout(
      effectiveTimeout,
      onTimeout: () {
        _pendingPings.remove(pingId);
        throw TimeoutException('Yamux ping #$pingId timed out');
      },
    );
  }

  /// 关闭整条 Yamux 会话，停止保活定时器、尽力发送 `GoAway` 并清理全部子流与等待队列。
  Future<void> close({Object? error}) async {
    if (_closed) {
      return;
    }
    _closed = true;
    _keepAliveTimer?.cancel();
    _keepAliveTimer = null;

    if (error == null) {
      try {
        await sendBytes(
          const YamuxFrame(
            type: YamuxProtocol.typeGoAway,
            flags: 0,
            streamId: 0,
            length: 0,
          ).encode(),
        );
      } catch (_) {
        // 底层连接可能已断开，忽略 GoAway 发送异常。
      }
    }

    final closeErr = error ?? StateError('Yamux session closed');
    while (_controlQueue.isNotEmpty) {
      final entry = _controlQueue.removeFirst();
      if (!entry.completer.isCompleted) {
        entry.completer.completeError(closeErr);
      }
    }
    while (_dataQueue.isNotEmpty) {
      final entry = _dataQueue.removeFirst();
      if (!entry.completer.isCompleted) {
        entry.completer.completeError(closeErr);
      }
    }

    await _sub.cancel();
    final copy = _streams.values.toList(growable: false);
    for (final s in copy) {
      s._onRemoteRst();
    }
    _streams.clear();
    for (final p in _pendingPings.values) {
      if (!p.completer.isCompleted) {
        p.completer.completeError(closeErr);
      }
    }
    _pendingPings.clear();
    _rxBuffer.clear();

    if (!_closedNotified) {
      _closedNotified = true;
      onClosed?.call(error);
    }
  }

  Future<void> _sendFrame(YamuxFrame frame, {required bool highPriority}) {
    if (_closed) {
      return Future<void>.error(StateError('Yamux session is closed'));
    }
    final entry = _OutboundFrame(frame.encode());
    if (highPriority) {
      _controlQueue.addLast(entry);
    } else {
      _dataQueue.addLast(entry);
    }
    if (!_writePumpActive) {
      _writePumpActive = true;
      unawaited(_pumpOutbound());
    }
    return entry.completer.future;
  }

  Future<void> _pumpOutbound() async {
    try {
      while (!_closed) {
        final _OutboundFrame? next;
        if (_controlQueue.isNotEmpty) {
          next = _controlQueue.removeFirst();
        } else if (_dataQueue.isNotEmpty) {
          next = _dataQueue.removeFirst();
        } else {
          break;
        }
        try {
          await sendBytes(next.packet);
          if (!next.completer.isCompleted) {
            next.completer.complete();
          }
        } catch (err, st) {
          if (!next.completer.isCompleted) {
            next.completer.completeError(err, st);
          }
          unawaited(close(error: err));
          return;
        }
      }
    } finally {
      _writePumpActive = false;
      if (!_closed && (_controlQueue.isNotEmpty || _dataQueue.isNotEmpty)) {
        _writePumpActive = true;
        unawaited(_pumpOutbound());
      }
    }
  }

  void _scheduleKeepAlive() {
    if (_closed || keepAliveInterval <= Duration.zero) {
      return;
    }
    _keepAliveTimer?.cancel();
    _keepAliveTimer = Timer(keepAliveInterval, () {
      if (_closed) {
        return;
      }
      unawaited(_runKeepAlivePing());
    });
  }

  Future<void> _runKeepAlivePing() async {
    try {
      await ping(timeout: keepAliveTimeout);
      _scheduleKeepAlive();
    } catch (err) {
      if (!_closed) {
        await close(error: err);
      }
    }
  }

  void _removeStream(int streamId) {
    _streams.remove(streamId);
  }

  void _onBytes(List<int> chunk) {
    if (_closed || chunk.isEmpty) {
      return;
    }
    _rxBuffer.add(chunk);

    while (!_closed && _rxBuffer.length >= YamuxProtocol.headerSize) {
      final header = _rxBuffer.peekHeader();
      final version = header.getUint8(0);
      if (version != YamuxProtocol.version) {
        unawaited(
          close(error: StateError('Unsupported Yamux version: $version')),
        );
        return;
      }
      final type = header.getUint8(1);
      final flags = header.getUint16(2, Endian.big);
      final streamId = header.getUint32(4, Endian.big);
      final length = header.getUint32(8, Endian.big);

      final payloadLen = type == YamuxProtocol.typeData ? length : 0;
      if (_rxBuffer.length < YamuxProtocol.headerSize + payloadLen) {
        break;
      }

      _rxBuffer.discard(YamuxProtocol.headerSize);
      final payload = payloadLen > 0
          ? _rxBuffer.readBytes(payloadLen)
          : const <int>[];

      _handleFrame(
        YamuxFrame(
          type: type,
          flags: flags,
          streamId: streamId,
          length: length,
          payload: payload,
        ),
      );
    }
  }

  void _handleFrame(YamuxFrame frame) {
    switch (frame.type) {
      case YamuxProtocol.typePing:
        if ((frame.flags & YamuxProtocol.flagSyn) != 0) {
          unawaited(
            _sendFrame(
              YamuxFrame(
                type: YamuxProtocol.typePing,
                flags: YamuxProtocol.flagAck,
                streamId: 0,
                length: frame.length,
              ),
              highPriority: true,
            ).catchError((Object _) {}),
          );
        } else if ((frame.flags & YamuxProtocol.flagAck) != 0) {
          final pending = _pendingPings.remove(frame.length);
          if (pending != null && !pending.completer.isCompleted) {
            pending.stopwatch.stop();
            final rttMs = pending.stopwatch.elapsedMilliseconds;
            pending.completer.complete(rttMs);
            onPingRtt?.call(rttMs);
          }
        }
      case YamuxProtocol.typeGoAway:
        unawaited(
          close(
            error: StateError('Yamux peer sent GoAway (code=${frame.length})'),
          ),
        );
      case YamuxProtocol.typeWindowUpdate:
        final stream = _resolveOrAcceptStream(frame.streamId, frame.flags);
        if (stream == null) {
          return;
        }
        if (frame.length > 0) {
          stream._onWindowUpdate(frame.length);
        }
        if ((frame.flags & YamuxProtocol.flagFin) != 0) {
          stream._onRemoteFin();
        }
        if ((frame.flags & YamuxProtocol.flagRst) != 0) {
          stream._onRemoteRst();
        }
      case YamuxProtocol.typeData:
        final stream = _resolveOrAcceptStream(frame.streamId, frame.flags);
        if (stream == null) {
          return;
        }
        if (frame.payload.isNotEmpty) {
          stream._onRemoteData(frame.payload);
        }
        if ((frame.flags & YamuxProtocol.flagFin) != 0) {
          stream._onRemoteFin();
        }
        if ((frame.flags & YamuxProtocol.flagRst) != 0) {
          stream._onRemoteRst();
        }
    }
  }

  YamuxStream? _resolveOrAcceptStream(int streamId, int flags) {
    final existing = _streams[streamId];
    if (existing != null) {
      return existing;
    }
    if ((flags & YamuxProtocol.flagSyn) != 0) {
      final accepted = YamuxStream._(
        streamId: streamId,
        session: this,
        initialSendWindow: YamuxProtocol.initialWindowSize,
      );
      _streams[streamId] = accepted;
      final extraWindow = maxStreamWindowSize - YamuxProtocol.initialWindowSize;
      unawaited(
        _sendFrame(
          YamuxFrame(
            type: YamuxProtocol.typeWindowUpdate,
            flags: YamuxProtocol.flagAck,
            streamId: streamId,
            length: extraWindow > 0 ? extraWindow : 0,
          ),
          highPriority: true,
        ).catchError((Object _) {}),
      );
      onIncomingStream?.call(accepted);
      return accepted;
    }
    return null;
  }
}

// ============================================================================
// 私有辅助结构：线性双端队列读缓冲、出站排队节点与 Ping 计时器
// ============================================================================

class _OutboundFrame {
  _OutboundFrame(this.packet);

  final Uint8List packet;
  final Completer<void> completer = Completer<void>();
}

class _PendingPing {
  _PendingPing(this.stopwatch);

  final Stopwatch stopwatch;
  final Completer<int> completer = Completer<int>();
}

/// 严格 `O(N)` 复杂度的分片双端队列读缓冲，彻底取代全量 `takeBytes()` 重拷贝（BUG 0184）。
class _ChunkedByteBuffer {
  final Queue<Uint8List> _chunks = Queue<Uint8List>();
  final Uint8List _headerScratch = Uint8List(YamuxProtocol.headerSize);
  int _headOffset = 0;
  int _length = 0;

  int get length => _length;

  void add(List<int> chunk) {
    if (chunk.isEmpty) {
      return;
    }
    final bytes = chunk is Uint8List ? chunk : Uint8List.fromList(chunk);
    _chunks.addLast(bytes);
    _length += bytes.length;
  }

  ByteData peekHeader() {
    assert(_length >= YamuxProtocol.headerSize);
    final head = _chunks.first;
    final headAvail = head.length - _headOffset;
    if (headAvail >= YamuxProtocol.headerSize) {
      return ByteData.sublistView(
        head,
        _headOffset,
        _headOffset + YamuxProtocol.headerSize,
      );
    }
    var copied = 0;
    var chunkIndex = 0;
    for (final chunk in _chunks) {
      final start = chunkIndex == 0 ? _headOffset : 0;
      final avail = chunk.length - start;
      final take = avail < (YamuxProtocol.headerSize - copied)
          ? avail
          : (YamuxProtocol.headerSize - copied);
      _headerScratch.setRange(copied, copied + take, chunk, start);
      copied += take;
      chunkIndex++;
      if (copied == YamuxProtocol.headerSize) {
        break;
      }
    }
    return ByteData.sublistView(_headerScratch);
  }

  void discard(int count) {
    assert(count >= 0 && count <= _length);
    var remaining = count;
    while (remaining > 0) {
      final head = _chunks.first;
      final avail = head.length - _headOffset;
      if (remaining < avail) {
        _headOffset += remaining;
        _length -= remaining;
        return;
      }
      _chunks.removeFirst();
      _headOffset = 0;
      _length -= avail;
      remaining -= avail;
    }
  }

  Uint8List readBytes(int count) {
    assert(count >= 0 && count <= _length);
    if (count == 0) {
      return Uint8List(0);
    }
    final head = _chunks.first;
    final headAvail = head.length - _headOffset;
    if (headAvail >= count) {
      final slice = Uint8List.sublistView(head, _headOffset, _headOffset + count);
      _headOffset += count;
      _length -= count;
      if (_headOffset == head.length) {
        _chunks.removeFirst();
        _headOffset = 0;
      }
      return slice;
    }
    final out = Uint8List(count);
    var written = 0;
    while (written < count) {
      final current = _chunks.first;
      final avail = current.length - _headOffset;
      final need = count - written;
      final take = avail < need ? avail : need;
      out.setRange(written, written + take, current, _headOffset);
      written += take;
      _length -= take;
      if (take == avail) {
        _chunks.removeFirst();
        _headOffset = 0;
      } else {
        _headOffset += take;
      }
    }
    return out;
  }

  void clear() {
    _chunks.clear();
    _headOffset = 0;
    _length = 0;
  }
}
