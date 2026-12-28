/// 直连 TLS（局域网 / Tailscale / `frp_tcp`）安全连接器与 `cert_sha256` 指纹钉扎。
///
/// 依据 `design/0001` 与 `design/0018`：通过 `dart:io` [SecureSocket] 实现三端一致的
/// 自签 ECC 证书指纹强钉扎，证书摘要不匹配时立即阻断并抛出 [VerdorError]。
library;

import 'dart:async';
import 'dart:io';

import 'package:crypto/crypto.dart';
import 'package:grpc/grpc.dart';
import 'package:http2/transport.dart';
import 'package:verdor_mobile/core/errors/verdor_error.dart';
import 'package:verdor_mobile/core/utils/fingerprint_format.dart';

/// 基于 `cert_sha256` 指纹钉扎的直连 TLS gRPC 传输连接器。
class DirectTlsConnector extends ClientTransportConnector {
  /// 构造直连 TLS 连接器。
  ///
  /// [expectedCertSha256] 支持带 `-` / `:` 分隔符或纯 64 位十六进制串（大小写不敏感）。
  DirectTlsConnector({
    required this.host,
    required this.port,
    required String expectedCertSha256,
    this.connectTimeout = const Duration(seconds: 10),
  }) : expectedFingerprintNormalized = normalizeHexFingerprint(
         expectedCertSha256,
       );

  /// 目标主机地址（IP 或域名）。
  final String host;

  /// 目标 TLS 端口。
  final int port;

  /// 归一化后的 64 位小写 SHA-256 指纹串。
  final String expectedFingerprintNormalized;

  /// TLS 建连超时时间。
  final Duration connectTimeout;

  @override
  String get authority => '$host:$port';

  /// 计算 [X509Certificate] DER 字节的 SHA-256 十六进制指纹并与预期值比对。
  bool verifyCertificate(X509Certificate cert) {
    final digest = sha256.convert(cert.der).toString().toLowerCase();
    return digest == expectedFingerprintNormalized;
  }

  /// 将任意格式指纹字符串规范化为小写无分隔符十六进制串。
  static String normalizeHexFingerprint(String raw) {
    return raw.replaceAll(RegExp(r'[^0-9a-fA-F]'), '').toLowerCase();
  }

  /// 计算证书 DER 的分组展示指纹（`xxxx-xxxx-...`）。
  static String formatCertDisplayFingerprint(X509Certificate cert) {
    final digest = sha256.convert(cert.der).bytes;
    return formatFingerprint(digest);
  }

  // ==============================
  // 私有连接句柄与 HTTP/2 传输生命周期实现
  // ==============================

  final Completer<void> _doneCompleter = Completer<void>();
  SecureSocket? _activeSocket;

  @override
  Future<ClientTransportConnection> connect() async {
    var pinMatched = false;
    String? observedDisplay;

    try {
      final socket = await SecureSocket.connect(
        host,
        port,
        supportedProtocols: const <String>['h2'],
        timeout: connectTimeout,
        onBadCertificate: (X509Certificate cert) {
          observedDisplay = formatCertDisplayFingerprint(cert);
          pinMatched = verifyCertificate(cert);
          return pinMatched;
        },
      );

      final peerCert = socket.peerCertificate;
      if (peerCert != null && !verifyCertificate(peerCert)) {
        observedDisplay = formatCertDisplayFingerprint(peerCert);
        socket.destroy();
        throw VerdorError(
          kind: VerdorErrorKind.trustPinMismatch,
          userMessage: '直连设备的安全证书指纹不匹配，已拦截此次连接。',
          detail:
              'expected=$expectedFingerprintNormalized observed=$observedDisplay',
          daemonId: '$host:$port',
          expectedFingerprint: expectedFingerprintNormalized,
          observedFingerprint: observedDisplay,
        );
      }
      _activeSocket = socket;
      unawaited(
        socket.done.whenComplete(() {
          if (!_doneCompleter.isCompleted) {
            _doneCompleter.complete();
          }
        }),
      );
      return ClientTransportConnection.viaStreams(socket, socket);
    } on VerdorError {
      rethrow;
    } on HandshakeException catch (e) {
      if (!pinMatched && observedDisplay != null) {
        throw VerdorError(
          kind: VerdorErrorKind.trustPinMismatch,
          userMessage: '直连设备的安全证书指纹不匹配，已拦截此次连接。',
          detail:
              'expected=$expectedFingerprintNormalized observed=$observedDisplay cause=$e',
          daemonId: '$host:$port',
          expectedFingerprint: expectedFingerprintNormalized,
          observedFingerprint: observedDisplay,
        );
      }
      throw VerdorError(
        kind: VerdorErrorKind.network,
        userMessage: '无法与目标设备完成加密握手，请确认设备在线。',
        detail: '$e',
      );
    } on SocketException catch (e) {
      throw VerdorError(
        kind: VerdorErrorKind.network,
        userMessage: '无法连接到目标设备，请检查网络与地址。',
        detail: '$e',
      );
    }
  }

  @override
  Future<void> get done => _doneCompleter.future;

  @override
  void shutdown() {
    _activeSocket?.destroy();
    _activeSocket = null;
    if (!_doneCompleter.isCompleted) {
      _doneCompleter.complete();
    }
  }
}
