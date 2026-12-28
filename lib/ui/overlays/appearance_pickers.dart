/// 移动端主题模式三图卡、双配色方案双图卡与长按外观快选无头面板原语（纯 `widgets.dart`）。
///
/// 依据 `design/0083`、`design/0018`、`design/0057`（视觉画布与对角斜切工艺对齐桌面端
/// `design/0045`）以及 `spec/0007`、`spec/0013`、`spec/0018`：
/// - 保持零业务状态容器（`features/*`）耦合，完全通过显式值与回调驱动，供设置页与底栏长按浮层共享；
/// - 全部微缩画布 100% 实时采样 [VerdorThemeTokens.of] 四态真实令牌（零硬编码旧墨绿 Hex）；
/// - 选中外框（`1.5dp`）与文字消费 [VerdorThemeTokens.emphasis]，右上角圆形勾选角标消费实心
///   [VerdorThemeTokens.primary] + [VerdorThemeTokens.primaryForeground]。
library;

import 'package:flutter/services.dart' show HapticFeedback;
import 'package:flutter/widgets.dart';
import 'package:verdor_mobile/domain/workspace/mobile_domain_models.dart';
import 'package:verdor_mobile/ui/icons/verdor_icons.dart';
import 'package:verdor_mobile/ui/overlays/headless_popover.dart';
import 'package:verdor_mobile/ui/theme/paper_ink_tokens.dart';

/// 三列微缩界面主题选择卡（`浅色` / `深色` / `跟随系统` 对角斜切双拼）。
class MobileThemePickerGrid extends StatelessWidget {
  /// 构造界面主题三图卡选择器。
  const MobileThemePickerGrid({
    super.key,
    required this.tokens,
    required this.value,
    required this.colorPalette,
    required this.onChanged,
  });

  /// 当前宿主生效的主题令牌。
  final VerdorThemeTokens tokens;

  /// 当前选中的三档主题偏好。
  final ThemePreference value;

  /// 当前选中的配色方案（三张缩略图跟随该配色实时染色）。
  final ColorPalette colorPalette;

  /// 切换主题偏好回调。
  final ValueChanged<ThemePreference> onChanged;

  static const List<(ThemePreference, String)> _items =
      <(ThemePreference, String)>[
        (ThemePreference.light, '浅色'),
        (ThemePreference.dark, '深色'),
        (ThemePreference.system, '跟随系统'),
      ];

  @override
  Widget build(BuildContext context) {
    final t = tokens;
    final lightSample = VerdorThemeTokens.of(
      palette: colorPalette,
      brightness: Brightness.light,
    );
    final darkSample = VerdorThemeTokens.of(
      palette: colorPalette,
      brightness: Brightness.dark,
    );

    return Row(
      children: List<Widget>.generate(_items.length, (index) {
        final (pref, label) = _items[index];
        final active = value == pref;
        return Expanded(
          child: Padding(
            padding: EdgeInsets.only(right: index == _items.length - 1 ? 0 : 8),
            child: Semantics(
              button: true,
              selected: active,
              label: '界面主题：$label',
              child: GestureDetector(
                key: ValueKey<String>('theme_card_${pref.name}'),
                behavior: HitTestBehavior.opaque,
                onTap: () {
                  HapticFeedback.selectionClick();
                  onChanged(pref);
                },
                child: Container(
                  padding: const EdgeInsets.all(7),
                  decoration: BoxDecoration(
                    color: active ? t.emphasisSoft : t.sidebar,
                    borderRadius: BorderRadius.circular(MobileRadii.ctrl),
                    border: Border.all(
                      color: active ? t.emphasis : t.border,
                      width: active ? 1.5 : 1,
                    ),
                  ),
                  child: Column(
                    children: <Widget>[
                      Stack(
                        children: <Widget>[
                          SizedBox(
                            height: 46,
                            width: double.infinity,
                            child: pref == ThemePreference.system
                                ? _buildSystemSplitCanvas(
                                    lightSample: lightSample,
                                    darkSample: darkSample,
                                  )
                                : _MiniPhoneThemeCanvas(
                                    sample: pref == ThemePreference.dark
                                        ? darkSample
                                        : lightSample,
                                  ),
                          ),
                          if (active)
                            Positioned(
                              top: 4,
                              right: 4,
                              child: _ActiveCheckBadge(tokens: t),
                            ),
                        ],
                      ),
                      const SizedBox(height: 6),
                      Text(
                        label,
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
                        style: TextStyle(
                          fontSize: 12,
                          fontWeight: active
                              ? FontWeight.w600
                              : FontWeight.w500,
                          color: active ? t.emphasis : t.foreground,
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            ),
          ),
        );
      }),
    );
  }

  Widget _buildSystemSplitCanvas({
    required VerdorThemeTokens lightSample,
    required VerdorThemeTokens darkSample,
  }) {
    return ClipRRect(
      borderRadius: BorderRadius.circular(8),
      child: Stack(
        fit: StackFit.expand,
        children: <Widget>[
          _MiniPhoneThemeCanvas(sample: lightSample),
          ClipPath(
            clipper: const _DiagonalThemeSplitClipper(),
            child: _MiniPhoneThemeCanvas(sample: darkSample),
          ),
        ],
      ),
    );
  }
}

/// 双列微缩配色方案选择卡（`琴漆朱批` 默认 / `月下竹影`）。
class MobilePalettePickerGrid extends StatelessWidget {
  /// 构造双配色方案选择卡。
  const MobilePalettePickerGrid({
    super.key,
    required this.tokens,
    required this.value,
    required this.effectiveBrightness,
    required this.onChanged,
    this.compact = false,
  });

  /// 当前宿主生效的主题令牌。
  final VerdorThemeTokens tokens;

  /// 当前选中的配色方案。
  final ColorPalette value;

  /// 当前实际生效的明暗基调（两张配色缩略图均按该基调实时预览）。
  final Brightness effectiveBrightness;

  /// 切换配色方案回调。
  final ValueChanged<ColorPalette> onChanged;

  /// 是否使用紧凑高度（供底栏长按快选浮层复用）。
  final bool compact;

  static const List<(ColorPalette, String, String)> _items =
      <(ColorPalette, String, String)>[
        (ColorPalette.qinqi, '琴漆朱批', '素笺浓墨 · 一方朱批'),
        (ColorPalette.moon, '月下竹影', '月白清冷 · 夜黛竹黄'),
      ];

  @override
  Widget build(BuildContext context) {
    final t = tokens;
    final swatchHeight = compact ? 40.0 : 50.0;

    return Row(
      children: List<Widget>.generate(_items.length, (index) {
        final (palette, title, subtitle) = _items[index];
        final active = value == palette;
        final sample = VerdorThemeTokens.of(
          palette: palette,
          brightness: effectiveBrightness,
        );
        return Expanded(
          child: Padding(
            padding: EdgeInsets.only(
              right: index == _items.length - 1 ? 0 : 10,
            ),
            child: Semantics(
              button: true,
              selected: active,
              label: '配色：$title，$subtitle',
              child: GestureDetector(
                key: ValueKey<String>('palette_card_${palette.name}'),
                behavior: HitTestBehavior.opaque,
                onTap: () {
                  HapticFeedback.selectionClick();
                  onChanged(palette);
                },
                child: Container(
                  padding: EdgeInsets.all(compact ? 7 : 8),
                  decoration: BoxDecoration(
                    color: active ? t.emphasisSoft : t.sidebar,
                    borderRadius: BorderRadius.circular(MobileRadii.ctrl),
                    border: Border.all(
                      color: active ? t.emphasis : t.border,
                      width: active ? 1.5 : 1,
                    ),
                  ),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.center,
                    children: <Widget>[
                      Stack(
                        children: <Widget>[
                          SizedBox(
                            height: swatchHeight,
                            width: double.infinity,
                            child: _MiniPhoneThemeCanvas(sample: sample),
                          ),
                          if (active)
                            Positioned(
                              top: 4,
                              right: 4,
                              child: _ActiveCheckBadge(tokens: t),
                            ),
                        ],
                      ),
                      const SizedBox(height: 6),
                      Text(
                        title,
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
                        style: TextStyle(
                          fontSize: 12.5,
                          fontWeight: active
                              ? FontWeight.w600
                              : FontWeight.w500,
                          color: active ? t.emphasis : t.foreground,
                        ),
                      ),
                      const SizedBox(height: 2),
                      Text(
                        subtitle,
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
                        style: TextStyle(
                          fontSize: 11,
                          color: t.mutedForeground,
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            ),
          ),
        );
      }),
    );
  }
}

/// 底栏长按呼出的无头外观快选面板（三段明暗胶囊分段器 + 紧凑双配色预览卡）。
class MobileAppearanceQuickPanel extends StatelessWidget {
  /// 构造无头外观快选面板。
  const MobileAppearanceQuickPanel({
    super.key,
    required this.tokens,
    required this.themePreference,
    required this.colorPalette,
    required this.onThemeChanged,
    required this.onPaletteChanged,
  });

  /// 当前生效主题令牌。
  final VerdorThemeTokens tokens;

  /// 当前三档明暗偏好。
  final ThemePreference themePreference;

  /// 当前双配色偏好。
  final ColorPalette colorPalette;

  /// 切换三档明暗回调（保持浮层不关闭以支持现场对比）。
  final ValueChanged<ThemePreference> onThemeChanged;

  /// 切换配色方案回调（保持浮层不关闭以支持现场对比）。
  final ValueChanged<ColorPalette> onPaletteChanged;

  static const List<(ThemePreference, String)> _modes =
      <(ThemePreference, String)>[
        (ThemePreference.light, '浅色'),
        (ThemePreference.dark, '深色'),
        (ThemePreference.system, '跟随系统'),
      ];

  @override
  Widget build(BuildContext context) {
    final t = tokens;
    return Column(
      mainAxisSize: MainAxisSize.min,
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: <Widget>[
        Padding(
          padding: const EdgeInsets.fromLTRB(4, 2, 4, 8),
          child: Text(
            '外观与配色',
            style: TextStyle(
              fontSize: 12,
              fontWeight: FontWeight.w600,
              color: t.mutedForeground,
            ),
          ),
        ),
        Container(
          padding: const EdgeInsets.all(3),
          decoration: BoxDecoration(
            color: t.segTrack,
            borderRadius: BorderRadius.circular(MobileRadii.ctrl),
          ),
          child: Row(
            children: _modes
                .map((entry) {
                  final (pref, label) = entry;
                  final active = themePreference == pref;
                  return Expanded(
                    child: Semantics(
                      button: true,
                      selected: active,
                      label: '切换为$label',
                      child: GestureDetector(
                        key: ValueKey<String>('quick_theme_${pref.name}'),
                        behavior: HitTestBehavior.opaque,
                        onTap: () {
                          HapticFeedback.selectionClick();
                          onThemeChanged(pref);
                        },
                        child: Container(
                          height: 31,
                          alignment: Alignment.center,
                          decoration: BoxDecoration(
                            color: active
                                ? t.segThumb
                                : const Color(0x00000000),
                            borderRadius: BorderRadius.circular(
                              MobileRadii.ctrl - 2,
                            ),
                          ),
                          child: Text(
                            label,
                            style: TextStyle(
                              fontSize: 12,
                              fontWeight: active
                                  ? FontWeight.w600
                                  : FontWeight.w500,
                              color: active ? t.emphasis : t.mutedForeground,
                            ),
                          ),
                        ),
                      ),
                    ),
                  );
                })
                .toList(growable: false),
          ),
        ),
        const SizedBox(height: 10),
        MobilePalettePickerGrid(
          tokens: t,
          value: colorPalette,
          effectiveBrightness: t.brightness,
          onChanged: onPaletteChanged,
          compact: true,
        ),
      ],
    );
  }
}

/// 弹出底栏长按触发的无头外观快选浮层（透明路由 barrier + 实时响应 [PaperInkTokens] 动态遮罩与单层 [HeadlessPopoverShell]）。
Future<void> showAppearanceQuickPopover({
  required BuildContext context,
  PaperInkTokens initialTokens = VerdorThemeTokens.qinqiLight,
  required Widget Function(
    BuildContext dialogContext,
    Widget Function({required PaperInkTokens liveTokens, required Widget child})
    buildLiveModal,
  )
  builder,
}) {
  return showGeneralDialog<void>(
    context: context,
    barrierDismissible: true,
    barrierLabel: '关闭外观切换浮层',
    barrierColor: const Color(0x00000000),
    transitionDuration: const Duration(milliseconds: 220),
    pageBuilder: (dialogCtx, animation, _) {
      final curved = CurvedAnimation(
        parent: animation,
        curve: Curves.easeOutCubic,
      );
      return builder(dialogCtx, ({
        required PaperInkTokens liveTokens,
        required Widget child,
      }) {
        final resolved = VerdorThemeScope.maybeOf(
          dialogCtx,
          fallback: liveTokens,
        );
        // 若宿主由外部状态流直接传入最新 liveTokens，优先采用宿主实时令牌以兼容无根作用域单测。
        final effectiveTokens = liveTokens != initialTokens
            ? liveTokens
            : resolved;
        final bottomInset = MediaQuery.viewInsetsOf(dialogCtx).bottom;
        final safeBottom = MediaQuery.paddingOf(dialogCtx).bottom;
        return Stack(
          fit: StackFit.expand,
          children: <Widget>[
            FadeTransition(
              opacity: curved,
              child: GestureDetector(
                key: const ValueKey<String>('appearance_quick_popover_scrim'),
                behavior: HitTestBehavior.opaque,
                onTap: () => Navigator.of(dialogCtx).maybePop(),
                child: ColoredBox(color: effectiveTokens.scrim),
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
                alignment: Alignment.bottomCenter,
                child: FadeTransition(
                  opacity: curved,
                  child: SlideTransition(
                    position: Tween<Offset>(
                      begin: const Offset(0, 0.12),
                      end: Offset.zero,
                    ).animate(curved),
                    child: ConstrainedBox(
                      constraints: BoxConstraints(
                        maxWidth: 440,
                        maxHeight: MediaQuery.sizeOf(dialogCtx).height * 0.82,
                      ),
                      child: HeadlessPopoverShell(
                        tokens: effectiveTokens,
                        child: child,
                      ),
                    ),
                  ),
                ),
              ),
            ),
          ],
        );
      });
    },
  );
}

// ==============================
// 私有微缩手机画布、斜切裁剪与角标辅助组件
// ==============================

class _MiniPhoneThemeCanvas extends StatelessWidget {
  const _MiniPhoneThemeCanvas({required this.sample});

  final VerdorThemeTokens sample; // 当前预览图卡对应的单态真实色板采样。

  @override
  Widget build(BuildContext context) {
    final s = sample;
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 6, vertical: 5),
      decoration: BoxDecoration(
        color: s.background,
        borderRadius: BorderRadius.circular(8),
        border: Border.all(color: s.border),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: <Widget>[
          // 顶栏：主色动作点 + 标题占位线
          Row(
            children: <Widget>[
              Container(
                width: 5.5,
                height: 5.5,
                decoration: BoxDecoration(
                  color: s.primary,
                  shape: BoxShape.circle,
                ),
              ),
              const SizedBox(width: 4),
              Expanded(
                child: Container(
                  height: 3.5,
                  decoration: BoxDecoration(
                    color: s.border,
                    borderRadius: BorderRadius.circular(2),
                  ),
                ),
              ),
            ],
          ),
          // 中部：带 emphasis 书脊与 emphasisSoft 浅底的选中会话微缩条
          Container(
            height: 10,
            padding: const EdgeInsets.symmetric(horizontal: 3, vertical: 2),
            decoration: BoxDecoration(
              color: s.emphasisSoft,
              borderRadius: BorderRadius.circular(3),
            ),
            child: Row(
              children: <Widget>[
                Container(
                  width: 2,
                  decoration: BoxDecoration(
                    color: s.emphasis,
                    borderRadius: BorderRadius.circular(2),
                  ),
                ),
                const SizedBox(width: 3),
                Expanded(
                  child: Align(
                    alignment: Alignment.centerLeft,
                    child: FractionallySizedBox(
                      widthFactor: 0.62,
                      child: Container(
                        height: 3,
                        decoration: BoxDecoration(
                          color: s.emphasis,
                          borderRadius: BorderRadius.circular(1.5),
                        ),
                      ),
                    ),
                  ),
                ),
              ],
            ),
          ),
          // 底部：悬浮输入舱微缩卡片 + 副色（朱批 / 竹黄）小印记
          Container(
            height: 10,
            padding: const EdgeInsets.symmetric(horizontal: 4),
            decoration: BoxDecoration(
              color: s.card,
              borderRadius: BorderRadius.circular(4),
              border: Border.all(color: s.border),
            ),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: <Widget>[
                Container(
                  width: 14,
                  height: 2.5,
                  decoration: BoxDecoration(
                    color: s.mutedForeground.withValues(alpha: 0.45),
                    borderRadius: BorderRadius.circular(1.5),
                  ),
                ),
                Container(
                  width: 4.5,
                  height: 4.5,
                  decoration: BoxDecoration(
                    color: s.lapis,
                    shape: BoxShape.circle,
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

// 1:1 对齐桌面端 VisualPickerCards.tsx 的 polygon(100% 0, 100% 100%, 28% 100%, 62% 0) 对角斜切。
class _DiagonalThemeSplitClipper extends CustomClipper<Path> {
  const _DiagonalThemeSplitClipper();

  @override
  Path getClip(Size size) {
    return Path()
      ..moveTo(size.width * 0.62, 0)
      ..lineTo(size.width, 0)
      ..lineTo(size.width, size.height)
      ..lineTo(size.width * 0.28, size.height)
      ..close();
  }

  @override
  bool shouldReclip(covariant _DiagonalThemeSplitClipper oldClipper) => false;
}

class _ActiveCheckBadge extends StatelessWidget {
  const _ActiveCheckBadge({required this.tokens});

  final VerdorThemeTokens tokens; // 当前宿主主题令牌（提供 primary 徽标底色与前景色）。

  @override
  Widget build(BuildContext context) {
    return Container(
      width: 16,
      height: 16,
      alignment: Alignment.center,
      decoration: BoxDecoration(color: tokens.primary, shape: BoxShape.circle),
      child: VerdorIcon(
        VerdorIconKind.check,
        size: 10,
        color: tokens.primaryForeground,
      ),
    );
  }
}
