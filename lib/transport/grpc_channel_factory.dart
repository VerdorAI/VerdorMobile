/// 统一 gRPC 通道工厂与 `TunnelTransport` → `package:http2` / `package:grpc` 适配器。
///
/// 依据 `design/0001`、`design/0018` 与 `BUG 0184`：
/// - 通过 `ClientTransportConnectorChannel` 统一收口直连 TLS 与零知识 E2EE 隧道，
///   确保上层 `verdor.core.v1` 生成 Stub 零协议分叉；
/// - [TunnelClientTransportConnector] 严禁使用 `asBroadcastStream()`（保留单订阅流原生
///   背压且杜绝首包竞态丢失），每次 `connect()` 绑定独立的双向生命周期 [done] 信号；
/// - 隧道通道关闭 `package:grpc` 默认 5 分钟 `idleTimeout`，避免移动端空闲期误杀活跃流。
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

  Completer<void> _activeDoneCompleter = Completer<void>();

  @override
  Future<ClientTransportConnection> connect() async {
    final stream = await tunnel.openStream();
    final sink = _TunnelByteStreamSink(stream);
    final connDone = Completer<void>();
    _activeDoneCompleter = connDone;

    void markDone() {
      if (!connDone.isCompleted) {
        connDone.complete();
      }
    }

    // 保留单订阅流原生背压（禁 asBroadcastStream），同时双向监听入站终止与本地写端关闭。
    final incoming = stream.incoming.transform(
      StreamTransformer<List<int>, List<int>>.fromHandlers(
        handleData: (List<int> data, EventSink<List<int>> out) {
          out.add(data);
        },
        handleError: (Object error, StackTrace st, EventSink<List<int>> out) {
          markDone();
          out.addError(error, st);
        },
        handleDone: (EventSink<List<int>> out) {
          markDone();
          out.close();
        },
      ),
    );

    unawaited(sink.done.whenComplete(markDone));
    return ClientTransportConnection.viaStreams(incoming, sink);
  }

  @override
  Future<void> get done => _activeDoneCompleter.future;

  @override
  void shutdown() {
    if (!_activeDoneCompleter.isCompleted) {
      _activeDoneCompleter.complete();
    }
    unawaited(tunnel.close());
  }
}

/// 为直连 TLS 模式下的全部一元与流式 gRPC 调用自动注入 `authorization: Bearer <token>` 的拦截器。
class DirectBearerAuthInterceptor extends ClientInterceptor {
  /// 构造直连 Bearer 鉴权拦截器，[tokenProvider] 实时读取当前有效令牌（支持 `vpair_ -> vdir_` 原地轮换）。
  DirectBearerAuthInterceptor(this._tokenProvider);

  final String? Function() _tokenProvider;

  CallOptions _injectBearer(CallOptions options) {
    final token = _tokenProvider()?.trim() ?? '';
    if (token.isEmpty) {
      return options;
    }
    return options.mergedWith(
      CallOptions(
        metadata: <String, String>{'authorization': 'Bearer $token'},
      ),
    );
  }

  @override
  ResponseFuture<R> interceptUnary<Q, R>(
    ClientMethod<Q, R> method,
    Q request,
    CallOptions options,
    ClientUnaryInvoker<Q, R> invoker,
  ) {
    return invoker(method, request, _injectBearer(options));
  }

  @override
  ResponseStream<R> interceptStreaming<Q, R>(
    ClientMethod<Q, R> method,
    Stream<Q> requests,
    CallOptions options,
    ClientStreamingInvoker<Q, R> invoker,
  ) {
    return invoker(method, requests, _injectBearer(options));
  }
}

/// 统一构建直连 TLS、Hub 零知识隧道或本地明文测试通道的工厂。
class GrpcChannelFactory {
  /// 创建直连 TLS（强制 `cert_sha256` 钉扎，可选自动注入 Bearer 鉴权元数据）的 gRPC 通道。
  static ClientTransportConnectorChannel createDirectTlsChannel({
    required String host,
    required int port,
    required String expectedCertSha256,
    String? Function()? bearerTokenProvider,
  }) {
    final connector = DirectTlsConnector(
      host: host,
      port: port,
      expectedCertSha256: expectedCertSha256,
    );
    return _AuthenticatedConnectorChannel(
      connector,
      bearerTokenProvider: bearerTokenProvider,
      options: const ChannelOptions(
        credentials: ChannelCredentials.insecure(),
        idleTimeout: null,
      ),
    );
  }

  /// 创建经 [TunnelTransport] 零知识隧道承载的 gRPC 通道。
  ///
  /// 禁用 `package:grpc` 默认 5 分钟 `idleTimeout` 与最内层激进 HTTP/2 Keepalive，
  /// 连接保活统一交由底层 Yamux（`25s / 45s`）与重连监督器承担（BUG 0184）。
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
      options: const ChannelOptions(
        credentials: ChannelCredentials.insecure(),
        idleTimeout: null,
      ),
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
        connectTimeout: const Duration(seconds: 3),
        backoffStrategy: (_) => const Duration(milliseconds: 200),
      ),
    );
  }
}

// ============================================================================
// 私有适配器：鉴权元数据注入通道与 TunnelByteStream Sink
// ============================================================================

class _AuthenticatedConnectorChannel extends ClientTransportConnectorChannel {
  _AuthenticatedConnectorChannel(
    super.connector, {
    required super.options,
    this.bearerTokenProvider,
  });

  final String? Function()? bearerTokenProvider;

  @override
  ClientCall<Q, R> createCall<Q, R>(
    ClientMethod<Q, R> method,
    Stream<Q> requests,
    CallOptions options,
  ) {
    final token = bearerTokenProvider?.call()?.trim() ?? '';
    final effectiveOptions = token.isEmpty
        ? options
        : options.mergedWith(
            CallOptions(
              metadata: <String, String>{'authorization': 'Bearer $token'},
            ),
          );
    return super.createCall(method, requests, effectiveOptions);
  }
}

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
