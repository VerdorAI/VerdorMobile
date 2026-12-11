/// 首页 Tab 1「会话」视图：设备切换胶囊、搜索、置顶待办提醒条与分组会话列表。
library;

import 'package:flutter/widgets.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:verdor_mobile/features/workspace_state.dart';
import 'package:verdor_mobile/ui/theme/native_tokens.dart';

/// 首页「会话」标签页内容。
class SessionsScreen extends ConsumerWidget {
  /// 构造会话列表视图。
  const SessionsScreen({
    super.key,
    required this.tokens,
    required this.onJumpToTodo,
    required this.onOpenSession,
  });

  /// 当前主题令牌。
  final NativeTokens tokens;

  /// 点击置顶待审批条跳转至「待办」Tab。
  final VoidCallback onJumpToTodo;

  /// 点击某条会话推入二级沉浸对话页。
  final ValueChanged<String> onOpenSession;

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
            Row(
              children: <Widget>[
                ClipRRect(
                  borderRadius: BorderRadius.circular(7),
                  child: Image.asset(
                    'assets/icons/verdor-squircle-64.png',
                    width: 26,
                    height: 26,
                  ),
                ),
                const SizedBox(width: 9),
                Text(
                  '幽篁',
                  style: TextStyle(
                    fontSize: 22,
                    fontWeight: FontWeight.w700,
                    color: t.textPrimary,
                  ),
                ),
              ],
            ),
            GestureDetector(
              onTap: () {
                final next = state.activeDeviceId == 'mbp-studio'
                    ? 'linux-box'
                    : 'mbp-studio';
                notifier.selectDevice(next);
              },
              child: Container(
                padding: const EdgeInsets.symmetric(
                  horizontal: 11,
                  vertical: 6,
                ),
                decoration: BoxDecoration(
                  color: t.surface,
                  borderRadius: BorderRadius.circular(999),
                ),
                child: Row(
                  mainAxisSize: MainAxisSize.min,
                  children: <Widget>[
                    Container(
                      width: 7,
                      height: 7,
                      decoration: BoxDecoration(
                        color: t.accent,
                        shape: BoxShape.circle,
                      ),
                    ),
                    const SizedBox(width: 6),
                    Text(
                      state.activeDevice.displayName,
                      style: TextStyle(
                        fontSize: 12.5,
                        fontWeight: FontWeight.w500,
                        color: t.textPrimary,
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ],
        ),
        const SizedBox(height: 16),
        if (state.pendingApprovalCount > 0) ...<Widget>[
          GestureDetector(
            onTap: onJumpToTodo,
            child: Container(
              padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 12),
              decoration: BoxDecoration(
                color: t.amberSoft,
                borderRadius: BorderRadius.circular(16),
              ),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: <Widget>[
                  Row(
                    children: <Widget>[
                      Container(
                        width: 8,
                        height: 8,
                        decoration: BoxDecoration(
                          color: t.amber,
                          shape: BoxShape.circle,
                        ),
                      ),
                      const SizedBox(width: 10),
                      Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: <Widget>[
                          Text(
                            '待你确认 · ${state.pendingApprovalCount} 项审批',
                            style: TextStyle(
                              fontSize: 13.5,
                              fontWeight: FontWeight.w600,
                              color: t.amberText,
                            ),
                          ),
                          Text(
                            '点击进入待办一键处理',
                            style: TextStyle(
                              fontSize: 12,
                              color: t.amberText.withValues(alpha: 0.85),
                            ),
                          ),
                        ],
                      ),
                    ],
                  ),
                  Text(
                    '›',
                    style: TextStyle(fontSize: 18, color: t.amberText),
                  ),
                ],
              ),
            ),
          ),
          const SizedBox(height: 18),
        ],
        ...state.sessions.map((session) {
          final isHighlighted = session.isRunning;
          return GestureDetector(
            onTap: () => onOpenSession(session.sessionId),
            child: Container(
              margin: const EdgeInsets.only(bottom: 6),
              padding: const EdgeInsets.symmetric(horizontal: 13, vertical: 12),
              decoration: BoxDecoration(
                color: isHighlighted ? t.surface : const Color(0x00000000),
                borderRadius: BorderRadius.circular(14),
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: <Widget>[
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: <Widget>[
                      Expanded(
                        child: Text(
                          session.title,
                          overflow: TextOverflow.ellipsis,
                          style: TextStyle(
                            fontSize: 14.5,
                            fontWeight: isHighlighted
                                ? FontWeight.w600
                                : FontWeight.w500,
                            color: t.textPrimary,
                          ),
                        ),
                      ),
                      const SizedBox(width: 8),
                      Text(
                        session.timeLabel,
                        style: TextStyle(
                          fontSize: 12,
                          fontWeight: session.isRunning ||
                                  session.hasPendingApproval
                              ? FontWeight.w600
                              : FontWeight.w400,
                          color: session.isRunning
                              ? t.accentText
                              : session.hasPendingApproval
                              ? t.amberText
                              : t.textTertiary,
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 3),
                  Text(
                    '${session.projectName} · ${session.subtitle}',
                    overflow: TextOverflow.ellipsis,
                    style: TextStyle(fontSize: 12.5, color: t.textSecondary),
                  ),
                ],
              ),
            ),
          );
        }),
      ],
    );
  }
}
