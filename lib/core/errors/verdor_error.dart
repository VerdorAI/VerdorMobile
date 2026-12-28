/// VerdorMobile 统一领域与传输错误模型。
///
/// 依据 `design/0018` 与 `spec/0007`：统一归类网络、授权、TOFU 指纹篡改、跨端审批冲突
/// 与流式序号断层，所有面向最终用户的错误文案须为自然简体中文且零工程黑话。
library;

/// 错误分类码，用于决定界面提示形态与重试策略。
enum VerdorErrorKind {
  /// 网络不可达或连接超时。
  network,

  /// 凭据失效或未登录授权。
  unauthorized,

  /// 首次信任（TOFU）公钥或证书指纹发生变更，必须高危阻断。
  trustPinMismatch,

  /// 跨端审批已被其他设备抢先裁决（`First-Decision-Wins`）。
  alreadyDecided,

  /// 流式事件序号断层超出服务端环形缓冲，需降级拉取全量快照。
  streamGap,

  /// 未归类的运行时异常。
  unknown,
}

/// 幽篁移动端统一受控异常。
class VerdorError implements Exception {
  /// 构造受控异常实例。
  ///
  /// [userMessage] 面向最终用户展示，禁止暴露底层协议名或堆栈。
  const VerdorError({
    required this.kind,
    required this.userMessage,
    this.detail,
    this.daemonId,
    this.expectedFingerprint,
    this.observedFingerprint,
  });

  /// 错误分类。
  final VerdorErrorKind kind;

  /// 面向人类阅读的简洁中文提示。
  final String userMessage;

  /// 仅用于诊断日志的技术详情，默认不直接展示于主界面。
  final String? detail;

  /// 当涉及特定设备安全校验（如 TOFU 变更）时的目标设备 ID。
  final String? daemonId;

  /// 原本地已钉扎的指纹。
  final String? expectedFingerprint;

  /// 本次远端返回的新指纹。
  final String? observedFingerprint;

  @override
  String toString() => 'VerdorError($kind): $userMessage';
}
