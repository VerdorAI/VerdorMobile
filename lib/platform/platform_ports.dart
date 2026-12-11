/// 移动三端极简原生「三件套」抽象端口。
///
/// 依据 `design/0018` 与 `spec/0013`，iOS（Swift）、Android（Kotlin）与
/// HarmonyOS NEXT（ArkTS）原生桥接严格收敛为以下三项端口：
/// 1. [SecureStoragePort]（Keychain / Keystore / HUKS·Asset Store）；
/// 2. [BiometricPort]（Face ID·Touch ID / BiometricPrompt / UserAuth Kit）；
/// 3. [PushPort]（APNs / FCM·厂商通道 / Push Kit）。
library;

/// 当前运行设备可用的原生宿主能力快照。
class MobileCapabilities {
  /// 构造设备能力快照。
  const MobileCapabilities({
    required this.supportsBiometrics,
    required this.supportsHardwareKeystore,
    required this.supportsPush,
  });

  /// 是否支持系统生物识别认证。
  final bool supportsBiometrics;

  /// 是否具备硬件级安全存储能力。
  final bool supportsHardwareKeystore;

  /// 是否已具备离线推送唤醒通道。
  final bool supportsPush;
}

/// 硬件级安全键值存储端口。
///
/// 唯一允许存放 Hub 登录票据、中继令牌与 `known_daemons` 公钥指纹的持久化边界。
abstract interface class SecureStoragePort {
  /// 按 [key] 读取加密存储值；不存在时返回 `null`。
  Future<String?> read(String key);

  /// 将 [value] 写入受系统安全存储保护的 [key]。
  Future<void> write(String key, String value);

  /// 删除指定 [key] 对应的安全条目。
  Future<void> delete(String key);
}

/// 系统生物识别认证端口。
abstract interface class BiometricPort {
  /// 检测当前设备是否已完成生物识别录入且可用。
  Future<bool> canAuthenticate();

  /// 唤起系统认证弹窗，[reason] 须使用清晰自然的简体中文说明操作目的。
  Future<bool> authenticate({required String reason});
}

/// 三段解耦离线推送端口（二期 `PushGateway` 唤醒接入预留）。
abstract interface class PushPort {
  /// 获取当前厂商推送通道分配的设备令牌；不可用时返回 `null`。
  Future<String?> getToken();

  /// 推送令牌轮换流。
  Stream<String> get onTokenRefresh;
}

/// 外部浏览器唤起与 OAuth2 深链回调端口。
abstract interface class SystemLinkPort {
  /// 使用系统默认浏览器打开指定 [url]（仅允许 `http://` / `https://`）。
  Future<bool> openExternalUrl(String url);

  /// 读取冷启动阶段收到的首个深度链接（如 `verdor://oauth/callback?...`）。
  Future<String?> getInitialDeepLink();

  /// 运行期间实时收到的深度链接流。
  Stream<String> get onDeepLink;
}

// ============================================================================
// 内部默认内存桩实现（供离线开发与单测装配，严禁用于生产持久化）
// ============================================================================

/// 仅供本地单测与离线骨架运行的内存安全存储桩。
class InMemorySecureStorage implements SecureStoragePort {
  final Map<String, String> _store = <String, String>{};

  @override
  Future<String?> read(String key) async => _store[key];

  @override
  Future<void> write(String key, String value) async {
    _store[key] = value;
  }

  @override
  Future<void> delete(String key) async {
    _store.remove(key);
  }
}

/// 仅供本地单测与离线骨架运行的生物识别桩。
class StubBiometricPort implements BiometricPort {
  /// 构造可配置通过结果的测试桩。
  const StubBiometricPort({this.available = true, this.allowResult = true});

  /// 模拟设备是否支持生物认证。
  final bool available;

  /// 模拟认证弹窗返回结果。
  final bool allowResult;

  @override
  Future<bool> canAuthenticate() async => available;

  @override
  Future<bool> authenticate({required String reason}) async => allowResult;
}
