/// 移动三端极简原生能力抽象端口。
///
/// 依据 `design/0018`、`spec/0013` 与 `spec/0019`，iOS（Swift）、Android（Kotlin）与
/// HarmonyOS NEXT（ArkTS）原生桥接收敛为以下端口：
/// 1. [SecureStoragePort]（Keychain / Keystore / AssetStore·HUKS 主密钥加密存储）；
/// 2. [BiometricPort]（Face ID·Touch ID / 原生 `BiometricPrompt` / UserAuth Kit）；
/// 3. [LiveActivityPort]（灵动岛 / Live Updates / 鸿蒙实况窗，不支持时返 `false` 降级）；
/// 4. [QrScannerPort]（原生扫码，严格配合 `design/0047` 白名单校验）；
/// 5. [PushPort]（APNs / FCM·厂商通道 / Push Kit）；
/// 6. [SystemLinkPort]（外部浏览器拉起与 `verdor://` 深度链接分发）。
library;

/// 当前运行设备可用的原生宿主能力快照。
class MobileCapabilities {
  /// 构造设备能力快照。
  const MobileCapabilities({
    required this.supportsBiometrics,
    required this.supportsHardwareKeystore,
    required this.supportsPush,
    this.supportsLiveActivity = false,
    this.supportsNativeQrScanner = false,
  });

  /// 是否支持系统生物识别认证。
  final bool supportsBiometrics;

  /// 是否具备硬件级安全存储能力。
  final bool supportsHardwareKeystore;

  /// 是否已具备离线推送唤醒通道。
  final bool supportsPush;

  /// 是否支持系统级实时活动胶囊（灵动岛 / 鸿蒙实况窗 / Live Updates）。
  final bool supportsLiveActivity;

  /// 是否支持原生相机二维码扫描。
  final bool supportsNativeQrScanner;
}

/// 系统级实况活动胶囊脱敏摘要（严禁携带明文代码或路径）。
class LiveActivitySummary {
  /// 构造脱敏实况摘要。
  const LiveActivitySummary({
    required this.taskId,
    required this.daemonId,
    required this.sessionId,
    required this.title,
    required this.detail,
    required this.badgeLabel,
    this.isWarning = false,
  });

  /// 活动唯一标识。
  final String taskId;

  /// 关联远端电脑标识。
  final String daemonId;

  /// 关联会话标识。
  final String sessionId;

  /// 标题（如「MacBook Pro · 幽篁后端」）。
  final String title;

  /// 脱敏状态说明（如「有 1 项待确认操作」）。
  final String detail;

  /// 胶囊短徽标（如「1 项待确认」「运行中」）。
  final String badgeLabel;

  /// 是否为琥珀待确认告警态。
  final bool isWarning;
}

/// 硬件级安全键值存储端口。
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

/// 系统级实时进度胶囊端口（iOS 灵动岛 / 鸿蒙实况窗 / Android Live Updates）。
abstract interface class LiveActivityPort {
  /// 启动或更新系统级实时活动胶囊。
  ///
  /// 若当前设备无权限、无商业权益或未配置扩展返回 `false`，由 UI 层自动降级为应用内顶部胶囊。
  Future<bool> startOrUpdate(LiveActivitySummary summary);

  /// 结束指定 [taskId] 对应的系统级实时活动。
  Future<void> end(String taskId);

  /// 用户点击系统级实况胶囊时的跳转回调流（载荷格式 `daemonId:sessionId`）。
  Stream<String> get onTapAction;
}

/// 原生二维码扫描配对端口（返回原始文本，须经 `VerdorMagicLinkParser` 校验）。
abstract interface class QrScannerPort {
  /// 拉起系统扫码界面；用户取消、无相机权限或平台暂不支持时返回 `null`。
  Future<String?> scanPairingQr();
}

/// 三段解耦离线推送端口（二期 `PushGateway` 唤醒接入预留）。
abstract interface class PushPort {
  /// 获取当前厂商推送通道分配的设备令牌；不可用时返回 `null`。
  Future<String?> getToken();

  /// 推送令牌轮换流。
  Stream<String> get onTokenRefresh;
}

/// 外部浏览器唤起与 OAuth2 / `verdor://` 深链回调端口。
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

/// 仅供单测与无宿主环境的实况活动桩（默认返 `false` 触发应用内胶囊降级）。
class StubLiveActivityPort implements LiveActivityPort {
  /// 构造实况活动测试桩。
  const StubLiveActivityPort({this.supported = false});

  /// 是否模拟系统级实况胶囊可用。
  final bool supported;

  @override
  Future<bool> startOrUpdate(LiveActivitySummary summary) async => supported;

  @override
  Future<void> end(String taskId) async {}

  @override
  Stream<String> get onTapAction => const Stream<String>.empty();
}

/// 仅供单测与无相机环境的扫码端口桩。
class StubQrScannerPort implements QrScannerPort {
  /// 构造扫码测试桩。
  const StubQrScannerPort({this.result});

  /// 模拟扫码返回的原始字符串。
  final String? result;

  @override
  Future<String?> scanPairingQr() async => result;
}
