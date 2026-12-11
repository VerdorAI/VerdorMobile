/// 独立纯 Dart HashiCorp Yamux v0 多路复用编解码器与流控状态机。
///
/// 依据 `design/0018` 与 `spec/0013`：不整包引入重型 `dart_libp2p`，
/// 严格按 HashiCorp Yamux v0 线协议（12 字节大端帧头、8 MiB 接收窗、
/// 客户端奇数流 ID、自动 Ping ACK 与 WindowUpdate 回发）实现与 Go `hashicorp/yamux` 互通。
library;

import 'dart:async';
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

  /// 单帧最大负载分片（64 KiB）。
  static const int maxFramePayload = 64 * 1024;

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
  bool _localClosed = false;
  bool _remoteClosed = false;
  final List<Completer<void>> _windowWaiters = <Completer<void>>[];

  @override
  Stream<List<int>> get incoming => _incomingController.stream;

  /// 当前剩余可发送窗口字节数（用于单测验证流控状态）。
  int get sendWindow => _sendWindow;

  @override
  void add(List<int> data) {
    if (_localClosed || data.isEmpty) {
      return;
    }
    unawaited(writeAsync(data));
  }

  /// 按窗口流控与最大帧分片异步写入数据，窗口耗尽时自动挂起等待对端 `WindowUpdate`。
  Future<void> writeAsync(List<int> data) async {
    var offset = 0;
    while (offset < data.length) {
      if (_localClosed) {
        throw StateError('Yamux stream $streamId already closed');
      }
      while (_sendWindow <= 0 && !_localClosed) {
        final waiter = Completer<void>();
        _windowWaiters.add(waiter);
        await waiter.future;
      }
      if (_localClosed) {
        return;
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
      final chunk = data.sublist(offset, offset + chunkLen);
      offset += chunkLen;
      _session._sendFrame(
        YamuxFrame(
          type: YamuxProtocol.typeData,
          flags: 0,
          streamId: streamId,
          length: chunk.length,
          payload: chunk,
        ),
      );
    }
  }

  @override
  Future<void> close() async {
    if (_localClosed) {
      return;
    }
    _localClosed = true;
    _wakeWindowWaiters();
    _session._sendFrame(
      YamuxFrame(
        type: YamuxProtocol.typeData,
        flags: YamuxProtocol.flagFin,
        streamId: streamId,
        length: 0,
      ),
    );
    _checkCleanup();
  }

  void _onRemoteData(List<int> data) {
    if (_remoteClosed || _incomingController.isClosed) {
      return;
    }
    if (data.isNotEmpty) {
      _incomingController.add(data);
      _unackedRecvBytes += data.length;
      if (_unackedRecvBytes >= YamuxProtocol.initialWindowSize ~/ 2) {
        final delta = _unackedRecvBytes;
        _unackedRecvBytes = 0;
        _session._sendFrame(
          YamuxFrame(
            type: YamuxProtocol.typeWindowUpdate,
            flags: 0,
            streamId: streamId,
            length: delta,
          ),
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
class YamuxSession {
  /// 基于底层加密字节流与写回调构造 Yamux 会话。
  YamuxSession({
    required this.isClient,
    required Stream<List<int>> incomingBytes,
    required this._sendBytes,
    this.maxStreamWindowSize = YamuxProtocol.maxStreamWindowSize,
    this.onIncomingStream,
  }) : _nextStreamId = isClient ? 1 : 2 {
    _sub = incomingBytes.listen(
      _onBytes,
      onError: (_) => unawaited(close()),
      onDone: () => unawaited(close()),
    );
  }

  /// 是否为客户端角色（客户端分配奇数流 ID `1,3,5...`）。
  final bool isClient;

  /// 单流目标最大接收窗口（默认 8 MiB）。
  final int maxStreamWindowSize;

  /// 收到对端新建流（SYN）时的可选回调（服务端/双端测试使用）。
  final void Function(YamuxStream stream)? onIncomingStream;

  final void Function(Uint8List frameBytes) _sendBytes;
  late final StreamSubscription<List<int>> _sub;

  final Map<int, YamuxStream> _streams = <int, YamuxStream>{};
  final Map<int, Completer<void>> _pendingPings = <int, Completer<void>>{};
  final BytesBuilder _rxBuffer = BytesBuilder(copy: false);

  int _nextStreamId;
  int _nextPingId = 1;
  bool _closed = false;

  /// 当前活跃逻辑流数量。
  int get activeStreamCount => _streams.length;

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
    _sendFrame(
      YamuxFrame(
        type: YamuxProtocol.typeWindowUpdate,
        flags: YamuxProtocol.flagSyn,
        streamId: id,
        length: extraWindow > 0 ? extraWindow : 0,
      ),
    );
    return stream;
  }

  /// 发送保活 Ping 并等待对端 ACK 回包。
  Future<void> ping({Duration timeout = const Duration(seconds: 5)}) async {
    if (_closed) {
      throw StateError('Yamux session is closed');
    }
    final pingId = _nextPingId++;
    final completer = Completer<void>();
    _pendingPings[pingId] = completer;
    _sendFrame(
      YamuxFrame(
        type: YamuxProtocol.typePing,
        flags: YamuxProtocol.flagSyn,
        streamId: 0,
        length: pingId,
      ),
    );
    await completer.future.timeout(
      timeout,
      onTimeout: () {
        _pendingPings.remove(pingId);
        throw TimeoutException('Yamux ping timed out');
      },
    );
  }

  /// 关闭整条 Yamux 会话，发送 GoAway 并清理全部子流。
  Future<void> close() async {
    if (_closed) {
      return;
    }
    _closed = true;
    try {
      _sendFrame(
        const YamuxFrame(
          type: YamuxProtocol.typeGoAway,
          flags: 0,
          streamId: 0,
          length: 0,
        ),
      );
    } catch (_) {
      // 底层连接可能已断开，忽略发送异常。
    }
    await _sub.cancel();
    final copy = _streams.values.toList(growable: false);
    for (final s in copy) {
      s._onRemoteRst();
    }
    _streams.clear();
    for (final p in _pendingPings.values) {
      if (!p.isCompleted) {
        p.completeError(StateError('Yamux session closed'));
      }
    }
    _pendingPings.clear();
  }

  void _sendFrame(YamuxFrame frame) {
    _sendBytes(frame.encode());
  }

  void _removeStream(int streamId) {
    _streams.remove(streamId);
  }

  void _onBytes(List<int> chunk) {
    if (_closed || chunk.isEmpty) {
      return;
    }
    _rxBuffer.add(chunk);
    var data = _rxBuffer.takeBytes();
    var offset = 0;

    while (data.length - offset >= YamuxProtocol.headerSize) {
      final header = ByteData.sublistView(
        data,
        offset,
        offset + YamuxProtocol.headerSize,
      );
      final version = header.getUint8(0);
      if (version != YamuxProtocol.version) {
        unawaited(close());
        return;
      }
      final type = header.getUint8(1);
      final flags = header.getUint16(2, Endian.big);
      final streamId = header.getUint32(4, Endian.big);
      final length = header.getUint32(8, Endian.big);

      final payloadLen = type == YamuxProtocol.typeData ? length : 0;
      if (data.length - offset < YamuxProtocol.headerSize + payloadLen) {
        break;
      }

      final payloadStart = offset + YamuxProtocol.headerSize;
      final payload = payloadLen > 0
          ? Uint8List.sublistView(data, payloadStart, payloadStart + payloadLen)
          : const <int>[];
      offset = payloadStart + payloadLen;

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

    if (offset < data.length) {
      _rxBuffer.add(Uint8List.sublistView(data, offset));
    }
  }

  void _handleFrame(YamuxFrame frame) {
    switch (frame.type) {
      case YamuxProtocol.typePing:
        if ((frame.flags & YamuxProtocol.flagSyn) != 0) {
          _sendFrame(
            YamuxFrame(
              type: YamuxProtocol.typePing,
              flags: YamuxProtocol.flagAck,
              streamId: 0,
              length: frame.length,
            ),
          );
        } else if ((frame.flags & YamuxProtocol.flagAck) != 0) {
          final waiter = _pendingPings.remove(frame.length);
          if (waiter != null && !waiter.isCompleted) {
            waiter.complete();
          }
        }
      case YamuxProtocol.typeGoAway:
        unawaited(close());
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
      _sendFrame(
        YamuxFrame(
          type: YamuxProtocol.typeWindowUpdate,
          flags: YamuxProtocol.flagAck,
          streamId: streamId,
          length: extraWindow > 0 ? extraWindow : 0,
        ),
      );
      onIncomingStream?.call(accepted);
      return accepted;
    }
    return null;
  }
}
