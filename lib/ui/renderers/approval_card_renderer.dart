/// 权限审批渲染器（纯 `widgets.dart`，跨三端 100% 一致）。
///
/// 依据 `design/0018` 与 `spec/0008`：无硬边框、无左侧双竖线，支持普通/高危
/// 生物识别确认与 `First-Decision-Wins` 他端已裁决同步回执展示。
library;

import 'package:flutter/widgets.dart';
import 'package:verdor_mobile/domain/approval/approval_models.dart';
import 'package:verdor_mobile/ui/theme/paper_ink_tokens.dart';

/// 权限审批交互卡片渲染器。
class ApprovalCardRenderer extends StatelessWidget {
  /// 构造权限审批卡。
  const ApprovalCardRenderer({
    super.key,
    required this.tokens,
    required this.approval,
    required this.onDecide,
  });

  /// 当前主题令牌。
  final PaperInkTokens tokens;

  /// 待展示的审批数据模型。
  final PendingApproval approval;

  /// 用户点击「允许」(`true`) 或「拒绝」(`false`) 时的回调。
  final ValueChanged<bool> onDecide;

  @override
  Widget build(BuildContext context) {
    final t = tokens;
    final isPending = approval.state == ApprovalDecisionState.pending;

    return Container(
      padding: const EdgeInsets.all(15),
      decoration: BoxDecoration(
        color: isPending ? t.surface : t.canvas,
        borderRadius: BorderRadius.circular(20),
        border: isPending ? null : Border.all(color: t.hairline),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: <Widget>[
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: <Widget>[
              Text(
                '${approval.deviceName} · ${approval.projectName}',
                style: TextStyle(fontSize: 12, color: t.textSecondary),
              ),
              if (approval.requiresBiometric && isPending)
                Text(
                  '需面容确认',
                  style: TextStyle(
                    fontSize: 12,
                    fontWeight: FontWeight.w600,
                    color: t.amberText,
                  ),
                ),
            ],
          ),
          const SizedBox(height: 6),
          Text(
            approval.title,
            style: TextStyle(
              fontSize: 15,
              fontWeight: FontWeight.w600,
              color: t.textPrimary,
            ),
          ),
          const SizedBox(height: 8),
          Container(
            width: double.infinity,
            padding: const EdgeInsets.symmetric(horizontal: 11, vertical: 8),
            decoration: BoxDecoration(
              color: t.canvas,
              borderRadius: BorderRadius.circular(10),
            ),
            child: SingleChildScrollView(
              scrollDirection: Axis.horizontal,
              child: Text(
                approval.commandPreview,
                style: TextStyle(
                  fontSize: 12,
                  fontFamily: 'monospace',
                  color: t.textSecondary,
                ),
              ),
            ),
          ),
          const SizedBox(height: 12),
          if (isPending)
            Row(
              children: <Widget>[
                Expanded(
                  child: _PillButton(
                    label: '拒绝',
                    background: t.canvas,
                    foreground: t.textPrimary,
                    onTap: () => onDecide(false),
                  ),
                ),
                const SizedBox(width: 8),
                Expanded(
                  flex: 4,
                  child: _PillButton(
                    label: approval.requiresBiometric ? '验证并允许' : '允许',
                    background: t.primaryActionBg,
                    foreground: t.primaryActionFg,
                    bold: true,
                    onTap: () => onDecide(true),
                  ),
                ),
              ],
            )
          else
            Text(
              _statusText(approval),
              style: TextStyle(
                fontSize: 12.5,
                fontWeight: FontWeight.w600,
                color: approval.state == ApprovalDecisionState.denied
                    ? t.danger
                    : t.accentText,
              ),
            ),
        ],
      ),
    );
  }

  String _statusText(PendingApproval item) {
    return switch (item.state) {
      ApprovalDecisionState.allowed => '已允许 · 正在继续执行',
      ApprovalDecisionState.denied => '已拒绝此操作',
      ApprovalDecisionState.resolvedElsewhere =>
        '已在 ${item.resolvedByDevice ?? '其他设备'} 处理 · 已同步撤卡',
      ApprovalDecisionState.pending => '等待确认',
    };
  }
}

// ============================================================================
// 私有辅助组件
// ============================================================================

class _PillButton extends StatelessWidget {
  const _PillButton({
    required this.label,
    required this.background,
    required this.foreground,
    required this.onTap,
    this.bold = false,
  });

  final String label;
  final Color background;
  final Color foreground;
  final VoidCallback onTap;
  final bool bold;

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        height: 38,
        alignment: Alignment.center,
        decoration: BoxDecoration(
          color: background,
          borderRadius: BorderRadius.circular(999),
        ),
        child: Text(
          label,
          style: TextStyle(
            fontSize: 13.5,
            fontWeight: bold ? FontWeight.w600 : FontWeight.w500,
            color: foreground,
          ),
        ),
      ),
    );
  }
}
