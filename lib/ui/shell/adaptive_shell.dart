/// 三端平台原生壳层策略分治组件：
/// - `TargetPlatform.ohos`（[AdaptiveShellStyle.harmonyNative]）：方案 A 原生 ArkUI `@kit.UIDesignKit`
///   `HdsTabs`（`barFloatingStyle` 悬浮胶囊 + `miniBar` 滑动自动收拢胶囊），通过 `OhosView` 嵌入，
///   新建对话按钮归入「会话」`Navigation` 顶栏右侧；
/// - `TargetPlatform.iOS` / `macOS`（[AdaptiveShellStyle.cupertinoLiquid]）：纯 Dart 自研 Apple
///   Liquid Glass（[LiquidGlassSurface]）悬浮 3-Tab 滑动液态透镜药丸 + 圆形液态玻璃新建钮 + `CupertinoSwitch`；
/// - `TargetPlatform.android`（[AdaptiveShellStyle.androidMaterial]）：纯 `widgets.dart` 实现的
///   Android MD3 空间形态（`56×30` 胶囊高亮 3-Tab 底栏 + 右下圆角方形 FAB），零 `material_ui` 依赖。
library;

import 'dart:async';
import 'dart:math' as math;

import 'package:cupertino_ui/cupertino_ui.dart';
import 'package:flutter/foundation.dart'
    show TargetPlatform, ValueNotifier, defaultTargetPlatform;
import 'package:flutter/rendering.dart' show PlatformViewHitTestBehavior;
import 'package:flutter/services.dart'
    show HapticFeedback, MethodCall, MethodChannel, StandardMessageCodec;
import 'package:verdor_mobile/ui/shell/liquid_glass.dart';
import 'package:verdor_mobile/ui/theme/native_tokens.dart';

/// 移动端根层级原生 3-Tab 标识。
enum MobileRootTab {
  /// Tab 1：会话列表与置顶待审批入口。
  sessions,

  /// Tab 2：跨设备审批流与后台实况进度中枢。
  todo,

  /// Tab 3：已配对电脑主机、Hub 账号与安全偏好设置。
  devices,
}

/// 三端平台原生壳层呈现策略。
enum AdaptiveShellStyle {
  /// HarmonyOS NEXT 原生 ArkUI `HdsTabs` 悬浮胶囊 + `miniBar` + `Navigation` 顶栏新建钮。
  harmonyNative,

  /// iOS 自研 Dart Liquid Glass 液态毛玻璃悬浮原生策略。
  cupertinoLiquid,

  /// Android Material Design 3 几何策略（纯 `widgets.dart`，零 `material_ui` 依赖）。
  androidMaterial,
}

/// 全局半模态工作区抽屉打开深度通知器，用于通知原生 `OhosView` 底栏自动隐退避让弹窗遮罩。
final ValueNotifier<int> activeModalSheetDepthNotifier = ValueNotifier<int>(0);

/// [AdaptiveShellStyle] 行为能力扩展。
extension AdaptiveShellStyleCapabilities on AdaptiveShellStyle {
  /// 是否将「新建会话」主操作收拢到「会话」顶栏右侧（HarmonyOS NEXT 规范）。
  bool get placesNewChatInTopBar => this == AdaptiveShellStyle.harmonyNative;
}

/// 根据当前运行平台推导默认壳层策略（严格区分 `ohos` / `iOS` / `android`）。
AdaptiveShellStyle resolveDefaultShellStyle() {
  return switch (defaultTargetPlatform) {
    TargetPlatform.iOS || TargetPlatform.macOS => AdaptiveShellStyle.cupertinoLiquid,
    TargetPlatform.android => AdaptiveShellStyle.androidMaterial,
    _ => AdaptiveShellStyle.harmonyNative,
  };
}

/// 根层级自适应原生 3-Tab 底栏。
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
    this.isCollapsed = false,
    this.isVisible = true,
    this.onCollapsedChanged,
  });

  /// 当前明暗语义令牌。
  final NativeTokens tokens;

  /// 当前平台壳层策略。
  final AdaptiveShellStyle style;

  /// 当前选中的根 Tab。
  final MobileRootTab activeTab;

  /// 跨设备待决审批总数（用于「待办」角标）。
  final int pendingApprovalCount;

  /// 切换根 Tab 回调。
  final ValueChanged<MobileRootTab> onSelectTab;

  /// 点击「新建对话」回调（iOS / Android 策略由底栏悬浮触发，HarmonyOS 策略收归顶栏）。
  final VoidCallback onNewChat;

  /// 列表向下滑动收拢态（HarmonyOS 触发原生 `HdsTabs` `miniBar`；iOS 收缩液态玻璃胶囊）。
  final bool isCollapsed;

  /// 底栏当前是否可见（被二级路由 `/chat/:id` 或半模态抽屉覆盖时应设为 `false` 避让 `OhosView`）。
  final bool isVisible;

  /// 原生 `HdsTabs` 反向触发折叠/展开状态变化回调。
  final ValueChanged<bool>? onCollapsedChanged;

  @override
  Widget build(BuildContext context) {
    return switch (style) {
      AdaptiveShellStyle.cupertinoLiquid => _CupertinoLiquidTabDock(
        tokens: tokens,
        activeTab: activeTab,
        pendingApprovalCount: pendingApprovalCount,
        isCollapsed: isCollapsed,
        onSelectTab: onSelectTab,
        onNewChat: onNewChat,
      ),
      AdaptiveShellStyle.androidMaterial => _AndroidMaterialTabDock(
        tokens: tokens,
        activeTab: activeTab,
        pendingApprovalCount: pendingApprovalCount,
        onSelectTab: onSelectTab,
        onNewChat: onNewChat,
      ),
      AdaptiveShellStyle.harmonyNative => _HarmonyNativeTabDock(
        tokens: tokens,
        activeTab: activeTab,
        pendingApprovalCount: pendingApprovalCount,
        isCollapsed: isCollapsed,
        isVisible: isVisible,
        onSelectTab: onSelectTab,
        onCollapsedChanged: onCollapsedChanged,
      ),
    };
  }
}

/// HarmonyOS NEXT `Navigation` 顶栏右侧「新建对话 `+`」圆形操作按钮。
class AdaptiveTopNewChatButton extends StatelessWidget {
  /// 构造顶栏新建会话按钮。
  const AdaptiveTopNewChatButton({
    super.key,
    required this.tokens,
    required this.onPressed,
  });

  /// 当前语义令牌。
  final NativeTokens tokens;

  /// 点击回调。
  final VoidCallback onPressed;

  @override
  Widget build(BuildContext context) {
    final t = tokens;
    return Semantics(
      label: '新建对话',
      button: true,
      child: GestureDetector(
        key: const ValueKey<String>('harmony_top_new_chat_button'),
        behavior: HitTestBehavior.opaque,
        onTap: () {
          HapticFeedback.lightImpact();
          onPressed();
        },
        child: Container(
          width: 34,
          height: 34,
          alignment: Alignment.center,
          decoration: BoxDecoration(
            color: t.surface,
            shape: BoxShape.circle,
          ),
          child: CustomPaint(
            size: const Size(18, 18),
            painter: _ShellGlyphPainter(
              kind: _ShellGlyphKind.plus,
              color: t.textPrimary,
              filled: false,
            ),
          ),
        ),
      ),
    );
  }
}

/// 平台自适应原生开关（iOS 使用 `CupertinoSwitch`，HarmonyOS / Android 使用胶囊 `Toggle`）。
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

  /// 壳层策略。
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
    return _CapsuleNativeToggle(
      tokens: tokens,
      value: value,
      onChanged: onChanged,
    );
  }
}

/// 基于纯 `widgets.dart` [RawDialogRoute] 的原生半模态抽屉（`bindSheet` 风格，零 MD3）。
Future<void> showAdaptiveWorkspaceSheet({
  required BuildContext context,
  required NativeTokens tokens,
  required WidgetBuilder builder,
}) {
  activeModalSheetDepthNotifier.value += 1;
  return Navigator.of(context, rootNavigator: true)
      .push<void>(
        RawDialogRoute<void>(
          barrierDismissible: true,
          barrierLabel: '关闭面板',
          barrierColor: const Color(0x66000000),
          transitionDuration: const Duration(milliseconds: 260),
          pageBuilder: (sheetContext, _, _) {
            return Align(
              alignment: Alignment.bottomCenter,
              child: ClipRRect(
                borderRadius:
                    const BorderRadius.vertical(top: Radius.circular(30)),
                child: ColoredBox(
                  color: tokens.canvas,
                  child: SafeArea(
                    top: false,
                    child: DefaultTextStyle(
                      style: TextStyle(
                        fontSize: 14,
                        color: tokens.textPrimary,
                        decoration: TextDecoration.none,
                      ),
                      child: builder(sheetContext),
                    ),
                  ),
                ),
              ),
            );
          },
          transitionBuilder: (context, animation, _, child) {
            final curved = CurvedAnimation(
              parent: animation,
              curve: Curves.easeOutCubic,
              reverseCurve: Curves.easeInCubic,
            );
            return SlideTransition(
              position: Tween<Offset>(
                begin: const Offset(0, 1),
                end: Offset.zero,
              ).animate(curved),
              child: child,
            );
          },
        ),
      )
      .whenComplete(() {
        final next = activeModalSheetDepthNotifier.value - 1;
        activeModalSheetDepthNotifier.value = next < 0 ? 0 : next;
      });
}

// ============================================================================
// 私有实现：iOS 自研 Liquid Glass / HarmonyOS HdsTabs(OhosView) / Android MD3
// ============================================================================

class _CupertinoLiquidTabDock extends StatelessWidget {
  const _CupertinoLiquidTabDock({
    required this.tokens,
    required this.activeTab,
    required this.pendingApprovalCount,
    required this.isCollapsed,
    required this.onSelectTab,
    required this.onNewChat,
  });

  final NativeTokens tokens;
  final MobileRootTab activeTab;
  final int pendingApprovalCount;
  final bool isCollapsed;
  final ValueChanged<MobileRootTab> onSelectTab;
  final VoidCallback onNewChat;

  @override
  Widget build(BuildContext context) {
    final t = tokens;
    final isDark = t.brightness == Brightness.dark;
    final bottomInset = MediaQuery.paddingOf(context).bottom;
    final selectedIndex = MobileRootTab.values.indexOf(activeTab);

    return Container(
      key: const ValueKey<String>('dock_cupertino_liquid'),
      padding: EdgeInsets.fromLTRB(16, 12, 16, bottomInset + 10),
      decoration: BoxDecoration(
        gradient: LinearGradient(
          begin: Alignment.bottomCenter,
          end: Alignment.topCenter,
          colors: <Color>[
            t.canvas.withValues(alpha: 0.94),
            t.canvas.withValues(alpha: 0.64),
            t.canvas.withValues(alpha: 0.0),
          ],
          stops: const <double>[0.0, 0.56, 1.0],
        ),
      ),
      child: AnimatedScale(
        scale: isCollapsed ? 0.95 : 1.0,
        duration: const Duration(milliseconds: 220),
        curve: Curves.easeOutCubic,
        alignment: Alignment.bottomCenter,
        child: Row(
          children: <Widget>[
            Expanded(
              child: LiquidGlassSurface(
                tokens: t,
                borderRadius: 999,
                padding: EdgeInsets.all(isCollapsed ? 4 : 5),
                child: SizedBox(
                  height: isCollapsed ? 46 : 52,
                  child: Stack(
                    children: <Widget>[
                      // 液态滑动透镜指示胶囊
                      AnimatedAlign(
                        duration: const Duration(milliseconds: 280),
                        curve: Curves.easeOutBack,
                        alignment: Alignment(selectedIndex - 1.0, 0),
                        child: FractionallySizedBox(
                          widthFactor: 1 / 3,
                          heightFactor: 1.0,
                          child: Container(
                            decoration: BoxDecoration(
                              borderRadius: BorderRadius.circular(999),
                              gradient: LinearGradient(
                                begin: Alignment.topCenter,
                                end: Alignment.bottomCenter,
                                colors: <Color>[
                                  isDark
                                      ? const Color(0x36FFFFFF)
                                      : const Color(0xC2FFFFFF),
                                  isDark
                                      ? const Color(0x14FFFFFF)
                                      : const Color(0x70FFFFFF),
                                ],
                              ),
                              border: Border.all(
                                color: isDark
                                    ? const Color(0x30FFFFFF)
                                    : const Color(0x88FFFFFF),
                                width: 0.6,
                              ),
                              boxShadow: const <BoxShadow>[
                                BoxShadow(
                                  color: Color(0x12000000),
                                  blurRadius: 10,
                                  offset: Offset(0, 2),
                                ),
                              ],
                            ),
                          ),
                        ),
                      ),
                      Row(
                        children: <Widget>[
                          _CupertinoTabCell(
                            tokens: t,
                            label: '会话',
                            icon: CupertinoIcons.chat_bubble_2_fill,
                            selected: activeTab == MobileRootTab.sessions,
                            compact: isCollapsed,
                            onTap: () => onSelectTab(MobileRootTab.sessions),
                          ),
                          _CupertinoTabCell(
                            tokens: t,
                            label: '待办',
                            icon: CupertinoIcons.checkmark_seal_fill,
                            badge: pendingApprovalCount,
                            selected: activeTab == MobileRootTab.todo,
                            compact: isCollapsed,
                            onTap: () => onSelectTab(MobileRootTab.todo),
                          ),
                          _CupertinoTabCell(
                            tokens: t,
                            label: '设备',
                            icon: CupertinoIcons.desktopcomputer,
                            selected: activeTab == MobileRootTab.devices,
                            compact: isCollapsed,
                            onTap: () => onSelectTab(MobileRootTab.devices),
                          ),
                        ],
                      ),
                    ],
                  ),
                ),
              ),
            ),
            const SizedBox(width: 10),
            GestureDetector(
              key: const ValueKey<String>('cupertino_fab_new_chat'),
              onTap: () {
                HapticFeedback.lightImpact();
                onNewChat();
              },
              child: SizedBox(
                width: isCollapsed ? 52 : 58,
                height: isCollapsed ? 52 : 58,
                child: LiquidGlassSurface(
                  tokens: t,
                  isCircle: true,
                  tint: t.accent,
                  child: const Center(
                    child: Icon(
                      CupertinoIcons.plus,
                      color: Color(0xFFFFFFFF),
                      size: 24,
                    ),
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _CupertinoTabCell extends StatelessWidget {
  const _CupertinoTabCell({
    required this.tokens,
    required this.label,
    required this.icon,
    required this.selected,
    required this.compact,
    required this.onTap,
    this.badge = 0,
  });

  final NativeTokens tokens;
  final String label;
  final IconData icon;
  final bool selected;
  final bool compact;
  final VoidCallback onTap;
  final int badge;

  @override
  Widget build(BuildContext context) {
    final t = tokens;
    final fg = selected ? t.accent : t.textSecondary;
    return Expanded(
      child: GestureDetector(
        behavior: HitTestBehavior.opaque,
        onTap: () {
          HapticFeedback.selectionClick();
          onTap();
        },
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: <Widget>[
            Stack(
              clipBehavior: Clip.none,
              children: <Widget>[
                Icon(icon, size: compact ? 18 : 20, color: fg),
                if (badge > 0)
                  Positioned(
                    top: -4,
                    right: -10,
                    child: _TabBadge(tokens: t, count: badge),
                  ),
              ],
            ),
            const SizedBox(height: 2),
            Text(
              label,
              style: TextStyle(
                fontSize: compact ? 9.5 : 10.5,
                fontWeight: selected ? FontWeight.w600 : FontWeight.w500,
                color: fg,
              ),
            ),
          ],
        ),
      ),
    );
  }
}

/// HarmonyOS NEXT `HdsTabs`（`@kit.UIDesignKit` 悬浮胶囊 + `miniBar` 滑动自动收拢）。
///
/// - 在真实 HarmonyOS 宿主机（`defaultTargetPlatform == TargetPlatform.ohos`）上，
///   通过 `OhosView`（`dev.verdor.mobile/harmony_tabs_view`）嵌入式拉起原生 ArkUI `HdsTabs`，
///   并使用 `MethodChannel('dev.verdor.mobile/harmony_tabs')` 双向同步选中下标、待办角标、
///   明暗模式、滚动收拢态（`HdsBarStyle.COLLAPSE / EXPAND`）与半模态避让显隐。
/// - 在非 OHOS 宿主的单测环境，渲染一致的纯 Dart 悬浮胶囊占位以便完整端到端巡检。
class _HarmonyNativeTabDock extends StatefulWidget {
  const _HarmonyNativeTabDock({
    required this.tokens,
    required this.activeTab,
    required this.pendingApprovalCount,
    required this.isCollapsed,
    required this.isVisible,
    required this.onSelectTab,
    this.onCollapsedChanged,
  });

  final NativeTokens tokens;
  final MobileRootTab activeTab;
  final int pendingApprovalCount;
  final bool isCollapsed;
  final bool isVisible;
  final ValueChanged<MobileRootTab> onSelectTab;
  final ValueChanged<bool>? onCollapsedChanged;

  @override
  State<_HarmonyNativeTabDock> createState() => _HarmonyNativeTabDockState();
}

class _HarmonyNativeTabDockState extends State<_HarmonyNativeTabDock> {
  static const String _viewType = 'dev.verdor.mobile/harmony_tabs_view';
  static const MethodChannel _channel =
      MethodChannel('dev.verdor.mobile/harmony_tabs');

  bool get _useOhosPlatformView =>
      defaultTargetPlatform == TargetPlatform.ohos;

  @override
  void initState() {
    super.initState();
    _channel.setMethodCallHandler(_handleNativeCall);
  }

  double _lastBottomInset = -1;

  @override
  void didUpdateWidget(_HarmonyNativeTabDock oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (!_useOhosPlatformView) {
      return;
    }
    final bottomInset = MediaQuery.paddingOf(context).bottom;
    if (oldWidget.activeTab != widget.activeTab ||
        oldWidget.pendingApprovalCount != widget.pendingApprovalCount ||
        oldWidget.tokens.brightness != widget.tokens.brightness ||
        oldWidget.isCollapsed != widget.isCollapsed ||
        oldWidget.isVisible != widget.isVisible ||
        _lastBottomInset != bottomInset) {
      unawaited(_syncStateToNative(bottomInset));
    }
  }

  @override
  void dispose() {
    _channel.setMethodCallHandler(null);
    super.dispose();
  }

  Future<dynamic> _handleNativeCall(MethodCall call) async {
    if (call.method == 'onTabSelected') {
      final idx = call.arguments as int?;
      if (idx != null && idx >= 0 && idx < MobileRootTab.values.length) {
        widget.onSelectTab(MobileRootTab.values[idx]);
      }
      return null;
    }
    if (call.method == 'onCollapsedChanged') {
      final collapsed = call.arguments as bool?;
      if (collapsed != null) {
        widget.onCollapsedChanged?.call(collapsed);
      }
      return null;
    }
    return null;
  }

  Future<void> _syncStateToNative(double bottomInset) async {
    _lastBottomInset = bottomInset;
    try {
      await _channel.invokeMethod<void>('updateState', <String, Object>{
        'selectedIndex': MobileRootTab.values.indexOf(widget.activeTab),
        'pendingCount': widget.pendingApprovalCount,
        'isDark': widget.tokens.brightness == Brightness.dark,
        'collapsed': widget.isCollapsed,
        'visible': widget.isVisible,
        'bottomInset': bottomInset,
      });
    } catch (_) {
      // 测试环境或视图尚未就绪时静默忽略。
    }
  }

  @override
  Widget build(BuildContext context) {
    final t = widget.tokens;
    final bottomInset = MediaQuery.paddingOf(context).bottom;
    if (_useOhosPlatformView) {
      return IgnorePointer(
        key: const ValueKey<String>('dock_harmony_native'),
        ignoring: !widget.isVisible,
        child: Container(
          height: 92 + (bottomInset > 0 ? bottomInset : 12),
          width: double.infinity,
          decoration: BoxDecoration(
            gradient: LinearGradient(
              begin: Alignment.bottomCenter,
              end: Alignment.topCenter,
              colors: <Color>[
                t.canvas.withValues(alpha: 0.90),
                t.canvas.withValues(alpha: 0.50),
                t.canvas.withValues(alpha: 0.0),
              ],
              stops: const <double>[0.0, 0.54, 1.0],
            ),
          ),
          child: OhosView(
            viewType: _viewType,
            hitTestBehavior: PlatformViewHitTestBehavior.opaque,
            creationParamsCodec: const StandardMessageCodec(),
            creationParams: <String, Object>{
              'selectedIndex': MobileRootTab.values.indexOf(widget.activeTab),
              'pendingCount': widget.pendingApprovalCount,
              'isDark': widget.tokens.brightness == Brightness.dark,
              'collapsed': widget.isCollapsed,
              'visible': widget.isVisible,
              'bottomInset': bottomInset,
            },
            onPlatformViewCreated: (_) =>
                unawaited(_syncStateToNative(bottomInset)),
          ),
        ),
      );
    }

    return _HarmonyFallbackCapsuleDock(
      tokens: widget.tokens,
      activeTab: widget.activeTab,
      pendingApprovalCount: widget.pendingApprovalCount,
      isCollapsed: widget.isCollapsed,
      onSelectTab: widget.onSelectTab,
      onExpandFromMiniBar: () => widget.onCollapsedChanged?.call(false),
    );
  }
}

class _HarmonyFallbackCapsuleDock extends StatelessWidget {
  const _HarmonyFallbackCapsuleDock({
    required this.tokens,
    required this.activeTab,
    required this.pendingApprovalCount,
    required this.isCollapsed,
    required this.onSelectTab,
    required this.onExpandFromMiniBar,
  });

  final NativeTokens tokens;
  final MobileRootTab activeTab;
  final int pendingApprovalCount;
  final bool isCollapsed;
  final ValueChanged<MobileRootTab> onSelectTab;
  final VoidCallback onExpandFromMiniBar;

  @override
  Widget build(BuildContext context) {
    final t = tokens;
    final bottomInset = MediaQuery.paddingOf(context).bottom;

    if (isCollapsed) {
      final activeTitle = switch (activeTab) {
        MobileRootTab.sessions => '会话',
        MobileRootTab.todo =>
          pendingApprovalCount > 0 ? '待办 ($pendingApprovalCount)' : '待办',
        MobileRootTab.devices => '设备',
      };
      final activeGlyph = switch (activeTab) {
        MobileRootTab.sessions => _ShellGlyphKind.chat,
        MobileRootTab.todo => _ShellGlyphKind.todo,
        MobileRootTab.devices => _ShellGlyphKind.device,
      };
      return Padding(
        key: const ValueKey<String>('dock_harmony_native'),
        padding: EdgeInsets.only(bottom: bottomInset + 14),
        child: Center(
          child: GestureDetector(
            key: const ValueKey<String>('harmony_minibar_pill'),
            onTap: onExpandFromMiniBar,
            child: LiquidGlassSurface(
              tokens: t,
              borderRadius: 999,
              padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 10),
              child: Row(
                mainAxisSize: MainAxisSize.min,
                children: <Widget>[
                  CustomPaint(
                    size: const Size(18, 18),
                    painter: _ShellGlyphPainter(
                      kind: activeGlyph,
                      color: t.accent,
                      filled: true,
                    ),
                  ),
                  const SizedBox(width: 6),
                  Text(
                    activeTitle,
                    style: TextStyle(
                      fontSize: 12.5,
                      fontWeight: FontWeight.w600,
                      color: t.textPrimary,
                    ),
                  ),
                ],
              ),
            ),
          ),
        ),
      );
    }

    return Padding(
      key: const ValueKey<String>('dock_harmony_native'),
      padding: EdgeInsets.fromLTRB(18, 10, 18, bottomInset + 12),
      child: LiquidGlassSurface(
        tokens: t,
        borderRadius: 999,
        padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 6),
        child: SizedBox(
          height: 52,
          child: Row(
            children: <Widget>[
              _HarmonyFallbackCell(
                tokens: t,
                label: '会话',
                glyph: _ShellGlyphKind.chat,
                selected: activeTab == MobileRootTab.sessions,
                onTap: () => onSelectTab(MobileRootTab.sessions),
              ),
              _HarmonyFallbackCell(
                tokens: t,
                label: '待办',
                glyph: _ShellGlyphKind.todo,
                badge: pendingApprovalCount,
                selected: activeTab == MobileRootTab.todo,
                onTap: () => onSelectTab(MobileRootTab.todo),
              ),
              _HarmonyFallbackCell(
                tokens: t,
                label: '设备',
                glyph: _ShellGlyphKind.device,
                selected: activeTab == MobileRootTab.devices,
                onTap: () => onSelectTab(MobileRootTab.devices),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class _HarmonyFallbackCell extends StatelessWidget {
  const _HarmonyFallbackCell({
    required this.tokens,
    required this.label,
    required this.glyph,
    required this.selected,
    required this.onTap,
    this.badge = 0,
  });

  final NativeTokens tokens;
  final String label;
  final _ShellGlyphKind glyph;
  final bool selected;
  final VoidCallback onTap;
  final int badge;

  @override
  Widget build(BuildContext context) {
    final t = tokens;
    final fg = selected ? t.accent : t.textSecondary;
    return Expanded(
      child: GestureDetector(
        behavior: HitTestBehavior.opaque,
        onTap: onTap,
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: <Widget>[
            Stack(
              clipBehavior: Clip.none,
              children: <Widget>[
                CustomPaint(
                  size: const Size(22, 22),
                  painter: _ShellGlyphPainter(
                    kind: glyph,
                    color: fg,
                    filled: selected,
                  ),
                ),
                if (badge > 0)
                  Positioned(
                    top: -3,
                    right: -9,
                    child: _TabBadge(
                      tokens: t,
                      count: badge,
                      haloColor: t.barSurface,
                    ),
                  ),
              ],
            ),
            const SizedBox(height: 2),
            Text(
              label,
              style: TextStyle(
                fontSize: 10.5,
                fontWeight: selected ? FontWeight.w600 : FontWeight.w500,
                color: fg,
              ),
            ),
          ],
        ),
      ),
    );
  }
}

/// Android Material Design 3 几何策略底栏（纯 `widgets.dart`，零 `material_ui` 依赖）：
/// 保留 MD3 标志性的 `56×30` 选中胶囊与右下角圆角方形悬浮 `+` FAB。
class _AndroidMaterialTabDock extends StatelessWidget {
  const _AndroidMaterialTabDock({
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
    return Column(
      key: const ValueKey<String>('dock_android_material'),
      mainAxisSize: MainAxisSize.min,
      crossAxisAlignment: CrossAxisAlignment.end,
      children: <Widget>[
        Padding(
          padding: const EdgeInsets.only(right: 16, bottom: 14),
          child: Semantics(
            label: '新建对话',
            button: true,
            child: GestureDetector(
              key: const ValueKey<String>('android_fab_new_chat'),
              onTap: onNewChat,
              child: Container(
                width: 56,
                height: 56,
                alignment: Alignment.center,
                decoration: BoxDecoration(
                  color: t.accent,
                  borderRadius: BorderRadius.circular(16),
                  boxShadow: const <BoxShadow>[
                    BoxShadow(
                      color: Color(0x28000000),
                      blurRadius: 14,
                      offset: Offset(0, 6),
                    ),
                  ],
                ),
                child: const CustomPaint(
                  size: Size(22, 22),
                  painter: _ShellGlyphPainter(
                    kind: _ShellGlyphKind.plus,
                    color: Color(0xFFFFFFFF),
                    filled: true,
                  ),
                ),
              ),
            ),
          ),
        ),
        Container(
          padding: EdgeInsets.only(bottom: bottomInset),
          decoration: BoxDecoration(
            color: t.barSurface,
            border: Border(
              top: BorderSide(color: t.hairline, width: 0.5),
            ),
          ),
          child: SizedBox(
            height: 68,
            child: Row(
              children: <Widget>[
                _AndroidTabCell(
                  tokens: t,
                  label: '会话',
                  glyph: _ShellGlyphKind.chat,
                  selected: activeTab == MobileRootTab.sessions,
                  onTap: () => onSelectTab(MobileRootTab.sessions),
                ),
                _AndroidTabCell(
                  tokens: t,
                  label: '待办',
                  glyph: _ShellGlyphKind.todo,
                  badge: pendingApprovalCount,
                  selected: activeTab == MobileRootTab.todo,
                  onTap: () => onSelectTab(MobileRootTab.todo),
                ),
                _AndroidTabCell(
                  tokens: t,
                  label: '设备',
                  glyph: _ShellGlyphKind.device,
                  selected: activeTab == MobileRootTab.devices,
                  onTap: () => onSelectTab(MobileRootTab.devices),
                ),
              ],
            ),
          ),
        ),
      ],
    );
  }
}

class _AndroidTabCell extends StatelessWidget {
  const _AndroidTabCell({
    required this.tokens,
    required this.label,
    required this.glyph,
    required this.selected,
    required this.onTap,
    this.badge = 0,
  });

  final NativeTokens tokens;
  final String label;
  final _ShellGlyphKind glyph;
  final bool selected;
  final VoidCallback onTap;
  final int badge;

  @override
  Widget build(BuildContext context) {
    final t = tokens;
    final fg = selected ? t.androidPillFg : t.textSecondary;
    return Expanded(
      child: GestureDetector(
        behavior: HitTestBehavior.opaque,
        onTap: onTap,
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: <Widget>[
            Stack(
              clipBehavior: Clip.none,
              children: <Widget>[
                AnimatedContainer(
                  duration: const Duration(milliseconds: 180),
                  curve: Curves.easeOutCubic,
                  width: selected ? 56 : 36,
                  height: 30,
                  alignment: Alignment.center,
                  decoration: BoxDecoration(
                    color: selected ? t.androidPillBg : const Color(0x00000000),
                    borderRadius: BorderRadius.circular(999),
                  ),
                  child: CustomPaint(
                    size: const Size(21, 21),
                    painter: _ShellGlyphPainter(
                      kind: glyph,
                      color: fg,
                      filled: selected,
                    ),
                  ),
                ),
                if (badge > 0)
                  Positioned(
                    top: -2,
                    right: 2,
                    child: _TabBadge(tokens: t, count: badge),
                  ),
              ],
            ),
            const SizedBox(height: 4),
            Text(
              label,
              style: TextStyle(
                fontSize: 11.5,
                fontWeight: selected ? FontWeight.w600 : FontWeight.w500,
                color: selected ? t.textPrimary : t.textSecondary,
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _TabBadge extends StatelessWidget {
  const _TabBadge({
    required this.tokens,
    required this.count,
    this.haloColor,
  });

  final NativeTokens tokens;
  final int count;
  final Color? haloColor;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 5, vertical: 1),
      decoration: BoxDecoration(
        color: tokens.amber,
        borderRadius: BorderRadius.circular(999),
        border: haloColor != null
            ? Border.all(color: haloColor!, width: 1.5)
            : null,
      ),
      child: Text(
        '$count',
        style: const TextStyle(
          fontSize: 10,
          fontWeight: FontWeight.w600,
          color: Color(0xFFFFFFFF),
        ),
      ),
    );
  }
}

class _CapsuleNativeToggle extends StatelessWidget {
  const _CapsuleNativeToggle({
    required this.tokens,
    required this.value,
    required this.onChanged,
  });

  final NativeTokens tokens;
  final bool value;
  final ValueChanged<bool> onChanged;

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: () => onChanged(!value),
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 180),
        curve: Curves.easeOutCubic,
        width: 44,
        height: 24,
        padding: const EdgeInsets.all(2),
        decoration: BoxDecoration(
          color: value ? tokens.accent : tokens.surfaceStrong,
          borderRadius: BorderRadius.circular(999),
        ),
        child: AnimatedAlign(
          duration: const Duration(milliseconds: 180),
          curve: Curves.easeOutCubic,
          alignment: value ? Alignment.centerRight : Alignment.centerLeft,
          child: Container(
            width: 20,
            height: 20,
            decoration: const BoxDecoration(
              color: Color(0xFFFFFFFF),
              shape: BoxShape.circle,
            ),
          ),
        ),
      ),
    );
  }
}

enum _ShellGlyphKind { chat, todo, device, plus }

class _ShellGlyphPainter extends CustomPainter {
  const _ShellGlyphPainter({
    required this.kind,
    required this.color,
    required this.filled,
  });

  final _ShellGlyphKind kind;
  final Color color;
  final bool filled;

  @override
  void paint(Canvas canvas, Size size) {
    final w = size.width;
    final h = size.height;
    final stroke = Paint()
      ..color = color
      ..style = PaintingStyle.stroke
      ..strokeWidth = 1.7
      ..strokeCap = StrokeCap.round
      ..strokeJoin = StrokeJoin.round;
    final fill = Paint()
      ..color = color
      ..style = PaintingStyle.fill;

    switch (kind) {
      case _ShellGlyphKind.chat:
        final rect = RRect.fromRectAndRadius(
          Rect.fromLTWH(w * 0.13, h * 0.16, w * 0.74, h * 0.56),
          Radius.circular(w * 0.22),
        );
        final path = Path()
          ..addRRect(rect)
          ..moveTo(w * 0.30, h * 0.72)
          ..lineTo(w * 0.24, h * 0.87)
          ..lineTo(w * 0.45, h * 0.72);
        canvas.drawPath(path, filled ? fill : stroke);
      case _ShellGlyphKind.todo:
        final box = RRect.fromRectAndRadius(
          Rect.fromLTWH(w * 0.14, h * 0.15, w * 0.72, h * 0.70),
          Radius.circular(w * 0.22),
        );
        if (filled) {
          canvas.drawRRect(box, fill);
          final check = Paint()
            ..color = const Color(0xFFFFFFFF)
            ..style = PaintingStyle.stroke
            ..strokeWidth = 2.0
            ..strokeCap = StrokeCap.round
            ..strokeJoin = StrokeJoin.round;
          final p = Path()
            ..moveTo(w * 0.32, h * 0.50)
            ..lineTo(w * 0.45, h * 0.63)
            ..lineTo(w * 0.68, h * 0.38);
          canvas.drawPath(p, check);
        } else {
          canvas.drawRRect(box, stroke);
          final p = Path()
            ..moveTo(w * 0.32, h * 0.50)
            ..lineTo(w * 0.45, h * 0.63)
            ..lineTo(w * 0.68, h * 0.38);
          canvas.drawPath(p, stroke);
        }
      case _ShellGlyphKind.device:
        final screen = RRect.fromRectAndRadius(
          Rect.fromLTWH(w * 0.13, h * 0.19, w * 0.74, h * 0.49),
          Radius.circular(w * 0.15),
        );
        canvas.drawRRect(screen, filled ? fill : stroke);
        canvas.drawLine(
          Offset(w * 0.30, h * 0.82),
          Offset(w * 0.70, h * 0.82),
          stroke,
        );
      case _ShellGlyphKind.plus:
        final p = Paint()
          ..color = color
          ..strokeWidth = 2.0
          ..strokeCap = StrokeCap.round;
        final cx = w / 2;
        final cy = h / 2;
        final len = math.min(w, h) * 0.34;
        canvas.drawLine(Offset(cx - len, cy), Offset(cx + len, cy), p);
        canvas.drawLine(Offset(cx, cy - len), Offset(cx, cy + len), p);
    }
  }

  @override
  bool shouldRepaint(_ShellGlyphPainter oldDelegate) =>
      oldDelegate.kind != kind ||
      oldDelegate.color != color ||
      oldDelegate.filled != filled;
}
