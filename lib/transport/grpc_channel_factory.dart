/// 统一 gRPC 通道工厂与 `TunnelTransport` → `package:http2` / `package:grpc` 适配器。
///
/// 依据 `design/0001` 与 `design/0018`：通过 `ClientTransportConnectorChannel`
/// 统一收口直连 TLS 与零知识 E2EE 隧道，确保上层 `verdor.core.v1` 生成 Stub 零协议分叉。
library;

import 'dart:async';

import 'package:grpc/grpc.dart';
import 'package:http2/transport.dart';
import 'package:verdor_mobile/transport/direct_tls_connector.dart';
import 'package:verdor_mobile/transport/transport_contracts.dart';

/// 将 [TunnelTransport] 开启的逻辑加密字节流适配为 HTTP/2 [ClientTransportConnection]。
class TunnelClientTransportConnector extends ClientTransportConnector {
  /// 构造隧道 gRPC 连接器。
  TunnelClientTransportConnector({
    required this.tunnel,
    required this.authority,
  });

  /// 已完成 Noise NK 握手的多路复用隧道。
  final TunnelTransport tunnel;

  @override
  final String authority;

  final Completer<void> _doneCompleter = Completer<void>();

  @override
  Future<ClientTransportConnection> connect() async {
    final stream = await tunnel.openStream();
    final sink = _TunnelByteStreamSink(stream);
    final incoming = stream.incoming.asBroadcastStream();
    unawaited(
      sink.done.whenComplete(() {
        if (!_doneCompleter.isCompleted) {
          _doneCompleter.complete();
        }
      }),
    );
    return ClientTransportConnection.viaStreams(incoming, sink);
  }

  @override
  Future<void> get done => _doneCompleter.future;

  @override
  void shutdown() {
    if (!_doneCompleter.isCompleted) {
      _doneCompleter.complete();
    }
    unawaited(tunnel.close());
  }
}

/// 统一构建直连 TLS、Hub 零知识隧道或本地明文测试通道的工厂。
class GrpcChannelFactory {
  /// 创建直连 TLS（强制 `cert_sha256` 钉扎）的 gRPC 通道。
  static ClientTransportConnectorChannel createDirectTlsChannel({
    required String host,
    required int port,
    required String expectedCertSha256,
  }) {
    final connector = DirectTlsConnector(
      host: host,
      port: port,
      expectedCertSha256: expectedCertSha256,
    );
    return ClientTransportConnectorChannel(
      connector,
      options: const ChannelOptions(credentials: ChannelCredentials.insecure()),
    );
  }

  /// 创建经 [TunnelTransport] 零知识隧道承载的 gRPC 通道。
  static ClientTransportConnectorChannel createTunnelChannel({
    required TunnelTransport tunnel,
    String authority = 'verdor-daemon.tunnel',
  }) {
    final connector = TunnelClientTransportConnector(
      tunnel: tunnel,
      authority: authority,
    );
    return ClientTransportConnectorChannel(
      connector,
      options: const ChannelOptions(credentials: ChannelCredentials.insecure()),
    );
  }

  /// 创建仅供本地 loopback 集成测试夹具使用的明文 gRPC 通道。
  static ClientChannel createInsecureLoopbackChannel({
    required int port,
    String host = '127.0.0.1',
  }) {
    return ClientChannel(
      host,
      port: port,
      options: const ChannelOptions(credentials: ChannelCredentials.insecure()),
    );
  }

  /// 根据 `VerdorHub` 地址自动创建 HTTPS TLS 或明文 h2c gRPC 控制面通道。
  static ClientChannel createHubChannel(Uri hubUri) {
    final isSecure = hubUri.scheme.toLowerCase() == 'https';
    final port = hubUri.hasPort ? hubUri.port : (isSecure ? 443 : 80);
    return ClientChannel(
      hubUri.host,
      port: port,
      options: ChannelOptions(
        credentials: isSecure
            ? const ChannelCredentials.secure()
            : const ChannelCredentials.insecure(),
        connectionTimeout: const Duration(seconds: 3),
        backoffStrategy: (_) => const Duration(milliseconds: 200),
      ),
    );
  }
}

// ============================================================================
// 私有适配器：将 TunnelByteStream 适配为 http2 所需的 StreamSink<List<int>>
// ============================================================================

class _TunnelByteStreamSink implements StreamSink<List<int>> {
  _TunnelByteStreamSink(this._stream);

  final TunnelByteStream _stream;
  final Completer<void> _doneCompleter = Completer<void>();

  @override
  void add(List<int> event) => _stream.add(event);

  @override
  void addError(Object error, [StackTrace? stackTrace]) {}

  @override
  Future<void> addStream(Stream<List<int>> stream) async {
    await for (final chunk in stream) {
      _stream.add(chunk);
    }
  }

  @override
  Future<void> close() async {
    await _stream.close();
    if (!_doneCompleter.isCompleted) {
      _doneCompleter.complete();
    }
  }

  @override
  Future<void> get done => _doneCompleter.future;
}
