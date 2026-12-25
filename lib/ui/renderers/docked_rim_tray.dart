/// 输入舱顶沿无缝融合式 `DockedRim` 托盘（纯 `widgets.dart`）。
///
/// 依据 `design/0018`、`design/0038`、`design/0075` 与 `design/0083`：
/// 直接停靠于输入舱顶沿，支持在「待审批卡」与「计划清单」之间平滑切换，
/// 审批裁决通过后 `150ms` 内收敛为固定完成绿单行执行回执。
library;

import 'package:flutter/widgets.dart';
import 'package:verdor_mobile/domain/approval/approval_models.dart';
import 'package:verdor_mobile/domain/timeline/plan_extractor.dart';
import 'package:verdor_mobile/ui/icons/verdor_icons.dart';
import 'package:verdor_mobile/ui/theme/paper_ink_tokens.dart';

/// 顶沿融合托盘当前展示模式。
enum DockedRimMode {
  /// 权限审批卡片模式。
  approval,

  /// 多步骤计划清单模式。
  plan,
}

/// 输入舱顶沿融合式托盘组件。
class DockedRimTray extends StatefulWidget {
  /// 构造顶沿融合托盘。
  const DockedRimTray({
    super.key,
    required this.tokens,
    this.pendingApproval,
    this.planSteps = const <PlanStepModel>[],
    this.onDecideApproval,
  });

  /// 当前主题令牌。
  final PaperInkTokens tokens;

  /// 当前会话优先待审批项（为空时隐藏审批视图）。
  final PendingApproval? pendingApproval;

  /// 当前会话实时归约出的计划步骤清单。
  final List<PlanStepModel> planSteps;

  /// 审批裁决回调（`allow` 是否允许，`allowAlways` 是否始终允许）。
  final void Function(
    String approvalId, {
    required bool allow,
    bool allowAlways,
  })?
  onDecideApproval;

  @override
  State<DockedRimTray> createState() => _DockedRimTrayState();
}

// ==============================
// 私有顶沿托盘模式切换与步骤构建
// ==============================

class _DockedRimTrayState extends State<DockedRimTray> {
  DockedRimMode _mode = DockedRimMode.approval;
  bool _planExpanded = false;

  @override
  void didUpdateWidget(covariant DockedRimTray oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (widget.pendingApproval == null && widget.planSteps.isNotEmpty) {
      _mode = DockedRimMode.plan;
    } else if (oldWidget.pendingApproval == null &&
        widget.pendingApproval != null) {
      _mode = DockedRimMode.approval;
    }
  }

  @override
  Widget build(BuildContext context) {
    final approval = widget.pendingApproval;
    final plans = widget.planSteps;
    if (approval == null && plans.isEmpty) {
      return const SizedBox.shrink();
    }

    final showApproval =
        approval != null && (_mode == DockedRimMode.approval || plans.isEmpty);
    final t = widget.tokens;
    final doneCount = plans
        .where((s) => s.status == PlanStepStatus.completed)
        .length;

    return Container(
      margin: const EdgeInsets.symmetric(horizontal: 10),
      padding: const EdgeInsets.fromLTRB(13, 10, 13, 10),
      decoration: BoxDecoration(
        color: t.sidebar,
        borderRadius: const BorderRadius.vertical(
          top: Radius.circular(MobileRadii.card),
        ),
        border: Border(
          top: BorderSide(color: t.border),
          left: BorderSide(color: t.border),
          right: BorderSide(color: t.border),
        ),
      ),
      child: showApproval
          ? _buildApprovalBody(t, approval, plans, doneCount)
          : _buildPlanBody(t, approval, plans, doneCount),
    );
  }

  Widget _buildApprovalBody(
    PaperInkTokens t,
    PendingApproval approval,
    List<PlanStepModel> plans,
    int doneCount,
  ) {
    final isPending = approval.state == ApprovalDecisionState.pending;
    if (!isPending) {
      final receiptText = switch (approval.state) {
        ApprovalDecisionState.allowed => '已通过验证并放行 · 正在继续执行',
        ApprovalDecisionState.denied => '已拒绝该操作',
        ApprovalDecisionState.resolvedElsewhere =>
          '已在 ${approval.resolvedByDevice ?? '其他设备'} 处理',
        ApprovalDecisionState.pending => '',
      };
      return Row(
        children: <Widget>[
          VerdorIcon(
            approval.state == ApprovalDecisionState.denied
                ? VerdorIconKind.close
                : VerdorIconKind.check,
            size: 14,
            color: approval.state == ApprovalDecisionState.denied
                ? t.destructive
                : t.done,
          ),
          const SizedBox(width: 6),
          Expanded(
            child: Text(
              receiptText,
              style: TextStyle(
                fontSize: 12,
                fontWeight: FontWeight.w600,
                color: approval.state == ApprovalDecisionState.denied
                    ? t.destructive
                    : t.done,
              ),
            ),
          ),
          if (plans.isNotEmpty)
            _buildSwitchChip(
              t,
              label: '计划 $doneCount/${plans.length}',
              onTap: () => setState(() {
                _mode = DockedRimMode.plan;
                _planExpanded = true;
              }),
            ),
        ],
      );
    }

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: <Widget>[
        Row(
          children: <Widget>[
            Container(
              width: 7,
              height: 7,
              decoration: BoxDecoration(
                color: t.amber,
                shape: BoxShape.circle,
              ),
            ),
            const SizedBox(width: 6),
            Expanded(
              child: Text(
                '需要确认 · ${approval.title}',
                overflow: TextOverflow.ellipsis,
                style: TextStyle(
                  fontSize: 12.5,
                  fontWeight: FontWeight.w600,
                  color: t.foreground,
                ),
              ),
            ),
            if (plans.isNotEmpty)
              _buildSwitchChip(
                t,
                label: '计划 $doneCount/${plans.length}',
                onTap: () => setState(() {
                  _mode = DockedRimMode.plan;
                  _planExpanded = true;
                }),
              ),
          ],
        ),
        const SizedBox(height: 8),
        Container(
          width: double.infinity,
          padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 7),
          decoration: BoxDecoration(
            color: t.card,
            borderRadius: BorderRadius.circular(MobileRadii.ctrl - 2),
            border: Border.all(color: t.border),
          ),
          child: SingleChildScrollView(
            scrollDirection: Axis.horizontal,
            child: Text(
              approval.commandPreview,
              style: TextStyle(
                fontSize: 11.5,
                fontFamily: 'monospace',
                color: t.foreground,
              ),
            ),
          ),
        ),
        if (approval.requiresBiometric) ...<Widget>[
          const SizedBox(height: 6),
          Text(
            '高风险命令已启用系统生物识别保护。',
            style: TextStyle(fontSize: 11, color: t.mutedForeground),
          ),
        ],
        const SizedBox(height: 9),
        Row(
          children: <Widget>[
            Expanded(
              flex: 5,
              child: GestureDetector(
                key: ValueKey<String>('rim_allow_${approval.approvalId}'),
                onTap: () => widget.onDecideApproval?.call(
                  approval.approvalId,
                  allow: true,
                ),
                child: Container(
                  height: 34,
                  alignment: Alignment.center,
                  decoration: BoxDecoration(
                    color: t.primary,
                    borderRadius: BorderRadius.circular(MobileRadii.ctrl),
                  ),
                  child: Row(
                    mainAxisSize: MainAxisSize.min,
                    children: <Widget>[
                      if (approval.requiresBiometric) ...<Widget>[
                        VerdorIcon(
                          VerdorIconKind.faceId,
                          size: 14,
                          color: t.primaryForeground,
                        ),
                        const SizedBox(width: 5),
                      ],
                      Text(
                        approval.requiresBiometric ? '验证并允许' : '允许',
                        style: TextStyle(
                          fontSize: 12.5,
                          fontWeight: FontWeight.w600,
                          color: t.primaryForeground,
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            ),
            const SizedBox(width: 6),
            Expanded(
              flex: 3,
              child: GestureDetector(
                onTap: () => widget.onDecideApproval?.call(
                  approval.approvalId,
                  allow: true,
                  allowAlways: true,
                ),
                child: Container(
                  height: 34,
                  alignment: Alignment.center,
                  decoration: BoxDecoration(
                    color: t.secondary,
                    borderRadius: BorderRadius.circular(MobileRadii.ctrl),
                  ),
                  child: Text(
                    '始终允许',
                    style: TextStyle(
                      fontSize: 12,
                      fontWeight: FontWeight.w500,
                      color: t.foreground,
                    ),
                  ),
                ),
              ),
            ),
            const SizedBox(width: 6),
            GestureDetector(
              key: ValueKey<String>('rim_deny_${approval.approvalId}'),
              onTap: () => widget.onDecideApproval?.call(
                approval.approvalId,
                allow: false,
              ),
              child: Container(
                height: 34,
                padding: const EdgeInsets.symmetric(horizontal: 12),
                alignment: Alignment.center,
                decoration: BoxDecoration(
                  color: t.destructiveSoft,
                  borderRadius: BorderRadius.circular(MobileRadii.ctrl),
                ),
                child: Text(
                  '拒绝',
                  style: TextStyle(
                    fontSize: 12,
                    fontWeight: FontWeight.w600,
                    color: t.destructive,
                  ),
                ),
              ),
            ),
          ],
        ),
      ],
    );
  }

  Widget _buildPlanBody(
    PaperInkTokens t,
    PendingApproval? approval,
    List<PlanStepModel> plans,
    int doneCount,
  ) {
    final activeStep = plans.firstWhere(
      (s) => s.status == PlanStepStatus.inProgress,
      orElse: () => plans.first,
    );

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: <Widget>[
        GestureDetector(
          behavior: HitTestBehavior.opaque,
          onTap: () => setState(() => _planExpanded = !_planExpanded),
          child: Row(
            children: <Widget>[
              VerdorIcon(VerdorIconKind.layers, size: 13.5, color: t.emphasis),
              const SizedBox(width: 6),
              Expanded(
                child: Text(
                  _planExpanded
                      ? '任务计划 · 已完成 $doneCount/${plans.length}'
                      : activeStep.title,
                  overflow: TextOverflow.ellipsis,
                  style: TextStyle(
                    fontSize: 12,
                    fontWeight: FontWeight.w600,
                    color: t.foreground,
                  ),
                ),
              ),
              if (approval != null &&
                  approval.state == ApprovalDecisionState.pending) ...<Widget>[
                _buildSwitchChip(
                  t,
                  label: '查看审批卡',
                  highlightAmber: true,
                  onTap: () => setState(() => _mode = DockedRimMode.approval),
                ),
                const SizedBox(width: 6),
              ],
              _buildSwitchChip(
                t,
                label: '计划 $doneCount/${plans.length}',
                active: _planExpanded,
                onTap: () => setState(() => _planExpanded = !_planExpanded),
              ),
            ],
          ),
        ),
        if (_planExpanded) ...<Widget>[
          const SizedBox(height: 8),
          for (final step in plans)
            Padding(
              padding: const EdgeInsets.symmetric(vertical: 3),
              child: Row(
                children: <Widget>[
                  _buildStepDot(t, step.status),
                  const SizedBox(width: 8),
                  Expanded(
                    child: Text(
                      step.title,
                      style: TextStyle(
                        fontSize: 12,
                        color: step.status == PlanStepStatus.completed
                            ? t.mutedForeground
                            : t.foreground,
                        fontWeight: step.status == PlanStepStatus.inProgress
                            ? FontWeight.w600
                            : FontWeight.w400,
                      ),
                    ),
                  ),
                ],
              ),
            ),
        ],
      ],
    );
  }

  Widget _buildStepDot(PaperInkTokens t, PlanStepStatus status) {
    return switch (status) {
      PlanStepStatus.completed => VerdorIcon(
        VerdorIconKind.check,
        size: 13,
        color: t.done,
      ),
      PlanStepStatus.inProgress => Container(
        width: 8,
        height: 8,
        margin: const EdgeInsets.symmetric(horizontal: 2.5),
        decoration: BoxDecoration(color: t.primary, shape: BoxShape.circle),
      ),
      PlanStepStatus.failed => VerdorIcon(
        VerdorIconKind.close,
        size: 13,
        color: t.destructive,
      ),
      PlanStepStatus.skipped => Container(
        width: 8,
        height: 2,
        margin: const EdgeInsets.symmetric(horizontal: 2.5),
        color: t.mutedForeground,
      ),
      PlanStepStatus.pending => Container(
        width: 8,
        height: 8,
        margin: const EdgeInsets.symmetric(horizontal: 2.5),
        decoration: BoxDecoration(
          shape: BoxShape.circle,
          border: Border.all(color: t.mutedForeground, width: 1.4),
        ),
      ),
    };
  }

  Widget _buildSwitchChip(
    PaperInkTokens t, {
    required String label,
    required VoidCallback onTap,
    bool highlightAmber = false,
    bool active = false,
  }) {
    final (bg, fg) = highlightAmber
        ? (t.amberSoft, t.amber)
        : active
        ? (t.emphasisSoft, t.emphasis)
        : (t.secondary, t.mutedForeground);
    return GestureDetector(
      onTap: onTap,
      child: Container(
        padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 3),
        decoration: BoxDecoration(
          color: bg,
          borderRadius: BorderRadius.circular(MobileRadii.pill),
        ),
        child: Text(
          label,
          style: TextStyle(
            fontSize: 11,
            fontWeight: FontWeight.w600,
            color: fg,
          ),
        ),
      ),
    );
  }
}
