/// 跨端权限审批领域模型与 `First-Decision-Wins` 收敛状态机（纯 Dart）。
///
/// 依据 `design/0018`、`design/0093` 与 `DESIGN_PHILOSOPHY.md`：同一审批请求可能同时展示在
/// 电脑端与手机端；任意一端率先裁决后，其余终端收到同步事件时须自动撤卡并展示回执。
library;

import 'package:verdor_mobile/domain/timeline/native_tool_models.dart';

/// 权限审批当前状态。
enum ApprovalDecisionState {
  /// 等待用户拍板。
  pending,

  /// 已在本机允许执行。
  allowed,

  /// 已在本机拒绝。
  denied,

  /// 已在其他已登录设备完成裁决并同步撤卡。
  resolvedElsewhere,
}

/// 单条待决或已决权限审批记录。
class PendingApproval {
  /// 构造审批记录。
  const PendingApproval({
    required this.approvalId,
    required this.sessionId,
    this.daemonId = '',
    required this.deviceName,
    required this.projectName,
    required this.title,
    required this.commandPreview,
    this.requiresBiometric = false,
    this.disallowAllowAlways = false,
    this.nativeDomain,
    this.state = ApprovalDecisionState.pending,
    this.resolvedByDevice,
  });

  /// 审批唯一标识。
  final String approvalId;

  /// 所属会话标识。
  final String sessionId;

  /// 所属远端设备唯一标识（用于落地页跨机直达目标机器路由）。
  final String daemonId;

  /// 触发操作的设备名称（如「MacBook Pro」）。
  final String deviceName;

  /// 所属项目名称（如「幽篁后端」）。
  final String projectName;

  /// 面向用户的清晰操作标题。
  final String title;

  /// 单行等宽命令或动作摘要。
  final String commandPreview;

  /// 高危操作是否需要系统生物识别二次确认。
  final bool requiresBiometric;

  /// 是否因高危域策略禁止展示或提交「始终允许」（`design/0093`）。
  final bool disallowAllowAlways;

  /// 若源自原生内置工具或受管扩展，记录其所属能力域。
  final NativeToolDomainKind? nativeDomain;

  /// 当前审批态。
  final ApprovalDecisionState state;

  /// 若为他端抢先裁决，记录执行裁决的设备名称。
  final String? resolvedByDevice;

  /// 返回更新状态后的新实例。
  PendingApproval copyWith({
    String? daemonId,
    ApprovalDecisionState? state,
    String? resolvedByDevice,
  }) {
    return PendingApproval(
      approvalId: approvalId,
      sessionId: sessionId,
      daemonId: daemonId ?? this.daemonId,
      deviceName: deviceName,
      projectName: projectName,
      title: title,
      commandPreview: commandPreview,
      requiresBiometric: requiresBiometric,
      disallowAllowAlways: disallowAllowAlways,
      nativeDomain: nativeDomain,
      state: state ?? this.state,
      resolvedByDevice: resolvedByDevice ?? this.resolvedByDevice,
    );
  }
}

/// 跨端审批队列状态协调器（遵循 `First-Decision-Wins` 冲突收敛）。
class ApprovalCoordinator {
  /// 本机提交本地裁决；若条目已非 `pending` 状态则保持原状防止二次覆盖。
  static List<PendingApproval> applyLocalDecision(
    List<PendingApproval> list, {
    required String approvalId,
    required bool allow,
  }) {
    return list
        .map((item) {
          if (item.approvalId != approvalId ||
              item.state != ApprovalDecisionState.pending) {
            return item;
          }
          return item.copyWith(
            state: allow
                ? ApprovalDecisionState.allowed
                : ApprovalDecisionState.denied,
          );
        })
        .toList(growable: false);
  }

  /// 应用来自其他终端的同步裁决通知，自动收敛仍待决的本地审批卡。
  static List<PendingApproval> applyRemoteResolution(
    List<PendingApproval> list, {
    required String approvalId,
    required String resolvedByDevice,
  }) {
    return list
        .map((item) {
          if (item.approvalId != approvalId ||
              item.state != ApprovalDecisionState.pending) {
            return item;
          }
          return item.copyWith(
            state: ApprovalDecisionState.resolvedElsewhere,
            resolvedByDevice: resolvedByDevice,
          );
        })
        .toList(growable: false);
  }

  /// 统计当前仍待用户拍板的审批条数（用于落地页「跨机需处理」与侧栏/顶栏提醒微点）。
  static int countPending(List<PendingApproval> list) {
    return list.where((e) => e.state == ApprovalDecisionState.pending).length;
  }
}
