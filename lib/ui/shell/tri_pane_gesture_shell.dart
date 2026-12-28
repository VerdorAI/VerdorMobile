/// 桌面同构三栏水平手势物理壳层（左翼抽屉 ⇄ 中屏舞台 ⇄ 右翼 100% 全屏铺满工作区）。
///
/// 依据 `design/0018`、`spec/0015` 与 `spec/0020`：
/// - 手机窄屏（`< 600dp`）：采用单轴连续手势空间：
///   - 左翼 `326dp` 幽篁侧栏抽屉：右侧圆角 `28dp`，中屏向右轻退 `+24dp` 并微缩 `0.965` 附柔暗遮罩；
///   - 右翼全屏工作区：**严格 `100%` 全屏铺满视口**（零圆角、零边框、零阴影、零左侧露边、零视觉把手），
///     平推入场时中屏仅作 `-0.28×` 水平视差退让且零缩放、零圆角；右翼最左缘隐藏 `22dp` 透明返回热区，
///     确保与内部横向滚动 Diff / 代码块 / 终端零手势冲突；
/// - 宽屏折叠屏 / 平板（`>= 600dp` / `>= 840dp`）：自动展开常驻多栏并避让物理折痕 `DisplayFeature`；
/// - 集成 `PopScope` 支持 Android 15/16 Predictive Back 与 `MotionPreference.reduced` 精简过渡。
library;

import 'dart:ui' show DisplayFeatureType;

import 'package:flutter/widgets.dart';
import 'package:verdor_mobile/core/config/app_config.dart';
import 'package:verdor_mobile/domain/workspace/mobile_domain_models.dart';
import 'package:verdor_mobile/ui/theme/paper_ink_tokens.dart';

/// 三栏手势空间当前吸附位置。
enum TriPanePosition {
  /// 展开左翼幽篁侧栏抽屉。
  left,

  /// 停靠中屏主舞台（欢迎舞台 / 沉浸对话）。
  center,

  /// 展开右翼 `100%` 全屏铺满工作区。
  right,
}

/// 三栏手势物理数学计算工具（纯确定性函数，便于毫秒级单元测试校验）。
abstract final class TriPaneLayoutMath {
  /// 左翼幽篁侧栏抽屉固定逻辑宽度（`326dp`）。
  static const double drawerWidth = 326;

  /// 左翼抽屉展开时中屏向右偏移量（`24dp`）。
  static const double leftCenterShift = 24;

  /// 左翼抽屉展开时中屏景深微缩系数（`0.965`）。
  static const double leftCenterScale = 0.965;

  /// 右翼全屏工作区入场时中屏水平视差系数（`-0.28×`）。
  static const double rightCenterParallaxFactor = -0.28;

  /// 右翼全屏工作区最左缘透明返回滑动热区宽度（`22dp`）。
  static const double rightEdgeBackHotspotWidth = 22;

  /// 进度阈值：超出此位移比例即吸附至目标翼。
  static const double snapThreshold = 0.28;

  /// 轻扫速度阈值（逻辑像素/秒）：超过即顺势惯性吸附。
  static const double flingVelocityThreshold = 420;

  /// 将语义位置映射为归一化进度（`left=-1.0`, `center=0.0`, `right=1.0`）。
  static double progressForPosition(TriPanePosition position) {
    return switch (position) {
      TriPanePosition.left => -1.0,
      TriPanePosition.center => 0.0,
      TriPanePosition.right => 1.0,
    };
  }

  /// 根据松手时的归一化进度 [progress] 与水平速度 [velocityPxPerSec] 计算最终吸附位置。
  ///
  /// 约定：向右滑动 [velocityPxPerSec] > 0（进度减小趋向 `left`）；
  /// 向左滑动 [velocityPxPerSec] < 0（进度增大趋向 `right`）。
  static TriPanePosition resolveSnapPosition({
    required double progress,
    required double velocityPxPerSec,
    required TriPanePosition startPosition,
    bool enableRightPane = true,
  }) {
    final maxProgress = enableRightPane ? 1.0 : 0.0;
    final clamped = progress.clamp(-1.0, maxProgress);

    if (velocityPxPerSec.abs() >= flingVelocityThreshold) {
      if (velocityPxPerSec > 0) {
        // 向右甩动：从右翼退回中屏，或从中屏打开左翼
        if (startPosition == TriPanePosition.right || clamped > 0.05) {
          return TriPanePosition.center;
        }
        return TriPanePosition.left;
      } else {
        // 向左甩动：从左翼收起回中屏，或从中屏推进右翼全屏工作区
        if (startPosition == TriPanePosition.left || clamped < -0.05) {
          return TriPanePosition.center;
        }
        return enableRightPane ? TriPanePosition.right : TriPanePosition.center;
      }
    }

    if (clamped <= -snapThreshold) {
      return TriPanePosition.left;
    }
    if (enableRightPane && clamped >= snapThreshold) {
      return TriPanePosition.right;
    }
    return TriPanePosition.center;
  }

  /// 计算中屏水平平移量（左翼展开向右移 `+24dp`，右翼推入向左视差 `-0.28×width`）。
  static double computeCenterTranslateX({
    required double progress,
    required double viewportWidth,
  }) {
    if (progress < 0) {
      return (-progress).clamp(0.0, 1.0) * leftCenterShift;
    }
    return progress.clamp(0.0, 1.0) * viewportWidth * rightCenterParallaxFactor;
  }

  /// 计算中屏缩放比例（左翼展开微缩至 `0.965`；右翼全屏推入**严格恒为 `1.0` 零缩放**）。
  static double computeCenterScale(double progress) {
    if (progress < 0) {
      final t = (-progress).clamp(0.0, 1.0);
      return 1.0 - t * (1.0 - leftCenterScale);
    }
    return 1.0;
  }

  /// 计算中屏圆角半径（左翼展开时柔化圆角；右翼全屏推入**严格恒为 `0.0` 零圆角**）。
  static double computeCenterBorderRadius(double progress) {
    if (progress < 0) {
      return (-progress).clamp(0.0, 1.0) * 18.0;
    }
    return 0.0;
  }

  /// 计算左翼抽屉水平位移（`-326dp` → `0dp`）。
  static double computeLeftDrawerTranslateX(double progress) {
    final openFactor = (-progress).clamp(0.0, 1.0);
    return -drawerWidth * (1.0 - openFactor);
  }

  /// 计算右翼 `100%` 全屏工作区水平位移（`viewportWidth` → `0dp`）。
  static double computeRightPaneTranslateX({
    required double progress,
    required double viewportWidth,
  }) {
    final openFactor = progress.clamp(0.0, 1.0);
    return viewportWidth * (1.0 - openFactor);
  }
}

/// 桌面同构三栏水平手势物理壳层组件。
///
/// 必须放置在具有明确有限宽高的父级容器（如全屏根路由页）中，并依赖祖先
/// [MediaQuery] 读取屏幕宽度与物理折痕 [DisplayFeatureType]。内部在 `initState`
/// 创建单轴 [AnimationController] 并在 `dispose` 自动释放；外部受控参数 [position]
/// 或 [enableRightPane] 在 `didUpdateWidget` 变化时自动按 [motionPreference] 平滑吸附，
/// 同时集成 [PopScope] 处理 Android Predictive Back 返回收敛。
class TriPaneGestureShell extends StatefulWidget {
  /// 构造三栏水平手势壳层。
  const TriPaneGestureShell({
    super.key,
    required this.tokens,
    required this.position,
    required this.onPositionChanged,
    required this.leftPane,
    required this.centerPane,
    required this.rightPane,
    this.motionPreference = MotionPreference.standard,
    this.enableRightPane = true,
  });

  /// 当前生效的双配色四态主题令牌。
  final PaperInkTokens tokens;

  /// 当前受控的三栏位置。
  final TriPanePosition position;

  /// 三栏吸附位置变化回调。
  final ValueChanged<TriPanePosition> onPositionChanged;

  /// 左翼幽篁侧栏抽屉子树。
  final Widget leftPane;

  /// 中屏主舞台子树（欢迎舞台或沉浸对话）。
  final Widget centerPane;

  /// 右翼 `100%` 全屏铺满工作区子树。
  final Widget rightPane;

  /// 动效档位偏好（标准灵动 / 精简克制）。
  final MotionPreference motionPreference;

  /// 是否允许左滑推进右翼全屏工作区。
  final bool enableRightPane;

  @override
  State<TriPaneGestureShell> createState() => _TriPaneGestureShellState();
}

class _TriPaneGestureShellState extends State<TriPaneGestureShell>
    with SingleTickerProviderStateMixin {
  late final AnimationController _controller;
  TriPanePosition _dragStartPosition = TriPanePosition.center;
  bool _draggingFromRightEdge = false;

  @override
  void initState() {
    super.initState();
    _controller = AnimationController(
      vsync: this,
      lowerBound: -1.0,
      upperBound: 1.0,
      value: TriPaneLayoutMath.progressForPosition(widget.position),
    );
  }

  @override
  void didUpdateWidget(covariant TriPaneGestureShell oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (oldWidget.position != widget.position) {
      _animateTo(widget.position);
    }
    if (!widget.enableRightPane && _controller.value > 0) {
      _animateTo(TriPanePosition.center);
    }
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  void _animateTo(TriPanePosition target) {
    final targetValue = TriPaneLayoutMath.progressForPosition(
      (!widget.enableRightPane && target == TriPanePosition.right)
          ? TriPanePosition.center
          : target,
    );
    final duration = PaperInkTokens.motionDuration(
      260,
      widget.motionPreference,
    );
    _controller.animateTo(
      targetValue,
      duration: duration,
      curve: widget.motionPreference == MotionPreference.reduced
          ? Curves.easeOut
          : Curves.easeOutCubic,
    );
  }

  void _handleDragStart(
    DragStartDetails details, {
    bool fromRightEdge = false,
  }) {
    _controller.stop();
    _draggingFromRightEdge = fromRightEdge;
    if (_controller.value <= -0.5) {
      _dragStartPosition = TriPanePosition.left;
    } else if (_controller.value >= 0.5) {
      _dragStartPosition = TriPanePosition.right;
    } else {
      _dragStartPosition = TriPanePosition.center;
    }
  }

  void _handleDragUpdate(DragUpdateDetails details, double viewportWidth) {
    final dx = details.delta.dx;
    if (dx == 0) {
      return;
    }
    final maxProgress = widget.enableRightPane ? 1.0 : 0.0;
    final denominator = _controller.value < 0
        ? TriPaneLayoutMath.drawerWidth
        : viewportWidth;
    final deltaProgress = -dx / denominator;
    var next = (_controller.value + deltaProgress).clamp(-1.0, maxProgress);
    if (_draggingFromRightEdge && next < 0) {
      next = 0;
    }
    _controller.value = next;
  }

  void _handleDragEnd(DragEndDetails details) {
    final vx = details.velocity.pixelsPerSecond.dx;
    final target = TriPaneLayoutMath.resolveSnapPosition(
      progress: _controller.value,
      velocityPxPerSec: vx,
      startPosition: _dragStartPosition,
      enableRightPane: widget.enableRightPane,
    );
    _draggingFromRightEdge = false;
    _animateTo(target);
    if (target != widget.position) {
      widget.onPositionChanged(target);
    }
  }

  @override
  Widget build(BuildContext context) {
    return PopScope<Object?>(
      canPop: widget.position == TriPanePosition.center,
      onPopInvokedWithResult: (didPop, _) {
        if (!didPop && widget.position != TriPanePosition.center) {
          widget.onPositionChanged(TriPanePosition.center);
        }
      },
      child: LayoutBuilder(
        builder: (context, constraints) {
          final width = constraints.maxWidth;
          if (width >= AppConfig.compactBreakpoint) {
            return _buildWideLayout(context, width);
          }
          return _buildCompactGestureLayout(width);
        },
      ),
    );
  }

  // ==============================
  // 私有实现：手机单轴三栏手势空间与宽屏折叠屏常驻布局
  // ==============================

  Widget _buildCompactGestureLayout(double viewportWidth) {
    final t = widget.tokens;
    final effectiveDrawerWidth = TriPaneLayoutMath.drawerWidth.clamp(
      260.0,
      viewportWidth * 0.86,
    );

    return ColoredBox(
      color: t.background,
      child: GestureDetector(
        behavior: HitTestBehavior.translucent,
        onHorizontalDragStart: (d) => _handleDragStart(d),
        onHorizontalDragUpdate: (d) => _handleDragUpdate(d, viewportWidth),
        onHorizontalDragEnd: _handleDragEnd,
        child: AnimatedBuilder(
          animation: _controller,
          builder: (context, _) {
            final p = _controller.value;
            final leftOpen = (-p).clamp(0.0, 1.0);
            final rightOpen = p.clamp(0.0, 1.0);

            final centerTx = TriPaneLayoutMath.computeCenterTranslateX(
              progress: p,
              viewportWidth: viewportWidth,
            );
            final centerScale = TriPaneLayoutMath.computeCenterScale(p);
            final centerRadius = TriPaneLayoutMath.computeCenterBorderRadius(p);

            final drawerTx = -effectiveDrawerWidth * (1.0 - leftOpen);
            final rightTx = TriPaneLayoutMath.computeRightPaneTranslateX(
              progress: p,
              viewportWidth: viewportWidth,
            );

            return Stack(
              fit: StackFit.expand,
              children: <Widget>[
                // 1. 中屏舞台层（左翼展开微缩退让；右翼推入仅作 -0.28× 纯水平视差，零缩放零圆角）
                Transform.translate(
                  offset: Offset(centerTx, 0),
                  child: Transform.scale(
                    scale: centerScale,
                    alignment: Alignment.center,
                    child: ClipRRect(
                      borderRadius: BorderRadius.circular(centerRadius),
                      child: IgnorePointer(
                        ignoring: leftOpen > 0.25 || rightOpen > 0.25,
                        child: widget.centerPane,
                      ),
                    ),
                  ),
                ),

                // 2. 仅左翼抽屉打开时的柔暗遮罩（右翼全屏工作区严禁显示遮罩；收起动画期间不阻断中屏点击）
                if (leftOpen > 0.01)
                  Positioned.fill(
                    child: IgnorePointer(
                      ignoring: widget.position != TriPanePosition.left,
                      child: GestureDetector(
                        key: const ValueKey<String>('tri_pane_left_scrim'),
                        behavior: HitTestBehavior.opaque,
                        onTap: () =>
                            widget.onPositionChanged(TriPanePosition.center),
                        child: ColoredBox(
                          color: t.scrim.withValues(
                            alpha: (t.scrim.a * leftOpen).clamp(0.0, 1.0),
                          ),
                        ),
                      ),
                    ),
                  ),

                // 3. 左翼幽篁侧栏抽屉层（右侧大圆角 28dp）
                if (leftOpen > 0.005)
                  Positioned(
                    left: 0,
                    top: 0,
                    bottom: 0,
                    width: effectiveDrawerWidth,
                    child: Transform.translate(
                      offset: Offset(drawerTx, 0),
                      child: Container(
                        key: const ValueKey<String>('tri_pane_left_drawer'),
                        decoration: BoxDecoration(
                          color: t.sidebar,
                          borderRadius: const BorderRadius.horizontal(
                            right: Radius.circular(MobileRadii.sheet),
                          ),
                          boxShadow: t.floatShadow,
                        ),
                        clipBehavior: Clip.antiAlias,
                        child: widget.leftPane,
                      ),
                    ),
                  ),

                // 4. 右翼 100% 全屏铺满工作区层（严禁留边、严禁圆角/边框/阴影/视觉把手）
                if (widget.enableRightPane && rightOpen > 0.005)
                  Positioned.fill(
                    child: Transform.translate(
                      offset: Offset(rightTx, 0),
                      child: ColoredBox(
                        key: const ValueKey<String>(
                          'tri_pane_right_fullscreen',
                        ),
                        color: t.background,
                        child: Stack(
                          fit: StackFit.expand,
                          children: <Widget>[
                            widget.rightPane,
                            // 最左缘 22dp 透明右滑返回热区（与内部 Diff/代码横向滚动互不干扰）
                            Positioned(
                              left: 0,
                              top: 0,
                              bottom: 0,
                              width:
                                  TriPaneLayoutMath.rightEdgeBackHotspotWidth,
                              child: GestureDetector(
                                key: const ValueKey<String>(
                                  'tri_pane_right_edge_hotspot',
                                ),
                                behavior: HitTestBehavior.translucent,
                                onHorizontalDragStart: (d) =>
                                    _handleDragStart(d, fromRightEdge: true),
                                onHorizontalDragUpdate: (d) =>
                                    _handleDragUpdate(d, viewportWidth),
                                onHorizontalDragEnd: _handleDragEnd,
                              ),
                            ),
                          ],
                        ),
                      ),
                    ),
                  ),
              ],
            );
          },
        ),
      ),
    );
  }

  Widget _buildWideLayout(BuildContext context, double totalWidth) {
    final t = widget.tokens;
    final features = MediaQuery.displayFeaturesOf(context);
    double? hingeLeft;
    double hingeWidth = 0;
    for (final feature in features) {
      if ((feature.type == DisplayFeatureType.hinge ||
              feature.type == DisplayFeatureType.fold) &&
          feature.bounds.left > 240 &&
          feature.bounds.right < totalWidth - 280) {
        hingeLeft = feature.bounds.left;
        hingeWidth = feature.bounds.width;
        break;
      }
    }

    final leftWidth =
        hingeLeft ??
        (totalWidth >= AppConfig.expandedBreakpoint ? 300.0 : 272.0);
    final showRightSideBySide =
        widget.enableRightPane &&
        (totalWidth >= 1080 || widget.position == TriPanePosition.right);

    return ColoredBox(
      color: t.background,
      child: Row(
        children: <Widget>[
          SizedBox(
            width: leftWidth,
            child: ColoredBox(color: t.sidebar, child: widget.leftPane),
          ),
          Container(width: hingeWidth > 0 ? hingeWidth : 1, color: t.border),
          Expanded(flex: 5, child: widget.centerPane),
          if (showRightSideBySide) ...<Widget>[
            Container(width: 1, color: t.border),
            Expanded(
              flex: 4,
              child: ColoredBox(
                key: const ValueKey<String>('tri_pane_right_fullscreen'),
                color: t.background,
                child: widget.rightPane,
              ),
            ),
          ],
        ],
      ),
    );
  }
}
