/// 三端平台原生壳层适配组件（唯一允许引入 `cupertino_ui` 与 `material_ui` 的目录）。
///
/// 依据 `design/0018` 与 `spec/0013`：
/// - iOS 采用液态毛玻璃悬浮 3-Tab 药丸 + 独立悬浮圆形新建钮；
/// - Android / HarmonyOS NEXT 采用原生 Material 3 `NavigationBar`（Tonal 选中药丸）
///   + 右下圆角方形 FAB；
/// - 严禁导入已弃用的 `package:flutter/material.dart` 与 `package:flutter/cupertino.dart`。
library;

import 'dart:ui' show ImageFilter;

import 'package:cupertino_ui/cupertino_ui.dart';
import 'package:flutter/foundation.dart' show TargetPlatform, defaultTargetPlatform;
import 'package:material_ui/material_ui.dart';
import 'package:verdor_mobile/ui/theme/native_tokens.dart';

/// 移动端根层级原生 3-Tab 标识。
enum MobileRootTab {
  /// Tab 1：会话列表与置顶待审批入口。
  sessions,

  /// Tab 2：跨设备审批流与后台实况进度中枢。
  todo,

  /// Tab 3：已配对电脑主机与安全偏好设置。
  devices,
}

/// 平台原生壳层呈现范式。
enum AdaptiveShellStyle {
  /// iOS 液态毛玻璃悬浮原生范式。
  cupertinoLiquid,

  /// Android Material Design 3 / HarmonyOS 原生底栏范式。
  material3,
}

/// 根据当前运行平台推导默认壳层范式。
AdaptiveShellStyle resolveDefaultShellStyle() {
  if (defaultTargetPlatform == TargetPlatform.iOS ||
      defaultTargetPlatform == TargetPlatform.macOS) {
    return AdaptiveShellStyle.cupertinoLiquid;
  }
  return AdaptiveShellStyle.material3;
}

/// 根层级自适应原生 3-Tab 底栏与新建对话入口。
class AdaptiveTabDock extends StatelessWidget {
  /// 构造自适应底栏。
  const AdaptiveTabDock({
    super.key,
    required this.tokens,
    required this.style,
    required this.activeTab,
    required this.pendingApprovalCount,
    required this.onSelectTab,
    required this.onNewChat,
  });

  /// 当前明暗语义令牌。
  final NativeTokens tokens;

  /// 当前平台壳层范式。
  final AdaptiveShellStyle style;

  /// 当前选中的根 Tab。
  final MobileRootTab activeTab;

  /// 跨设备待决审批总数（用于「待办」角标）。
  final int pendingApprovalCount;

  /// 切换根 Tab 回调。
  final ValueChanged<MobileRootTab> onSelectTab;

  /// 点击「新建对话」回调。
  final VoidCallback onNewChat;

  @override
  Widget build(BuildContext context) {
    if (style == AdaptiveShellStyle.cupertinoLiquid) {
      return _CupertinoLiquidTabDock(
        tokens: tokens,
        activeTab: activeTab,
        pendingApprovalCount: pendingApprovalCount,
        onSelectTab: onSelectTab,
        onNewChat: onNewChat,
      );
    }
    return _Material3TabDock(
      tokens: tokens,
      activeTab: activeTab,
      pendingApprovalCount: pendingApprovalCount,
      onSelectTab: onSelectTab,
      onNewChat: onNewChat,
    );
  }
}

/// 平台自适应原生开关（iOS 使用 `CupertinoSwitch`，Android / 鸿蒙使用 MD3 `Switch`）。
class AdaptiveSwitch extends StatelessWidget {
  /// 构造平台自适应开关。
  const AdaptiveSwitch({
    super.key,
    required this.tokens,
    required this.style,
    required this.value,
    required this.onChanged,
  });

  /// 当前语义令牌。
  final NativeTokens tokens;

  /// 壳层范式。
  final AdaptiveShellStyle style;

  /// 当前开关状态。
  final bool value;

  /// 状态变更回调。
  final ValueChanged<bool> onChanged;

  @override
  Widget build(BuildContext context) {
    if (style == AdaptiveShellStyle.cupertinoLiquid) {
      return CupertinoSwitch(
        value: value,
        activeTrackColor: tokens.accent,
        onChanged: onChanged,
      );
    }
    return Switch(
      value: value,
      activeThumbColor: const Color(0xFFFFFFFF),
      activeTrackColor: tokens.accent,
      onChanged: onChanged,
    );
  }
}

/// 以平台原生半模态方式弹出工作区检视器 Sheet。
Future<void> showAdaptiveWorkspaceSheet({
  required BuildContext context,
  required NativeTokens tokens,
  required WidgetBuilder builder,
}) {
  return showModalBottomSheet<void>(
    context: context,
    isScrollControlled: true,
    backgroundColor: tokens.canvas,
    shape: const RoundedRectangleBorder(
      borderRadius: BorderRadius.vertical(top: Radius.circular(28)),
    ),
    builder: builder,
  );
}

// ============================================================================
// 私有实现：iOS 液态悬浮 3-Tab 药丸 & Android MD3 NavigationBar
// ============================================================================

class _CupertinoLiquidTabDock extends StatelessWidget {
  const _CupertinoLiquidTabDock({
    required this.tokens,
    required this.activeTab,
    required this.pendingApprovalCount,
    required this.onSelectTab,
    required this.onNewChat,
  });

  final NativeTokens tokens;
  final MobileRootTab activeTab;
  final int pendingApprovalCount;
  final ValueChanged<MobileRootTab> onSelectTab;
  final VoidCallback onNewChat;

  @override
  Widget build(BuildContext context) {
    final t = tokens;
    final bottomInset = MediaQuery.paddingOf(context).bottom;
    return Container(
      padding: EdgeInsets.fromLTRB(16, 14, 16, bottomInset + 10),
      decoration: BoxDecoration(
        gradient: LinearGradient(
          begin: Alignment.bottomCenter,
          end: Alignment.topCenter,
          colors: <Color>[
            t.canvas.withValues(alpha: 0.98),
            t.canvas.withValues(alpha: 0.78),
            t.canvas.withValues(alpha: 0),
          ],
        ),
      ),
      child: Row(
        children: <Widget>[
          Expanded(
            child: ClipRRect(
              borderRadius: BorderRadius.circular(999),
              child: BackdropFilter(
                filter: ImageFilter.blur(sigmaX: 18, sigmaY: 18),
                child: Container(
                  height: 54,
                  padding: const EdgeInsets.all(4),
                  decoration: BoxDecoration(
                    color: t.glass,
                    borderRadius: BorderRadius.circular(999),
                    border: Border.all(color: t.glassBorder),
                  ),
                  child: Row(
                    children: <Widget>[
                      _LiquidTabItem(
                        tokens: t,
                        label: '会话',
                        icon: CupertinoIcons.chat_bubble,
                        selected: activeTab == MobileRootTab.sessions,
                        onTap: () => onSelectTab(MobileRootTab.sessions),
                      ),
                      _LiquidTabItem(
                        tokens: t,
                        label: '待办',
                        icon: CupertinoIcons.tray,
                        badge: pendingApprovalCount,
                        selected: activeTab == MobileRootTab.todo,
                        onTap: () => onSelectTab(MobileRootTab.todo),
                      ),
                      _LiquidTabItem(
                        tokens: t,
                        label: '设备',
                        icon: CupertinoIcons.desktopcomputer,
                        selected: activeTab == MobileRootTab.devices,
                        onTap: () => onSelectTab(MobileRootTab.devices),
                      ),
                    ],
                  ),
                ),
              ),
            ),
          ),
          const SizedBox(width: 10),
          GestureDetector(
            onTap: onNewChat,
            child: Container(
              width: 54,
              height: 54,
              decoration: BoxDecoration(
                color: t.primaryActionBg,
                shape: BoxShape.circle,
              ),
              child: Icon(
                CupertinoIcons.add,
                color: t.primaryActionFg,
                size: 22,
              ),
            ),
          ),
        ],
      ),
    );
  }
}

class _LiquidTabItem extends StatelessWidget {
  const _LiquidTabItem({
    required this.tokens,
    required this.label,
    required this.icon,
    required this.selected,
    required this.onTap,
    this.badge = 0,
  });

  final NativeTokens tokens;
  final String label;
  final IconData icon;
  final bool selected;
  final VoidCallback onTap;
  final int badge;

  @override
  Widget build(BuildContext context) {
    final t = tokens;
    return Expanded(
      child: GestureDetector(
        behavior: HitTestBehavior.opaque,
        onTap: onTap,
        child: Container(
          height: double.infinity,
          decoration: BoxDecoration(
            color: selected ? t.surfaceStrong : const Color(0x00000000),
            borderRadius: BorderRadius.circular(999),
          ),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: <Widget>[
              Icon(
                icon,
                size: 16,
                color: selected ? t.textPrimary : t.textSecondary,
              ),
              const SizedBox(width: 4),
              Text(
                label,
                style: TextStyle(
                  fontSize: 12.5,
                  fontWeight: selected ? FontWeight.w600 : FontWeight.w500,
                  color: selected ? t.textPrimary : t.textSecondary,
                ),
              ),
              if (badge > 0) ...<Widget>[
                const SizedBox(width: 4),
                Container(
                  padding: const EdgeInsets.symmetric(horizontal: 5, vertical: 1),
                  decoration: BoxDecoration(
                    color: t.amber,
                    borderRadius: BorderRadius.circular(999),
                  ),
                  child: Text(
                    '$badge',
                    style: const TextStyle(
                      fontSize: 10.5,
                      fontWeight: FontWeight.w600,
                      color: Color(0xFFFFFFFF),
                    ),
                  ),
                ),
              ],
            ],
          ),
        ),
      ),
    );
  }
}

class _Material3TabDock extends StatelessWidget {
  const _Material3TabDock({
    required this.tokens,
    required this.activeTab,
    required this.pendingApprovalCount,
    required this.onSelectTab,
    required this.onNewChat,
  });

  final NativeTokens tokens;
  final MobileRootTab activeTab;
  final int pendingApprovalCount;
  final ValueChanged<MobileRootTab> onSelectTab;
  final VoidCallback onNewChat;

  @override
  Widget build(BuildContext context) {
    final t = tokens;
    final selectedIndex = MobileRootTab.values.indexOf(activeTab);
    return Column(
      mainAxisSize: MainAxisSize.min,
      crossAxisAlignment: CrossAxisAlignment.end,
      children: <Widget>[
        Padding(
          padding: const EdgeInsets.only(right: 16, bottom: 12),
          child: FloatingActionButton(
            onPressed: onNewChat,
            backgroundColor: t.accent,
            foregroundColor: const Color(0xFFFFFFFF),
            elevation: 2,
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(16),
            ),
            child: const Icon(Icons.add),
          ),
        ),
        NavigationBar(
          height: 68,
          selectedIndex: selectedIndex,
          backgroundColor: t.md3BarBg,
          indicatorColor: t.md3PillBg,
          onDestinationSelected: (idx) => onSelectTab(MobileRootTab.values[idx]),
          destinations: <NavigationDestination>[
            const NavigationDestination(
              icon: Icon(Icons.chat_bubble_outline),
              selectedIcon: Icon(Icons.chat_bubble),
              label: '会话',
            ),
            NavigationDestination(
              icon: Badge(
                isLabelVisible: pendingApprovalCount > 0,
                backgroundColor: t.amber,
                label: Text('$pendingApprovalCount'),
                child: const Icon(Icons.inbox_outlined),
              ),
              selectedIcon: Badge(
                isLabelVisible: pendingApprovalCount > 0,
                backgroundColor: t.amber,
                label: Text('$pendingApprovalCount'),
                child: const Icon(Icons.inbox),
              ),
              label: '待办',
            ),
            const NavigationDestination(
              icon: Icon(Icons.laptop_mac_outlined),
              selectedIcon: Icon(Icons.laptop_mac),
              label: '设备',
            ),
          ],
        ),
      ],
    );
  }
}
