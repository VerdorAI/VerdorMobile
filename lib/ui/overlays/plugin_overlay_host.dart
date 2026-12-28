/// 移动端前景安全区插件悬浮表面槽位（纯 `package:flutter/widgets.dart`，零反向依赖）。
///
/// 依据 `design/0091`、`spec/0013`、`spec/0019` 与 `spec/0020`：
/// - 完整消费 `MediaQuery.paddingOf(context)` 与软键盘 `MediaQuery.viewInsetsOf(context).bottom`，
///   并主动避让底部 `DockedRimTray` 与输入舱高度，绝不遮挡核心交互区；
/// - 支持拖拽期间横向位移 `|dx| >= 4dp` 实时切换序列帧轨道、松手吸附左右屏边；
/// - 轻点触发无头浮层回调，多插件同时开启时长按弹出无头浮层菜单轮换活跃挂件；
/// - 退后台时透传 `paused: true` 令内部 [SduiSpriteSheetRenderer] 零定时器完全停表；
/// - 严守 `lib/ui/` 单向依赖边界，绝不导入 `features/`、`data/`、`transport/`、`platform/` 或 `cupertino_ui`。
library;

import 'dart:math' as math;
import 'dart:ui' as ui;

import 'package:flutter/widgets.dart';
import 'package:verdor_mobile/domain/sdui/plugin_window_models.dart';
import 'package:verdor_mobile/ui/icons/verdor_icons.dart';
import 'package:verdor_mobile/ui/overlays/headless_popover.dart';
import 'package:verdor_mobile/ui/renderers/sdui_sprite_sheet_renderer.dart';
import 'package:verdor_mobile/ui/theme/paper_ink_tokens.dart';

/// 供 [PluginOverlayHost] 渲染的单个插件悬浮表面展示项。
class PluginOverlayEntry {
  /// 构造插件悬浮表面条目。
  const PluginOverlayEntry({
    required this.pluginId,
    required this.windowKey,
    required this.title,
    this.spriteSheet,
    this.image,
    this.summary,
    this.preferredSize = const Size(76, 82),
  });

  /// 所属插件 ID。
  final String pluginId;

  /// 窗口实例键。
  final String windowKey;

  /// 面向用户的悬浮挂件展示名。
  final String title;

  /// 可选声明式序列帧规格。
  final SduiSpriteSheetSpec? spriteSheet;

  /// 可选已解码的图集位图。
  final ui.Image? image;

  /// 可选紧凑脱敏状态摘要（用于角标指示）。
  final PluginWindowSummaryModel? summary;

  /// 建议挂件逻辑尺寸（钳制于 `48..148` dp）。
  final Size preferredSize;

  /// 生成用于识别同插件同窗口的稳定组合键。
  String get compositeKey => '$pluginId::$windowKey';
}

/// 前景安全区可拖拽贴边弹簧悬浮槽位组件。
///
/// 须挂载于全屏 [Stack] 内且祖先树存在 [MediaQuery] 与 [Overlay]。内部托管拖拽位移、
/// 贴边吸附动画控制器与长按多插件轮换菜单，在 `dispose` 时回收全部动画与定时器，
/// 并在应用切入后台时向内部 [SduiSpriteSheetRenderer] 透传暂停信号以实现零耗电停表。
class PluginOverlayHost extends StatefulWidget {
  /// 构造前景安全区插件悬浮表面宿主。
  const PluginOverlayHost({
    super.key,
    required this.tokens,
    required this.entries,
    this.activeIndex = 0,
    this.hostActivity = const HostActivitySnapshot(),
    this.reducedMotion = false,
    this.paused = false,
    this.bottomReservedHeight = 96,
    this.edgeMargin = 12,
    this.onTapOverlay,
    this.onSelectActiveIndex,
    this.onDragDirectionChanged,
    this.onPositionSnapped,
  });

  /// 当前生效双配色四态主题令牌。
  final PaperInkTokens tokens;

  /// 当前已启用且在移动端可见的悬浮插件条目列表。
  final List<PluginOverlayEntry> entries;

  /// 当前激活显示的悬浮条目索引。
  final int activeIndex;

  /// 宿主聚合脱敏 `$host` 活动态快照。
  final HostActivitySnapshot hostActivity;

  /// 是否开启减动效模式。
  final bool reducedMotion;

  /// 是否处于后台暂停态（为 `true` 时立即停止帧动画定时器）。
  final bool paused;

  /// 为底部 `DockedRimTray` 与悬浮输入舱预留的最小避让高度（逻辑像素）。
  final double bottomReservedHeight;

  /// 吸附屏边时距左右安全区内缘的留白距离（逻辑像素）。
  final double edgeMargin;

  /// 轻点悬浮挂件时触发的回调（由上层弹出无头浮层或执行动作）。
  final ValueChanged<PluginOverlayEntry>? onTapOverlay;

  /// 长按轮换多个已开启悬浮插件后的索引回调。
  final ValueChanged<int>? onSelectActiveIndex;

  /// 横向拖拽方向切换回调（`|dx| >= 4dp` 触发左/右切轨，松手复位为 `none`）。
  final ValueChanged<SpriteDragDirection>? onDragDirectionChanged;

  /// 松手吸附屏边后的位置回执（`dockedRight` 与归一化纵坐标 `0..1`）。
  final void Function(bool dockedRight, double normalizedY)? onPositionSnapped;

  @override
  State<PluginOverlayHost> createState() => PluginOverlayHostState();
}

/// [PluginOverlayHost] 公开状态类（便于单测核验安全区钳位、吸附方向与当前坐标）。
class PluginOverlayHostState extends State<PluginOverlayHost>
    with SingleTickerProviderStateMixin {
  late final AnimationController _snapController;
  Animation<Offset>? _snapAnimation;

  Offset? _position;
  bool _dockedRight = true;
  double _normalizedY = 0.72;
  double _dragAccumDx = 0;
  SpriteDragDirection _dragDirection = SpriteDragDirection.none;

  /// 当前悬浮槽位左上角坐标（受安全区、软键盘与底部托盘避让约束）。
  Offset? get currentPosition => _position;

  /// 当前吸附侧是否为右侧屏边。
  bool get isDockedRight => _dockedRight;

  /// 当前拖拽触发的水平切轨方向。
  SpriteDragDirection get dragDirection => _dragDirection;

  @override
  void initState() {
    super.initState();
    _snapController = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 220),
    )..addListener(_handleSnapTick);
  }

  @override
  void dispose() {
    _snapController
      ..removeListener(_handleSnapTick)
      ..dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    if (widget.entries.isEmpty) {
      return const SizedBox.shrink();
    }
    final safeIdx = widget.activeIndex.clamp(0, widget.entries.length - 1);
    final activeEntry = widget.entries[safeIdx];
    final slotWidth = activeEntry.preferredSize.width.clamp(52.0, 148.0);
    final slotHeight = activeEntry.preferredSize.height.clamp(52.0, 148.0);

    final mediaSize = MediaQuery.sizeOf(context);
    final safePad = MediaQuery.paddingOf(context);
    final keyboardInset = MediaQuery.viewInsetsOf(context).bottom;
    final bounds = _computeSafeBounds(
      viewport: mediaSize,
      safePadding: safePad,
      keyboardBottomInset: keyboardInset,
      slotSize: Size(slotWidth, slotHeight),
    );

    final resolvedPos = _resolveClampedPosition(bounds);
    _position = resolvedPos;

    final t = widget.tokens;
    final summary = activeEntry.summary;
    final dotColor = _summaryAccentColor(t, summary);

    return Stack(
      fit: StackFit.expand,
      children: <Widget>[
        Positioned(
          left: resolvedPos.dx,
          top: resolvedPos.dy,
          width: slotWidth,
          height: slotHeight,
          child: GestureDetector(
            key: const ValueKey<String>('plugin_overlay_host_slot'),
            behavior: HitTestBehavior.opaque,
            onTap: () => widget.onTapOverlay?.call(activeEntry),
            onLongPress: widget.entries.length > 1
                ? () => _openRotationMenu(context, safeIdx)
                : null,
            onPanStart: (_) {
              _snapController.stop();
              _dragAccumDx = 0;
              _setDragDirection(SpriteDragDirection.none);
            },
            onPanUpdate: (details) => _handlePanUpdate(
              details: details,
              bounds: bounds,
              entry: activeEntry,
            ),
            onPanEnd: (_) => _handlePanEnd(bounds),
            onPanCancel: () => _handlePanEnd(bounds),
            child: Stack(
              clipBehavior: Clip.none,
              children: <Widget>[
                Container(
                  width: slotWidth,
                  height: slotHeight,
                  padding: const EdgeInsets.all(6),
                  decoration: BoxDecoration(
                    color: t.popoverGlass,
                    borderRadius: BorderRadius.circular(MobileRadii.card),
                    border: Border.all(
                      color: summary != null && summary.isWarning
                          ? t.amberBorder
                          : t.border,
                    ),
                    boxShadow: t.composerShadow,
                  ),
                  child: activeEntry.spriteSheet != null
                      ? SduiSpriteSheetRenderer(
                          key: ValueKey<String>(
                            'overlay_sprite_${activeEntry.compositeKey}',
                          ),
                          spec: activeEntry.spriteSheet!,
                          image: activeEntry.image,
                          tokens: t,
                          hostActivity: widget.hostActivity,
                          dragDirection: _dragDirection,
                          reducedMotion: widget.reducedMotion,
                          paused: widget.paused,
                          width: slotWidth - 12,
                          height: slotHeight - 12,
                        )
                      : _buildCompactBadgeContent(t, activeEntry),
                ),
                if (summary != null)
                  Positioned(
                    key: const ValueKey<String>('plugin_overlay_host_badge'),
                    right: -2,
                    top: -2,
                    child: Container(
                      constraints: const BoxConstraints(
                        minWidth: 16,
                        minHeight: 16,
                      ),
                      padding: const EdgeInsets.symmetric(
                        horizontal: 4,
                        vertical: 1,
                      ),
                      alignment: Alignment.center,
                      decoration: BoxDecoration(
                        color: dotColor,
                        borderRadius: BorderRadius.circular(MobileRadii.pill),
                        border: Border.all(color: t.background, width: 1.5),
                      ),
                      child: Text(
                        summary.badgeCount > 0 ? '${summary.badgeCount}' : '',
                        style: TextStyle(
                          fontSize: 9.5,
                          fontWeight: FontWeight.w700,
                          color: t.primaryForeground,
                        ),
                      ),
                    ),
                  ),
                if (widget.entries.length > 1)
                  Positioned(
                    left: -2,
                    bottom: -2,
                    child: Container(
                      padding: const EdgeInsets.symmetric(
                        horizontal: 5,
                        vertical: 1,
                      ),
                      decoration: BoxDecoration(
                        color: t.card,
                        borderRadius: BorderRadius.circular(MobileRadii.pill),
                        border: Border.all(color: t.border),
                      ),
                      child: Text(
                        '${safeIdx + 1}/${widget.entries.length}',
                        style: TextStyle(
                          fontSize: 9,
                          fontWeight: FontWeight.w600,
                          color: t.mutedForeground,
                        ),
                      ),
                    ),
                  ),
              ],
            ),
          ),
        ),
      ],
    );
  }

  // ==============================
  // 私有安全区钳位、拖拽切轨与贴边吸附
  // ==============================

  Rect _computeSafeBounds({
    required Size viewport,
    required EdgeInsets safePadding,
    required double keyboardBottomInset,
    required Size slotSize,
  }) {
    final minX = safePadding.left + widget.edgeMargin;
    final maxX = math.max(
      minX,
      viewport.width - safePadding.right - widget.edgeMargin - slotSize.width,
    );
    final minY = safePadding.top + 56.0;
    final bottomClearance =
        math.max(safePadding.bottom, keyboardBottomInset) +
        widget.bottomReservedHeight;
    final maxY = math.max(
      minY,
      viewport.height - bottomClearance - slotSize.height,
    );
    return Rect.fromLTRB(minX, minY, maxX, maxY);
  }

  Offset _resolveClampedPosition(Rect bounds) {
    final current = _position;
    if (current == null) {
      final initialX = _dockedRight ? bounds.right : bounds.left;
      final spanY = bounds.bottom - bounds.top;
      final initialY = bounds.top + spanY * _normalizedY.clamp(0.0, 1.0);
      return Offset(initialX, initialY.clamp(bounds.top, bounds.bottom));
    }
    return Offset(
      current.dx.clamp(bounds.left, bounds.right),
      current.dy.clamp(bounds.top, bounds.bottom),
    );
  }

  void _handlePanUpdate({
    required DragUpdateDetails details,
    required Rect bounds,
    required PluginOverlayEntry entry,
  }) {
    final threshold = entry.spriteSheet?.dragOverrideTracks?.thresholdDp ?? 4.0;
    final dx = details.delta.dx;
    if (dx != 0) {
      if ((_dragAccumDx > 0 && dx < 0) || (_dragAccumDx < 0 && dx > 0)) {
        _dragAccumDx = dx;
      } else {
        _dragAccumDx += dx;
      }
      if (_dragAccumDx.abs() >= threshold) {
        _setDragDirection(
          _dragAccumDx < 0
              ? SpriteDragDirection.left
              : SpriteDragDirection.right,
        );
      }
    }

    final current = _position ?? _resolveClampedPosition(bounds);
    final next = Offset(
      (current.dx + details.delta.dx).clamp(bounds.left, bounds.right),
      (current.dy + details.delta.dy).clamp(bounds.top, bounds.bottom),
    );
    setState(() {
      _position = next;
      final spanY = bounds.bottom - bounds.top;
      _normalizedY = spanY > 0
          ? ((next.dy - bounds.top) / spanY).clamp(0.0, 1.0)
          : 0.0;
    });
  }

  void _handlePanEnd(Rect bounds) {
    _dragAccumDx = 0;
    _setDragDirection(SpriteDragDirection.none);
    final current = _position ?? _resolveClampedPosition(bounds);
    final midX = (bounds.left + bounds.right) / 2;
    final snapRight = current.dx >= midX;
    final target = Offset(
      snapRight ? bounds.right : bounds.left,
      current.dy.clamp(bounds.top, bounds.bottom),
    );
    _dockedRight = snapRight;
    final spanY = bounds.bottom - bounds.top;
    _normalizedY = spanY > 0
        ? ((target.dy - bounds.top) / spanY).clamp(0.0, 1.0)
        : 0.0;

    if (widget.reducedMotion) {
      setState(() => _position = target);
      widget.onPositionSnapped?.call(_dockedRight, _normalizedY);
      return;
    }

    _snapAnimation = Tween<Offset>(begin: current, end: target).animate(
      CurvedAnimation(parent: _snapController, curve: Curves.easeOutCubic),
    );
    _snapController.forward(from: 0);
    widget.onPositionSnapped?.call(_dockedRight, _normalizedY);
  }

  void _handleSnapTick() {
    final anim = _snapAnimation;
    if (anim == null || !mounted) {
      return;
    }
    setState(() => _position = anim.value);
  }

  void _setDragDirection(SpriteDragDirection next) {
    if (_dragDirection == next) {
      return;
    }
    setState(() => _dragDirection = next);
    widget.onDragDirectionChanged?.call(next);
  }

  Future<void> _openRotationMenu(BuildContext context, int activeIdx) async {
    final picked = await showAdaptiveContextMenu<int>(
      context: context,
      tokens: widget.tokens,
      headerLabel: '切换前景悬浮扩展',
      actions: <HeadlessMenuAction<int>>[
        for (var i = 0; i < widget.entries.length; i++)
          HeadlessMenuAction<int>(
            value: i,
            label: widget.entries[i].title,
            subtitle: widget.entries[i].summary?.subtitle,
            icon: VerdorIconKind.layers,
            selected: i == activeIdx,
          ),
      ],
    );
    if (picked != null && picked != activeIdx) {
      widget.onSelectActiveIndex?.call(picked);
    }
  }

  Widget _buildCompactBadgeContent(PaperInkTokens t, PluginOverlayEntry entry) {
    return Column(
      mainAxisAlignment: MainAxisAlignment.center,
      children: <Widget>[
        VerdorIcon(VerdorIconKind.sparkles, size: 18, color: t.emphasis),
        const SizedBox(height: 4),
        Text(
          entry.title,
          maxLines: 2,
          textAlign: TextAlign.center,
          overflow: TextOverflow.ellipsis,
          style: TextStyle(
            fontSize: 10.5,
            fontWeight: FontWeight.w600,
            color: t.foreground,
          ),
        ),
      ],
    );
  }

  Color _summaryAccentColor(
    PaperInkTokens t,
    PluginWindowSummaryModel? summary,
  ) {
    return switch (summary?.tone) {
      'amber' => t.amber,
      'destructive' => t.destructive,
      'done' => t.done,
      'primary' => t.primary,
      _ => t.emphasis,
    };
  }
}
