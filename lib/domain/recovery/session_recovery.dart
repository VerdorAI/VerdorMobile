/// 移动端前后台切换增量恢复策略（纯 Dart，零 Flutter 依赖）。
///
/// 依据 `design/0018`：iOS 与 HarmonyOS NEXT 会在切后台后冻结网络连接，
/// 回到前台时由本协调器决策是按 `after_seq` 增量补流，还是因超窗降级全量快照水合。
library;

import 'package:verdor_mobile/core/config/app_config.dart';

/// 切回前台后的恢复动作类型。
enum RecoveryActionKind {
  /// 本地尚无有效状态，直接拉取全量会话快照。
  fetchFullSnapshot,

  /// 按本地最新 `after_seq` 发起增量事件订阅。
  resumeFromSeq,
}

/// 恢复策略决策结果。
class RecoveryPlan {
  /// 构造恢复决策结果。
  const RecoveryPlan({
    required this.kind,
    required this.afterSeq,
    required this.mustReconnectTransport,
  });

  /// 应执行的恢复动作。
  final RecoveryActionKind kind;

  /// 若为增量补流，指定服务端续传起点序号。
  final int afterSeq;

  /// 是否需要先重建底层传输通道。
  final bool mustReconnectTransport;
}

/// 会话恢复策略计算器。
class SessionRecoveryCoordinator {
  /// 根据本地最新序号、通道存活态及是否收到服务端 `StreamGap` 信号生成恢复计划。
  static RecoveryPlan plan({
    required int localLatestSeq,
    required bool transportAlive,
    required bool streamGapReported,
    int? remoteHeadSeq,
  }) {
    final exceededWindow =
        remoteHeadSeq != null &&
        (remoteHeadSeq - localLatestSeq) > AppConfig.daemonRingBufferCapacity;

    if (localLatestSeq <= 0 || streamGapReported || exceededWindow) {
      return RecoveryPlan(
        kind: RecoveryActionKind.fetchFullSnapshot,
        afterSeq: 0,
        mustReconnectTransport: !transportAlive,
      );
    }

    return RecoveryPlan(
      kind: RecoveryActionKind.resumeFromSeq,
      afterSeq: localLatestSeq,
      mustReconnectTransport: !transportAlive,
    );
  }
}
