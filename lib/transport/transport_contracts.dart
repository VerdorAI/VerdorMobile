/// 移动端网络选路、零知识隧道抽象与 TOFU 公钥钉扎契约。
///
/// 依据 `design/0001`、`design/0004` 与 `design/0018`：
/// 上层 `data/` 与 `features/` 只认单一 gRPC 通道，底层由 [TunnelTransport]
/// 屏蔽纯 Dart 实现与未来 Rust `dart:ffi` 实现的差异。
library;

import 'dart:async';

import 'package:verdor_mobile/core/errors/verdor_error.dart';
import 'package:verdor_mobile/core/utils/fingerprint_format.dart';
import 'package:verdor_mobile/platform/platform_ports.dart';

/// 移动端支持的远端设备接入路线。
enum ConnectionRouteMode {
  /// 局域网 / Tailscale / `frp_tcp` 直连 TLS（`cert_sha256` 钉扎）。
  directTls,

  /// 经 `VerdorHub` 零知识中继（WSS + Noise `NK` + `yamux`）。
  hubZkRelay,
}

/// 已配对电脑设备的连接档案。
class EndpointProfile {
  /// 构造设备连接档案。
  const EndpointProfile({
    required this.daemonId,
    required this.displayName,
    required this.routeMode,
    required this.endpoint,
    required this.pinnedFingerprintHex,
    this.latencyMs,
    this.projectCount = 0,
    this.online = true,
    this.osArch = '',
  });

  /// 远端设备唯一标识。
  final String daemonId;

  /// 面向用户的设备展示名（如「MacBook Pro」）。
  final String displayName;

  /// 当前选用的安全接入路线。
  final ConnectionRouteMode routeMode;

  /// 目标地址（直连 `host:port` 或 Hub 中继入口）。
  final String endpoint;

  /// 本地钉扎的 SHA-256 指纹十六进制串。
  final String pinnedFingerprintHex;

  /// 最近一次探测往返时延（毫秒）。
  final int? latencyMs;

  /// 该设备上可见的项目数量。
  final int projectCount;

  /// 设备当前是否在线（中继节点由 Hub 实时下发）。
  final bool online;

  /// 宿主机系统与架构（如 `darwin/arm64`）。
  final String osArch;

  /// 生成局部更新后的新设备档案快照。
  EndpointProfile copyWith({
    String? displayName,
    ConnectionRouteMode? routeMode,
    String? endpoint,
    String? pinnedFingerprintHex,
    int? latencyMs,
    bool clearLatencyMs = false,
    int? projectCount,
    bool? online,
    String? osArch,
  }) {
    return EndpointProfile(
      daemonId: daemonId,
      displayName: displayName ?? this.displayName,
      routeMode: routeMode ?? this.routeMode,
      endpoint: endpoint ?? this.endpoint,
      pinnedFingerprintHex: pinnedFingerprintHex ?? this.pinnedFingerprintHex,
      latencyMs: clearLatencyMs ? null : (latencyMs ?? this.latencyMs),
      projectCount: projectCount ?? this.projectCount,
      online: online ?? this.online,
      osArch: osArch ?? this.osArch,
    );
  }

  /// 根据直连地址 `host:port` 生成稳定规范的本地设备标识。
  static String directDaemonIdForEndpoint(String endpoint) {
    final normalized = endpoint.trim().replaceAll(
      RegExp(r'[^a-zA-Z0-9._-]'),
      '_',
    );
    return 'direct-$normalized';
  }

  /// 序列化为 JSON（仅用于持久化直连设备非敏感档案，严禁落盘明文访问令牌）。
  Map<String, dynamic> toJson() => <String, dynamic>{
    'daemonId': daemonId,
    'displayName': displayName,
    'routeMode': routeMode.name,
    'endpoint': endpoint,
    'pinnedFingerprintHex': pinnedFingerprintHex,
    'projectCount': projectCount,
    'osArch': osArch,
  };

  /// 从 JSON 还原设备档案。
  factory EndpointProfile.fromJson(Map<String, dynamic> json) {
    final modeName = json['routeMode'] as String?;
    return EndpointProfile(
      daemonId: (json['daemonId'] as String? ?? '').trim(),
      displayName: (json['displayName'] as String? ?? '我的电脑').trim(),
      routeMode: modeName == ConnectionRouteMode.hubZkRelay.name
          ? ConnectionRouteMode.hubZkRelay
          : ConnectionRouteMode.directTls,
      endpoint: (json['endpoint'] as String? ?? '').trim(),
      pinnedFingerprintHex: (json['pinnedFingerprintHex'] as String? ?? '')
          .trim(),
      projectCount: (json['projectCount'] as num?)?.toInt() ?? 0,
      osArch: (json['osArch'] as String? ?? '').trim(),
    );
  }
}

/// 端到端加密隧道单条逻辑双向字节流抽象。
abstract interface class TunnelByteStream {
  /// 入站解密字节流。
  Stream<List<int>> get incoming;

  /// 写入待加密发送字节。
  void add(List<int> data);

  /// 关闭当前逻辑流。
  Future<void> close();
}

/// 端到端加密多路复用隧道抽象（屏蔽纯 Dart 一期主力与 Rust FFI 预留槽位）。
abstract interface class TunnelTransport {
  /// 当前底层加密隧道是否仍处于已连接存活状态。
  bool get isConnected;

  /// 经中继票据拨通加密隧道并完成 TOFU 公钥校验。
  Future<void> connect({
    required Uri relayWssUri,
    required List<int> daemonStaticPubkey,
    required List<int> expectedPinSha256,
  });

  /// 在已建立的加密多路复用会话中开启一条逻辑双向流。
  Future<TunnelByteStream> openStream();

  /// 发送一次纯净的会话级保活探测（Yamux Ping），返回真实往返延迟（毫秒）。
  Future<int> measureRtt({Duration timeout = const Duration(seconds: 10)});

  /// 关闭整条隧道并释放底层资源。
  Future<void> close();
}

// ==============================
// 信任库与直连硬件安全凭据存储
// ==============================

/// TOFU（首次使用信任）设备公钥指纹存储与篡改阻断校验器。
///
/// 一旦远端返回的公钥指纹与本地已钉扎值不一致，必须抛出
/// [VerdorErrorKind.trustPinMismatch] 高危异常并立即中止握手，严禁静默放行。
class TofuTrustStore {
  /// 使用 [SecureStoragePort] 构造信任库。
  const TofuTrustStore(this._storage);

  static const String _keyPrefix = 'known_daemon_pin:';
  final SecureStoragePort _storage;

  /// 暴露底层安全存储端口供同层直连凭据库共享。
  SecureStoragePort get storage => _storage;

  /// 校验指定 [daemonId] 的远端公钥摘要 [observedSha256]。
  ///
  /// 首次连接自动钉扎并返回 `true`；已钉扎且一致返回 `false`；
  /// 指纹不一致时立即抛出高危阻断异常。
  Future<bool> verifyOrPin({
    required String daemonId,
    required List<int> observedSha256,
  }) async {
    final observed = formatFingerprint(observedSha256);
    final storageKey = '$_keyPrefix$daemonId';
    final existing = await _storage.read(storageKey);
    if (existing == null) {
      await _storage.write(storageKey, observed);
      return true;
    }
    if (existing != observed) {
      throw VerdorError(
        kind: VerdorErrorKind.trustPinMismatch,
        userMessage: '该设备的安全指纹与之前记录不一致，已自动拦截连接。请核对设备指纹后重新信任。',
        detail: 'daemon=$daemonId expected=$existing observed=$observed',
        daemonId: daemonId,
        expectedFingerprint: existing,
        observedFingerprint: observed,
      );
    }
    return false;
  }

  /// 人工确认后覆盖更新设备信任指纹。
  Future<void> rePinAfterUserConfirm({
    required String daemonId,
    required List<int> confirmedSha256,
  }) async {
    await _storage.write(
      '$_keyPrefix$daemonId',
      formatFingerprint(confirmedSha256),
    );
  }
}

/// 直连 TLS（`DirectTls`）访问令牌与一次性配对码的硬件安全存储库。
///
/// 严格将敏感 Bearer 凭据（静态令牌、持久 `vdir_*` 或待换票一次性 `vpair_*`）
/// 保存在 [SecureStoragePort] 中，按 `daemonId` 与归一化 `endpoint` 双键索引，
/// 杜绝明文凭据混入普通设备列表或偏好 JSON。
class DirectCredentialStore {
  /// 使用 [SecureStoragePort] 构造直连凭据库。
  const DirectCredentialStore(this._storage);

  // ==============================
  // 私有键前缀与端点归一化辅助
  // ==============================

  static const String _deviceKeyPrefix = 'direct_bearer_token:';
  static const String _endpointKeyPrefix = 'direct_bearer_ep:';
  static const String _credentialIdPrefix = 'direct_credential_id:';

  final SecureStoragePort _storage;

  static String _normalizeEndpoint(String endpoint) =>
      endpoint.trim().toLowerCase();

  // ==============================
  // 公开凭据读写与清理接口
  // ==============================

  /// 读取目标 [daemonId]（或回退匹配 [endpoint]）已保存的直连 Bearer 凭据。
  Future<String?> readToken({
    required String daemonId,
    String endpoint = '',
  }) async {
    final cleanId = daemonId.trim();
    if (cleanId.isNotEmpty) {
      final byId = (await _storage.read('$_deviceKeyPrefix$cleanId'))?.trim();
      if (byId != null && byId.isNotEmpty) {
        return byId;
      }
    }
    final cleanEp = _normalizeEndpoint(endpoint);
    if (cleanEp.isNotEmpty) {
      final byEp = (await _storage.read('$_endpointKeyPrefix$cleanEp'))?.trim();
      if (byEp != null && byEp.isNotEmpty) {
        return byEp;
      }
    }
    return null;
  }

  /// 读取已换票持久化的服务端凭据 ID（供后续续期或吊销核对）。
  Future<String?> readCredentialId(String daemonId) async {
    final cleanId = daemonId.trim();
    if (cleanId.isEmpty) {
      return null;
    }
    return (await _storage.read('$_credentialIdPrefix$cleanId'))?.trim();
  }

  /// 将直连 Bearer 凭据安全写入指定设备与端点。
  Future<void> writeToken({
    required String daemonId,
    required String token,
    String endpoint = '',
    String? credentialId,
  }) async {
    final cleanToken = token.trim();
    if (cleanToken.isEmpty) {
      return;
    }
    final cleanId = daemonId.trim();
    if (cleanId.isNotEmpty) {
      await _storage.write('$_deviceKeyPrefix$cleanId', cleanToken);
      if (credentialId != null && credentialId.trim().isNotEmpty) {
        await _storage.write(
          '$_credentialIdPrefix$cleanId',
          credentialId.trim(),
        );
      }
    }
    final cleanEp = _normalizeEndpoint(endpoint);
    if (cleanEp.isNotEmpty) {
      await _storage.write('$_endpointKeyPrefix$cleanEp', cleanToken);
    }
  }

  /// 删除指定设备及关联端点的直连凭据。
  Future<void> deleteToken({
    required String daemonId,
    String endpoint = '',
  }) async {
    final cleanId = daemonId.trim();
    if (cleanId.isNotEmpty) {
      await _storage.delete('$_deviceKeyPrefix$cleanId');
      await _storage.delete('$_credentialIdPrefix$cleanId');
    }
    final cleanEp = _normalizeEndpoint(endpoint);
    if (cleanEp.isNotEmpty) {
      await _storage.delete('$_endpointKeyPrefix$cleanEp');
    }
  }
}
