/// 首页 Tab 2「待办」视图：真实跨设备一键审批流与后台实况进度中枢。
library;

import 'package:flutter/widgets.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:verdor_mobile/features/workspace_state.dart';
import 'package:verdor_mobile/ui/renderers/approval_card_renderer.dart';
import 'package:verdor_mobile/ui/renderers/sdui_card_renderer.dart';
import 'package:verdor_mobile/ui/theme/native_tokens.dart';

/// 首页「待办」标签页内容。
class TodoScreen extends ConsumerWidget {
  /// 构造待办中枢视图。
  const TodoScreen({super.key, required this.tokens});

  /// 当前主题令牌。
  final NativeTokens tokens;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final t = tokens;
    final state = ref.watch(mobileWorkspaceProvider);
    final notifier = ref.read(mobileWorkspaceProvider.notifier);

    return ListView(
      padding: EdgeInsets.fromLTRB(
        18,
        MediaQuery.paddingOf(context).top + 14,
        18,
        112,
      ),
      children: <Widget>[
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: <Widget>[
            Text(
              '待办',
              style: TextStyle(
                fontSize: 22,
                fontWeight: FontWeight.w700,
                color: t.textPrimary,
              ),
            ),
            Text(
              state.pendingApprovalCount > 0
                  ? '${state.pendingApprovalCount} 项需拍板'
                  : '已全部处理',
              style: TextStyle(fontSize: 12.5, color: t.textSecondary),
            ),
          ],
        ),
        const SizedBox(height: 16),
        Text(
          '需要确认',
          style: TextStyle(
            fontSize: 12,
            fontWeight: FontWeight.w600,
            color: t.textTertiary,
          ),
        ),
        const SizedBox(height: 10),
        if (state.approvals.isEmpty)
          Container(
            padding: const EdgeInsets.all(16),
            decoration: BoxDecoration(
              color: t.surface,
              borderRadius: BorderRadius.circular(16),
            ),
            child: Text(
              '当前没有待你审批的高风险指令。',
              style: TextStyle(fontSize: 13.5, color: t.textSecondary),
            ),
          )
        else
          ...state.approvals.map(
            (item) => Padding(
              padding: const EdgeInsets.only(bottom: 12),
              child: ApprovalCardRenderer(
                tokens: t,
                approval: item,
                onDecide: (allow) =>
                    notifier.decideApproval(item.approvalId, allow: allow),
              ),
            ),
          ),
        const SizedBox(height: 14),
        Text(
          '后台进行中',
          style: TextStyle(
            fontSize: 12,
            fontWeight: FontWeight.w600,
            color: t.textTertiary,
          ),
        ),
        const SizedBox(height: 10),
        if (state.liveCards.isEmpty)
          Container(
            padding: const EdgeInsets.all(16),
            decoration: BoxDecoration(
              color: t.surface,
              borderRadius: BorderRadius.circular(16),
            ),
            child: Text(
              '暂无后台运行中的任务，打开对话工作区可随时启动远程终端或巡检实况。',
              style: TextStyle(fontSize: 13.5, color: t.textSecondary),
            ),
          )
        else
          ...state.liveCards.map(
            (card) => Padding(
              padding: const EdgeInsets.only(bottom: 12),
              child: SduiCardRenderer(tokens: t, card: card),
            ),
          ),
      ],
    );
  }
}
