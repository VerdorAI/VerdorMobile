/// 预留的 Rust `dart:ffi` E2EE 隧道退出槽位（默认未启用）。
///
/// 依据 `design/0018`：一期采用纯 Dart [PureDartE2eeTunnel] 保持零原生构建负担；
/// 仅当压测证实纯 Dart Isolate 吞吐成为瓶颈时，由此槽位无痛替换底层实现，
/// 上层 `data/` 与 `features/` 零改动。
library;

import 'package:verdor_mobile/transport/transport_contracts.dart';

/// 预留 Rust FFI 隧道占位实现。
class FfiE2eeTunnelStub implements TunnelTransport {
  /// 构造占位实例。
  const FfiE2eeTunnelStub();

  @override
  bool get isConnected => false;

  @override
  Future<void> connect({
    required Uri relayWssUri,
    required List<int> daemonStaticPubkey,
    required List<int> expectedPinSha256,
  }) {
    throw UnsupportedError(
      'FfiE2eeTunnelStub 尚未启用：一期请使用 PureDartE2eeTunnel。',
    );
  }

  @override
  Future<TunnelByteStream> openStream() {
    throw UnsupportedError('FfiE2eeTunnelStub 尚未启用。');
  }

  @override
  Future<int> measureRtt({Duration timeout = const Duration(seconds: 10)}) {
    throw UnsupportedError('FfiE2eeTunnelStub 尚未启用。');
  }

  @override
  Future<void> close() async {}
}
