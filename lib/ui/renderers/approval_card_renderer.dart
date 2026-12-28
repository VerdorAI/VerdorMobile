/// 权限审批渲染器（纯 `widgets.dart`，跨三端 100% 一致）。
///
/// 依据 `design/0018`、`design/0083` 与 `spec/0008`：采用标准卡片表面与柔和细描边、
/// 无左侧双竖线，支持普通/高危生物识别确认与 `First-Decision-Wins` 他端已裁决同步回执展示。
library;

import 'package:flutter/widgets.dart';
import 'package:verdor_mobile/domain/approval/approval_models.dart';
import 'package:verdor_mobile/ui/icons/verdor_icons.dart';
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
    final isDenied = approval.state == ApprovalDecisionState.denied;

    return Container(
      padding: const EdgeInsets.all(15),
      decoration: BoxDecoration(
        color: t.card,
        borderRadius: BorderRadius.circular(MobileRadii.card),
        border: Border.all(color: t.border),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: <Widget>[
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: <Widget>[
              Text(
                '${approval.deviceName} · ${approval.projectName}',
                style: TextStyle(fontSize: 12, color: t.mutedForeground),
              ),
              if (approval.requiresBiometric && isPending)
                Text(
                  '需面容确认',
                  style: TextStyle(
                    fontSize: 12,
                    fontWeight: FontWeight.w600,
                    color: t.amber,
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
              color: t.foreground,
            ),
          ),
          const SizedBox(height: 8),
          Container(
            width: double.infinity,
            padding: const EdgeInsets.symmetric(horizontal: 11, vertical: 8),
            decoration: BoxDecoration(
              color: t.sidebar,
              borderRadius: BorderRadius.circular(10),
              border: Border.all(color: t.border),
            ),
            child: SingleChildScrollView(
              scrollDirection: Axis.horizontal,
              child: Text(
                approval.commandPreview,
                style: TextStyle(
                  fontSize: 12,
                  fontFamily: 'monospace',
                  color: t.mutedForeground,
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
                    background: t.secondary,
                    foreground: t.foreground,
                    onTap: () => onDecide(false),
                  ),
                ),
                const SizedBox(width: 8),
                Expanded(
                  flex: 4,
                  child: _PillButton(
                    label: approval.requiresBiometric ? '验证并允许' : '允许',
                    background: t.primary,
                    foreground: t.primaryForeground,
                    bold: true,
                    onTap: () => onDecide(true),
                  ),
                ),
              ],
            )
          else
            Row(
              children: <Widget>[
                VerdorIcon(
                  isDenied ? VerdorIconKind.close : VerdorIconKind.check,
                  size: 14,
                  color: isDenied ? t.destructive : t.done,
                ),
                const SizedBox(width: 6),
                Expanded(
                  child: Text(
                    _statusText(approval),
                    style: TextStyle(
                      fontSize: 12.5,
                      fontWeight: FontWeight.w600,
                      color: isDenied ? t.destructive : t.done,
                    ),
                  ),
                ),
              ],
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

// ==============================
// 私有辅助组件
// ==============================

class _PillButton extends StatelessWidget {
  const _PillButton({
    required this.label,
    required this.background,
    required this.foreground,
    required this.onTap,
    this.bold = false,
  });

  final String label; // 按钮文案。
  final Color background; // 胶囊背景填充色。
  final Color foreground; // 按钮文字前景色。
  final VoidCallback onTap; // 点击触发回调。
  final bool bold; // 是否加粗用于主操作强调。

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
