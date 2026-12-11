/// 首页 Tab 1「会话」视图：真实设备切换胶囊、连接状态提示、置顶待办入口与真实会话列表。
library;

import 'package:flutter/widgets.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:verdor_mobile/features/auth_hub/hub_login_view.dart';
import 'package:verdor_mobile/features/connection/connection_sheets.dart';
import 'package:verdor_mobile/features/workspace_state.dart';
import 'package:verdor_mobile/ui/shell/adaptive_shell.dart';
import 'package:verdor_mobile/ui/theme/native_tokens.dart';

/// 首页「会话」标签页内容。
class SessionsScreen extends ConsumerWidget {
  /// 构造会话列表视图。
  const SessionsScreen({
    super.key,
    required this.tokens,
    required this.shellStyle,
    required this.onJumpToTodo,
    required this.onJumpToDevices,
    required this.onOpenSession,
    required this.onNewChat,
  });

  /// 当前主题令牌。
  final NativeTokens tokens;

  /// 当前平台壳层策略（HarmonyOS NEXT 策略将新建对话钮放置于顶栏右侧）。
  final AdaptiveShellStyle shellStyle;

  /// 点击置顶待审批条跳转至「待办」Tab。
  final VoidCallback onJumpToTodo;

  /// 跳转至「设备」Tab。
  final VoidCallback onJumpToDevices;

  /// 点击某条会话推入二级沉浸对话页。
  final ValueChanged<String> onOpenSession;

  /// 触发「新建对话」回调。
  final VoidCallback onNewChat;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final t = tokens;
    final state = ref.watch(mobileWorkspaceProvider);
    final notifier = ref.read(mobileWorkspaceProvider.notifier);
    final activeDev = state.activeDevice;

    final statusDotColor = switch (state.connectionStatus) {
      DeviceConnectionStatus.connected => t.accent,
      DeviceConnectionStatus.connecting => t.amber,
      DeviceConnectionStatus.error => t.danger,
      DeviceConnectionStatus.disconnected => t.textTertiary,
    };

    final pillText = switch (state.connectionStatus) {
      DeviceConnectionStatus.connecting =>
        '正在连接 ${activeDev?.displayName ?? '电脑'}...',
      _ => activeDev?.displayName ?? '未连接电脑',
    };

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
            Flexible(
              child: Row(
                mainAxisSize: MainAxisSize.min,
                children: <Widget>[
                  Flexible(
                    child: GestureDetector(
                      onTap: () => showAdaptiveWorkspaceSheet(
                        context: context,
                        tokens: t,
                        builder: (_) => DeviceQuickPickerSheet(
                          tokens: t,
                          devices: state.devices,
                          activeDeviceId: state.activeDeviceId,
                          onSelect: notifier.selectDevice,
                          onOpenDevicesTab: onJumpToDevices,
                        ),
                      ),
                      child: Container(
                        margin: const EdgeInsets.only(left: 10),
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
                                color: statusDotColor,
                                shape: BoxShape.circle,
                              ),
                            ),
                            const SizedBox(width: 6),
                            Flexible(
                              child: Text(
                                pillText,
                                overflow: TextOverflow.ellipsis,
                                maxLines: 1,
                                style: TextStyle(
                                  fontSize: 12.5,
                                  fontWeight: FontWeight.w500,
                                  color: t.textPrimary,
                                ),
                              ),
                            ),
                          ],
                        ),
                      ),
                    ),
                  ),
                  if (shellStyle.placesNewChatInTopBar) ...<Widget>[
                    const SizedBox(width: 8),
                    AdaptiveTopNewChatButton(
                      tokens: t,
                      onPressed: onNewChat,
                    ),
                  ],
                ],
              ),
            ),
          ],
        ),
        const SizedBox(height: 16),

        if (state.connectionError != null) ...<Widget>[
          GestureDetector(
            onTap: activeDev != null
                ? () => notifier.connectToDevice(activeDev.daemonId)
                : null,
            child: Container(
              padding: const EdgeInsets.all(13),
              decoration: BoxDecoration(
                color: t.dangerSoft,
                borderRadius: BorderRadius.circular(14),
              ),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: <Widget>[
                  Expanded(
                    child: Text(
                      state.connectionError!,
                      style: TextStyle(fontSize: 12.5, color: t.danger),
                    ),
                  ),
                  if (activeDev != null) ...<Widget>[
                    const SizedBox(width: 8),
                    Text(
                      '重试',
                      style: TextStyle(
                        fontSize: 12.5,
                        fontWeight: FontWeight.w600,
                        color: t.danger,
                      ),
                    ),
                  ],
                ],
              ),
            ),
          ),
          const SizedBox(height: 14),
        ],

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

        if (state.sessions.isEmpty)
          _buildEmptyState(context, t, state, notifier)
        else
          ...state.sessions.map((session) {
            final isHighlighted =
                session.isRunning || session.sessionId == state.activeSessionId;
            return GestureDetector(
              onTap: () => onOpenSession(session.sessionId),
              child: Container(
                margin: const EdgeInsets.only(bottom: 6),
                padding: const EdgeInsets.symmetric(
                  horizontal: 13,
                  vertical: 12,
                ),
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

  Widget _buildEmptyState(
    BuildContext context,
    NativeTokens t,
    MobileWorkspaceState state,
    MobileWorkspaceNotifier notifier,
  ) {
    if (state.connectionStatus == DeviceConnectionStatus.connecting) {
      return Padding(
        padding: const EdgeInsets.symmetric(vertical: 48),
        child: Center(
          child: Text(
            '正在加密握手并同步电脑上的会话列表...',
            style: TextStyle(fontSize: 13.5, color: t.textSecondary),
          ),
        ),
      );
    }

    if (state.hubSession == null && state.devices.isEmpty) {
      return Container(
        padding: const EdgeInsets.all(18),
        decoration: BoxDecoration(
          color: t.surface,
          borderRadius: BorderRadius.circular(18),
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: <Widget>[
            Text(
              '尚未接入电脑或中继账号',
              style: TextStyle(
                fontSize: 15.5,
                fontWeight: FontWeight.w700,
                color: t.textPrimary,
              ),
            ),
            const SizedBox(height: 6),
            Text(
              '登录幽篁中继服务后，即可自动同步你名下全部电脑，实时查阅工作进度并远程审批。',
              style: TextStyle(
                fontSize: 13,
                height: 1.55,
                color: t.textSecondary,
              ),
            ),
            const SizedBox(height: 14),
            GestureDetector(
              onTap: () => showAdaptiveWorkspaceSheet(
                context: context,
                tokens: t,
                builder: (_) => HubLoginView(tokens: t, isModal: true),
              ),
              child: Container(
                height: 40,
                padding: const EdgeInsets.symmetric(horizontal: 18),
                alignment: Alignment.center,
                decoration: BoxDecoration(
                  color: t.primaryActionBg,
                  borderRadius: BorderRadius.circular(999),
                ),
                child: Text(
                  '登录幽篁中继（OAuth2）',
                  style: TextStyle(
                    fontSize: 13.5,
                    fontWeight: FontWeight.w600,
                    color: t.primaryActionFg,
                  ),
                ),
              ),
            ),
          ],
        ),
      );
    }

    if (state.connectionStatus != DeviceConnectionStatus.connected) {
      return Container(
        padding: const EdgeInsets.all(18),
        decoration: BoxDecoration(
          color: t.surface,
          borderRadius: BorderRadius.circular(18),
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: <Widget>[
            Text(
              state.devices.isEmpty ? '暂未发现可用电脑' : '当前电脑尚未建立连接',
              style: TextStyle(
                fontSize: 15,
                fontWeight: FontWeight.w600,
                color: t.textPrimary,
              ),
            ),
            const SizedBox(height: 6),
            Text(
              state.devices.isEmpty
                  ? '请先在桌面端配对中继，或在「设备」页刷新列表。'
                  : '点击右上角胶囊切换在线电脑，或前往「设备」管理。',
              style: TextStyle(fontSize: 13, color: t.textSecondary),
            ),
            const SizedBox(height: 12),
            GestureDetector(
              onTap: onJumpToDevices,
              child: Text(
                '前往设备页查看 ›',
                style: TextStyle(
                  fontSize: 13,
                  fontWeight: FontWeight.w600,
                  color: t.accentText,
                ),
              ),
            ),
          ],
        ),
      );
    }

    return Container(
      padding: const EdgeInsets.all(18),
      decoration: BoxDecoration(
        color: t.surface,
        borderRadius: BorderRadius.circular(18),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: <Widget>[
          Text(
            '这台电脑上还没有历史会话',
            style: TextStyle(
              fontSize: 15,
              fontWeight: FontWeight.w600,
              color: t.textPrimary,
            ),
          ),
          const SizedBox(height: 6),
          Text(
            '点击右下角「+」即可在「${state.activeDevice?.displayName ?? '当前电脑'}」开启一段新对话。',
            style: TextStyle(fontSize: 13, color: t.textSecondary),
          ),
        ],
      ),
    );
  }
}
