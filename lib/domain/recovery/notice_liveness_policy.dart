/// 移动端节点级通知保活看门狗、旧版 Daemon 自适应与 60 秒有界重连策略（纯 Dart，零 Flutter 与 Protobuf 依赖）。
///
/// 依据 `design/0094` 与 `design/0018`：
/// - 物理分离真实心跳时间戳（[NoticeLivenessPolicy.lastHeartbeatFrameAtMs]）与通用保活确认时间戳
///   （[NoticeLivenessPolicy.lastLivenessConfirmedAtMs]），确保软超时 `Handshake(5s)` 探活成功或业务通知帧
///   绝不冲刷相邻 `NoticeHeartbeat` 间隔测量，稳定兼容旧版 25 秒心跳 Daemon 并自动升档至 `32s / 45s`；
/// - 统一计算软/硬看门狗下一次到期时长、切回前台 15 秒静默探活判定，以及默认 60 秒有界重连预算窗的
///   指数退避等待序列（`[500ms, 1s, 2s, 4s, 8s]` 末档循环），同时支持测试注入自定义短延迟。
library;

/// 节点级通知保活看门狗与重连预算窗的不可变阈值配置（对齐 `design/0094`）。
class NoticeLivenessConfig {
  /// 默认软看门狗超时（15 秒心跳 + 7 秒抖动余量）。
  static const Duration defaultSoftTimeout = Duration(seconds: 22);

  /// 旧版 25 秒心跳 Daemon 自适应升档后的软看门狗超时（25 秒 + 7 秒余量）。
  static const Duration defaultLegacySoftTimeout = Duration(seconds: 32);

  /// 默认兜底硬超时上限。
  static const Duration defaultHardTimeout = Duration(seconds: 35);

  /// 旧版 25 秒心跳 Daemon 自适应升档后的兜底硬超时上限。
  static const Duration defaultLegacyHardTimeout = Duration(seconds: 45);

  /// 识别旧版 25 秒心跳 Daemon 的最小相邻真实心跳间隔。
  static const Duration defaultLegacyHeartbeatMinInterval = Duration(
    seconds: 22,
  );

  /// 识别旧版 25 秒心跳 Daemon 的最大相邻真实心跳间隔（避免把长停顿误判为旧端）。
  static const Duration defaultLegacyHeartbeatMaxInterval = Duration(
    seconds: 35,
  );

  /// 软看门狗与切回前台单飞 `Handshake` 探活超时上限。
  static const Duration defaultProbeTimeout = Duration(seconds: 5);

  /// 应用切回前台后需要发起主动 `Handshake` 探活穿透半开黑洞的最小静默时长。
  static const Duration defaultForegroundResumeProbeThreshold = Duration(
    seconds: 15,
  );

  /// 自动重连默认最大时间预算窗（超时后收敛至错误终态）。
  static const Duration defaultReconnectMaxWindow = Duration(seconds: 60);

  /// 自动重连默认指数退避序列（末档 8 秒循环直至预算窗耗尽）。
  static const List<Duration> defaultReconnectBackoffDelays = <Duration>[
    Duration(milliseconds: 500),
    Duration(seconds: 1),
    Duration(seconds: 2),
    Duration(seconds: 4),
    Duration(seconds: 8),
  ];

  /// 构造保活与重连阈值配置，缺省值全部严格对齐 `design/0094` 跨仓基线。
  const NoticeLivenessConfig({
    this.softTimeout = defaultSoftTimeout,
    this.legacySoftTimeout = defaultLegacySoftTimeout,
    this.hardTimeout = defaultHardTimeout,
    this.legacyHardTimeout = defaultLegacyHardTimeout,
    this.legacyHeartbeatMinInterval = defaultLegacyHeartbeatMinInterval,
    this.legacyHeartbeatMaxInterval = defaultLegacyHeartbeatMaxInterval,
    this.probeTimeout = defaultProbeTimeout,
    this.foregroundResumeProbeThreshold = defaultForegroundResumeProbeThreshold,
    this.reconnectMaxWindow = defaultReconnectMaxWindow,
    this.reconnectBackoffDelays = defaultReconnectBackoffDelays,
  });

  /// 新版 15 秒心跳 Daemon 的软看门狗超时。
  final Duration softTimeout;

  /// 旧版 25 秒心跳 Daemon 自适应升档后的软看门狗超时。
  final Duration legacySoftTimeout;

  /// 新版 15 秒心跳 Daemon 的硬超时兜底上限。
  final Duration hardTimeout;

  /// 旧版 25 秒心跳 Daemon 自适应升档后的硬超时兜底上限。
  final Duration legacyHardTimeout;

  /// 触发旧端自适应升档的相邻真实心跳间隔下界（含）。
  final Duration legacyHeartbeatMinInterval;

  /// 触发旧端自适应升档的相邻真实心跳间隔上界（含）。
  final Duration legacyHeartbeatMaxInterval;

  /// 单飞 `Handshake` 探活的 gRPC 超时上限。
  final Duration probeTimeout;

  /// 前台恢复触发主动探活的最小保活静默门限（含）。
  final Duration foregroundResumeProbeThreshold;

  /// 有界自动重连的最大总时间窗。
  final Duration reconnectMaxWindow;

  /// 指数退避基础序列（超出长度时循环使用最后一个元素）。
  final List<Duration> reconnectBackoffDelays;
}

/// 节点级通知流保活看门狗与重连预算状态机。
///
/// 每次新建节点连接或自动重连成功后应调用 [reset] 初始化时钟基线；
/// 切入后台挂起纯计时器时可调用 [clearHeartbeatIntervalBaseline] 清除心跳间距采样基准，
/// 同时保留 [lastLivenessConfirmedAtMs] 以便回到前台时由 [shouldProbeOnForegroundResume] 精准判定。
class NoticeLivenessPolicy {
  /// 使用给定 [config] 构造节点级通知保活策略实例。
  NoticeLivenessPolicy({
    this.config = const NoticeLivenessConfig(),
  });

  /// 当前生效的保活与重连阈值配置。
  final NoticeLivenessConfig config;

  int? _lastHeartbeatFrameAtMs;
  int? _lastLivenessConfirmedAtMs;
  int? _lastObservedHeartbeatIntervalMs;
  bool _legacyHeartbeatDetected = false;

  /// 最近一次收到服务端真实 `NoticeHeartbeat` 帧的时间戳（Unix 毫秒）。
  ///
  /// 该时间戳与 [lastLivenessConfirmedAtMs] 物理分离，绝不被业务通知帧或 `Handshake` 软探活成功覆盖。
  int? get lastHeartbeatFrameAtMs => _lastHeartbeatFrameAtMs;

  /// 最近一次确认节点存活的时间戳（Unix 毫秒，任意 `NoticeFrame` 或 `Handshake` 探活成功均会刷新）。
  int? get lastLivenessConfirmedAtMs => _lastLivenessConfirmedAtMs;

  /// 最近一次测得的相邻两帧真实 `NoticeHeartbeat` 间隔（毫秒，尚未形成相邻对时为 `null`）。
  int? get lastObservedHeartbeatIntervalMs => _lastObservedHeartbeatIntervalMs;

  /// 是否已观测到旧版 25 秒心跳 Daemon 并完成向 `32s / 45s` 自适应升档。
  bool get isLegacyHeartbeatDetected => _legacyHeartbeatDetected;

  /// 当前生效的软看门狗超时时长（默认 `22s`，旧端自适应升档后为 `32s`）。
  Duration get currentSoftTimeout =>
      _legacyHeartbeatDetected ? config.legacySoftTimeout : config.softTimeout;

  /// 当前生效的硬超时兜底上限（默认 `35s`，旧端自适应升档后为 `45s`）。
  Duration get currentHardTimeout =>
      _legacyHeartbeatDetected ? config.legacyHardTimeout : config.hardTimeout;

  /// 复位整条连接的保活状态，并将当前时刻 [nowMs] 记为初始保活确认基线。
  void reset({required int nowMs}) {
    _lastHeartbeatFrameAtMs = null;
    _lastLivenessConfirmedAtMs = nowMs;
    _lastObservedHeartbeatIntervalMs = null;
    _legacyHeartbeatDetected = false;
  }

  /// 仅清除相邻心跳间距采样基准，保留 [lastLivenessConfirmedAtMs] 与旧端升档标记。
  ///
  /// 适用于应用切入后台或通知流短暂停顿重订时，避免把挂起空档误判为旧版 25 秒心跳周期。
  void clearHeartbeatIntervalBaseline() {
    _lastHeartbeatFrameAtMs = null;
  }

  /// 记录收到一条 `NoticeFrame` 帧并按需触发旧端心跳周期自适应升档。
  ///
  /// 任意帧均更新 [lastLivenessConfirmedAtMs]；仅当 [isHeartbeat] 为 `true` 时，
  /// 才会计算与上一次真实心跳的时间差并更新 [lastHeartbeatFrameAtMs]。
  /// 当相邻真实心跳间隔落入 `[legacyHeartbeatMinInterval, legacyHeartbeatMaxInterval]` 时，
  /// 自动将 [isLegacyHeartbeatDetected] 置为 `true`。
  bool recordNoticeFrame({
    required int nowMs,
    required bool isHeartbeat,
  }) {
    _lastLivenessConfirmedAtMs = nowMs;
    if (isHeartbeat) {
      final previousHeartbeatAtMs = _lastHeartbeatFrameAtMs;
      if (previousHeartbeatAtMs != null) {
        final intervalMs = nowMs - previousHeartbeatAtMs;
        if (intervalMs >= 0) {
          _lastObservedHeartbeatIntervalMs = intervalMs;
          if (intervalMs >= config.legacyHeartbeatMinInterval.inMilliseconds &&
              intervalMs <= config.legacyHeartbeatMaxInterval.inMilliseconds) {
            _legacyHeartbeatDetected = true;
          }
        }
      }
      _lastHeartbeatFrameAtMs = nowMs;
    }
    return _legacyHeartbeatDetected;
  }

  /// 记录一次软超时或前台恢复 `Handshake` 探活成功。
  ///
  /// 仅刷新 [lastLivenessConfirmedAtMs]，严格不改动 [lastHeartbeatFrameAtMs]，
  /// 以防 22 秒软探活成功冲刷旧版 25 秒 Daemon 的相邻心跳间距观测。
  void recordProbeSuccess({required int nowMs}) {
    _lastLivenessConfirmedAtMs = nowMs;
  }

  /// 计算距离下一次软看门狗触发还需等待的时长。
  Duration nextSoftTimeoutDelay({required int nowMs}) {
    return _remainingDelay(
      nowMs: nowMs,
      timeout: currentSoftTimeout,
    );
  }

  /// 计算距离硬超时兜底触发还需等待的时长。
  Duration nextHardTimeoutDelay({required int nowMs}) {
    return _remainingDelay(
      nowMs: nowMs,
      timeout: currentHardTimeout,
    );
  }

  /// 判断自上次确认保活起截至 [nowMs] 是否已达到或超过当前硬超时上限。
  bool isHardTimeoutExceeded({required int nowMs}) {
    final last = _lastLivenessConfirmedAtMs;
    if (last == null) {
      return false;
    }
    return (nowMs - last) >= currentHardTimeout.inMilliseconds;
  }

  /// 判断应用在 [nowMs] 切回前台时是否需要先发起单飞 `Handshake(5s)` 主动探活。
  ///
  /// 当尚无保活确认基线、静默时长达到或超过 [NoticeLivenessConfig.foregroundResumeProbeThreshold]
  /// （默认 `15s`），或检测到系统时钟倒退时均返回 `true`。
  bool shouldProbeOnForegroundResume({required int nowMs}) {
    final last = _lastLivenessConfirmedAtMs;
    if (last == null) {
      return true;
    }
    final silenceMs = nowMs - last;
    if (silenceMs < 0) {
      return true;
    }
    return silenceMs >= config.foregroundResumeProbeThreshold.inMilliseconds;
  }

  /// 计算第 [attempt]（从 `1` 开始）轮自动重连前应等待的退避时长；超出预算窗或序列时返回 `null`。
  ///
  /// 当 [fixedDelaysOverride] 非空时（用于既有测试注入固定短延迟序列快速收敛），
  /// 严格执行该固定序列并在超出长度时返回 `null`；否则按 [config] 的 60 秒有界预算窗执行
  /// 末档循环退避计算。
  Duration? nextReconnectDelay({
    required int attempt,
    required int elapsedMs,
    List<Duration>? fixedDelaysOverride,
  }) {
    return computeReconnectDelay(
      attempt: attempt,
      elapsedMs: elapsedMs,
      backoffDelays: config.reconnectBackoffDelays,
      maxWindow: config.reconnectMaxWindow,
      fixedDelaysOverride: fixedDelaysOverride,
    );
  }

  /// 纯函数计算自动重连第 [attempt]（从 `1` 开始）轮等待时长；返回 `null` 代表应立即收敛为错误终态。
  ///
  /// - 若提供 [fixedDelaysOverride]，按其长度与索引逐项返回，超出长度返回 `null`；
  /// - 否则在 [maxWindow] 预算窗内按 [backoffDelays] 依次取延迟并在超出长度后循环末档，
  ///   当剩余预算小于当轮基础退避时截断为剩余预算，避免越界超出预算窗；
  /// - 当 [elapsedMs] 已达到或超过 [maxWindow] 时立即返回 `null`。
  static Duration? computeReconnectDelay({
    required int attempt,
    required int elapsedMs,
    List<Duration> backoffDelays =
        NoticeLivenessConfig.defaultReconnectBackoffDelays,
    Duration maxWindow = NoticeLivenessConfig.defaultReconnectMaxWindow,
    List<Duration>? fixedDelaysOverride,
  }) {
    if (attempt <= 0) {
      return null;
    }
    if (fixedDelaysOverride != null) {
      if (attempt > fixedDelaysOverride.length) {
        return null;
      }
      final fixed = fixedDelaysOverride[attempt - 1];
      return fixed.isNegative ? Duration.zero : fixed;
    }

    if (backoffDelays.isEmpty) {
      return null;
    }
    final maxWindowMs = maxWindow.inMilliseconds;
    if (maxWindowMs <= 0) {
      return null;
    }
    final safeElapsedMs = elapsedMs < 0 ? 0 : elapsedMs;
    final remainingMs = maxWindowMs - safeElapsedMs;
    if (remainingMs <= 0) {
      return null;
    }

    final index = attempt - 1 < backoffDelays.length
        ? attempt - 1
        : backoffDelays.length - 1;
    final rawDelayMs = backoffDelays[index].inMilliseconds;
    final clampedRawMs = rawDelayMs < 0 ? 0 : rawDelayMs;
    final boundedMs = clampedRawMs <= remainingMs ? clampedRawMs : remainingMs;
    return Duration(milliseconds: boundedMs);
  }

  // ==============================
  // 私有剩余时长计算辅助
  // ==============================

  Duration _remainingDelay({
    required int nowMs,
    required Duration timeout,
  }) {
    final timeoutMs = timeout.inMilliseconds;
    if (timeoutMs <= 0) {
      return Duration.zero;
    }
    final last = _lastLivenessConfirmedAtMs;
    if (last == null) {
      return timeout;
    }
    final elapsedMs = nowMs - last;
    final safeElapsedMs = elapsedMs < 0 ? 0 : elapsedMs;
    final remainingMs = timeoutMs - safeElapsedMs;
    if (remainingMs <= 0) {
      return Duration.zero;
    }
    return Duration(milliseconds: remainingMs);
  }
}
