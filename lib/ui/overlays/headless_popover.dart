/// 无头一体式浮层外壳、单层玻璃容器与原生长按上下文菜单原语（纯 `widgets.dart`）。
///
/// 依据 `design/0018`、`design/0057` 与 `design/0083`：
/// - 消除传统厚重页眉与底栏按钮条，采用大圆角柔底浮层承载选型、快切与长按操作；
/// - 抽离公开无状态组件 [HeadlessPopoverShell] 以支撑外观快选浮层在打开期间实时响应主题热切换，
///   避免内外两层容器套娃产生白框残留；
/// - 上下文菜单当前选中态严格消费 [VerdorThemeTokens.emphasis] 与 [VerdorThemeTokens.emphasisSoft]。
library;

import 'dart:ui' show ImageFilter;

import 'package:flutter/widgets.dart';
import 'package:verdor_mobile/ui/icons/verdor_icons.dart';
import 'package:verdor_mobile/ui/theme/paper_ink_tokens.dart';

/// 单条无头浮层或长按上下文菜单项描述。
class HeadlessMenuAction<T> {
  /// 构造菜单项。
  const HeadlessMenuAction({
    required this.value,
    required this.label,
    this.subtitle,
    this.icon,
    this.trailingText,
    this.selected = false,
    this.destructive = false,
  });

  /// 选中后返回值。
  final T value;

  /// 主操作标题。
  final String label;

  /// 可选次级说明。
  final String? subtitle;

  /// 可选前置线性图标。
  final VerdorIconKind? icon;

  /// 可选尾随辅助文本。
  final String? trailingText;

  /// 是否显示当前选中强调勾选态。
  final bool selected;

  /// 是否为高危红操作。
  final bool destructive;
}

/// 单层无头磨砂玻璃浮层外壳原语（供静态弹层与实时换肤弹层复用，零套娃边框）。
class HeadlessPopoverShell extends StatelessWidget {
  /// 构造无头磨砂浮层外壳。
  const HeadlessPopoverShell({
    super.key,
    required this.tokens,
    required this.child,
    this.padding = const EdgeInsets.all(12),
  });

  /// 当前生效的主题令牌。
  final VerdorThemeTokens tokens;

  /// 浮层内部子树。
  final Widget child;

  /// 内部滚动视口内边距（默认 `12dp`）。
  final EdgeInsetsGeometry padding;

  @override
  Widget build(BuildContext context) {
    return DefaultTextStyle(
      style: TextStyle(
        fontSize: 13.5,
        color: tokens.foreground,
        decoration: TextDecoration.none,
      ),
      child: ClipRRect(
        borderRadius: BorderRadius.circular(MobileRadii.float),
        child: BackdropFilter(
          filter: ImageFilter.blur(sigmaX: 20, sigmaY: 20),
          child: Container(
            decoration: BoxDecoration(
              color: tokens.popoverGlass,
              borderRadius: BorderRadius.circular(MobileRadii.float),
              border: Border.all(color: tokens.border),
              boxShadow: tokens.floatShadow,
            ),
            child: SingleChildScrollView(
              padding: padding,
              child: child,
            ),
          ),
        ),
      ),
    );
  }
}

/// 弹出幽篁无头一体式浮层（透明路由 barrier + 响应式 [PaperInkTokens] 动态遮罩与卡片，零旧色残留）。
///
/// 可传入传统 [builder] 或带实时令牌回调的 [themedBuilder]（二者至少提供其一）。
Future<T?> showHeadlessPopover<T>({
  required BuildContext context,
  required PaperInkTokens tokens,
  WidgetBuilder? builder,
  Widget Function(BuildContext dialogContext, PaperInkTokens liveTokens)?
      themedBuilder,
  bool centered = false,
  bool barrierDismissible = true,
}) {
  assert(
    builder != null || themedBuilder != null,
    'builder 与 themedBuilder 须至少提供一项',
  );
  return showGeneralDialog<T>(
    context: context,
    barrierDismissible: barrierDismissible,
    barrierLabel: '关闭浮层',
    barrierColor: const Color(0x00000000),
    transitionDuration: const Duration(milliseconds: 220),
    pageBuilder: (dialogCtx, animation, _) {
      final liveTokens = VerdorThemeScope.maybeOf(
        dialogCtx,
        fallback: tokens,
      );
      final bottomInset = MediaQuery.viewInsetsOf(dialogCtx).bottom;
      final safeBottom = MediaQuery.paddingOf(dialogCtx).bottom;
      final curved = CurvedAnimation(
        parent: animation,
        curve: Curves.easeOutCubic,
      );
      final content = themedBuilder != null
          ? themedBuilder(dialogCtx, liveTokens)
          : builder!(dialogCtx);

      return Stack(
        fit: StackFit.expand,
        children: <Widget>[
          FadeTransition(
            opacity: curved,
            child: GestureDetector(
              key: const ValueKey<String>('headless_popover_scrim'),
              behavior: HitTestBehavior.opaque,
              onTap: barrierDismissible
                  ? () => Navigator.of(dialogCtx).maybePop()
                  : null,
              child: ColoredBox(color: liveTokens.scrim),
            ),
          ),
          Padding(
            padding: EdgeInsets.fromLTRB(
              14,
              MediaQuery.paddingOf(dialogCtx).top + 16,
              14,
              (bottomInset > 0 ? bottomInset : safeBottom) + 14,
            ),
            child: Align(
              alignment: centered ? Alignment.center : Alignment.bottomCenter,
              child: FadeTransition(
                opacity: curved,
                child: SlideTransition(
                  position: Tween<Offset>(
                    begin: centered
                        ? const Offset(0, 0.04)
                        : const Offset(0, 0.12),
                    end: Offset.zero,
                  ).animate(curved),
                  child: ConstrainedBox(
                    constraints: BoxConstraints(
                      maxWidth: 440,
                      maxHeight: MediaQuery.sizeOf(dialogCtx).height * 0.82,
                    ),
                    child: HeadlessPopoverShell(
                      tokens: liveTokens,
                      child: content,
                    ),
                  ),
                ),
              ),
            ),
          ),
        ],
      );
    },
  );
}

/// 弹出标准无头选项列表 / 长按原生上下文菜单。
Future<T?> showAdaptiveContextMenu<T>({
  required BuildContext context,
  required PaperInkTokens tokens,
  String? headerLabel,
  required List<HeadlessMenuAction<T>> actions,
}) {
  return showHeadlessPopover<T>(
    context: context,
    tokens: tokens,
    themedBuilder: (ctx, liveTokens) => Column(
      mainAxisSize: MainAxisSize.min,
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: <Widget>[
        if (headerLabel != null && headerLabel.isNotEmpty)
          Padding(
            padding: const EdgeInsets.fromLTRB(10, 4, 10, 8),
            child: Text(
              headerLabel,
              style: TextStyle(
                fontSize: 11.5,
                fontWeight: FontWeight.w600,
                color: liveTokens.mutedForeground,
              ),
            ),
          ),
        for (final action in actions)
          GestureDetector(
            behavior: HitTestBehavior.opaque,
            onTap: () => Navigator.of(ctx).pop(action.value),
            child: Container(
              padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 10),
              decoration: BoxDecoration(
                color: action.selected ? liveTokens.emphasisSoft : null,
                borderRadius: BorderRadius.circular(MobileRadii.ctrl),
              ),
              child: Row(
                children: <Widget>[
                  if (action.icon != null) ...<Widget>[
                    VerdorIcon(
                      action.icon!,
                      size: 16,
                      color: action.destructive
                          ? liveTokens.destructive
                          : (action.selected
                                ? liveTokens.emphasis
                                : liveTokens.mutedForeground),
                    ),
                    const SizedBox(width: 10),
                  ],
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: <Widget>[
                        Text(
                          action.label,
                          style: TextStyle(
                            fontSize: 13.5,
                            fontWeight: action.selected
                                ? FontWeight.w600
                                : FontWeight.w500,
                            color: action.destructive
                                ? liveTokens.destructive
                                : (action.selected
                                      ? liveTokens.emphasis
                                      : liveTokens.foreground),
                          ),
                        ),
                        if (action.subtitle != null &&
                            action.subtitle!.isNotEmpty)
                          Padding(
                            padding: const EdgeInsets.only(top: 2),
                            child: Text(
                              action.subtitle!,
                              style: TextStyle(
                                fontSize: 11.5,
                                color: liveTokens.mutedForeground,
                              ),
                            ),
                          ),
                      ],
                    ),
                  ),
                  if (action.trailingText != null)
                    Padding(
                      padding: const EdgeInsets.only(left: 8),
                      child: Text(
                        action.trailingText!,
                        style: TextStyle(
                          fontSize: 11.5,
                          color: liveTokens.mutedForeground,
                        ),
                      ),
                    ),
                  if (action.selected)
                    Padding(
                      padding: const EdgeInsets.only(left: 8),
                      child: VerdorIcon(
                        VerdorIconKind.check,
                        size: 15,
                        color: liveTokens.emphasis,
                      ),
                    ),
                ],
              ),
            ),
          ),
      ],
    ),
  );
}
