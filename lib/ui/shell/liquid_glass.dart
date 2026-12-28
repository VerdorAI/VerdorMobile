/// 纯 Dart 自研 Apple Liquid Glass（液态玻璃）光学表面原语（零第三方 UI 库）。
///
/// 依据 `design/0018`、`spec/0013` 与 `spec/0019`（Apple Liquid Glass 光学层次约定）：
/// - 基于 `dart:ui` `ImageFilter.compose`（高频高斯模糊 + iOS vibrancy 色彩微提饱和度）构建光学折射基底；
/// - 叠加双层渐变高光描边（左上受光高光 + 右下二次折返边光）与上缘微凸液面反光，还原原生液态玻璃质感。
library;

import 'dart:ui' show ColorFilter, ImageFilter, TileMode;

import 'package:flutter/widgets.dart';
import 'package:verdor_mobile/ui/theme/paper_ink_tokens.dart';

/// iOS 液态玻璃自适应容器（支持圆角胶囊与正圆悬浮钮）。
class LiquidGlassSurface extends StatelessWidget {
  /// 构造液态玻璃表面。
  const LiquidGlassSurface({
    super.key,
    required this.tokens,
    required this.child,
    this.borderRadius = 999,
    this.isCircle = false,
    this.padding = EdgeInsets.zero,
    this.tint,
    this.blurSigma = 26,
  });

  /// 当前明暗语义令牌。
  final PaperInkTokens tokens;

  /// 内嵌内容组件。
  final Widget child;

  /// 圆角半径（[isCircle] 为 true 时忽略）。
  final double borderRadius;

  /// 是否渲染为正圆液态玻璃。
  final bool isCircle;

  /// 内部内边距。
  final EdgeInsetsGeometry padding;

  /// 可选品牌染色覆盖层（如主新建按钮）。
  final Color? tint;

  /// 高斯模糊半径。
  final double blurSigma;

  @override
  Widget build(BuildContext context) {
    final isDark = tokens.brightness == Brightness.dark;
    final radius = BorderRadius.circular(isCircle ? 9999 : borderRadius);
    final baseTint =
        tint ?? (isDark ? const Color(0x8A181B24) : const Color(0xABFFFFFF));

    final blur = ImageFilter.blur(
      sigmaX: blurSigma,
      sigmaY: blurSigma,
      tileMode: TileMode.mirror,
    );
    final composedFilter = ImageFilter.compose(
      outer: blur,
      inner: ColorFilter.matrix(_vibrancyMatrix(isDark)),
    );

    final widgetTree = DecoratedBox(
      decoration: BoxDecoration(
        shape: isCircle ? BoxShape.circle : BoxShape.rectangle,
        borderRadius: isCircle ? null : radius,
        boxShadow: <BoxShadow>[
          BoxShadow(
            color: isDark ? const Color(0x52000000) : const Color(0x1D0B1218),
            blurRadius: 26,
            spreadRadius: -4,
            offset: const Offset(0, 10),
          ),
          BoxShadow(
            color: isDark ? const Color(0x28000000) : const Color(0x0C000000),
            blurRadius: 6,
            offset: const Offset(0, 2),
          ),
        ],
      ),
      child: _clipSurface(
        radius: radius,
        child: BackdropFilter(
          filter: composedFilter,
          child: CustomPaint(
            foregroundPainter: _LiquidGlassOpticalPainter(
              borderRadius: borderRadius,
              isCircle: isCircle,
              isDark: isDark,
              hasCustomTint: tint != null,
            ),
            child: Container(
              padding: padding,
              decoration: BoxDecoration(
                shape: isCircle ? BoxShape.circle : BoxShape.rectangle,
                borderRadius: isCircle ? null : radius,
                gradient: LinearGradient(
                  begin: Alignment.topLeft,
                  end: Alignment.bottomRight,
                  colors: <Color>[
                    baseTint.withValues(
                      alpha: tint != null ? 0.94 : (isDark ? 0.62 : 0.78),
                    ),
                    baseTint.withValues(
                      alpha: tint != null ? 0.84 : (isDark ? 0.48 : 0.60),
                    ),
                  ],
                ),
              ),
              child: child,
            ),
          ),
        ),
      ),
    );

    return widgetTree;
  }

  Widget _clipSurface({required BorderRadius radius, required Widget child}) {
    if (isCircle) {
      return ClipOval(child: child);
    }
    return ClipRRect(borderRadius: radius, child: child);
  }

  static List<double> _vibrancyMatrix(bool isDark) {
    final saturation = isDark ? 1.24 : 1.18;
    const lr = 0.2126;
    const lg = 0.7152;
    const lb = 0.0722;
    final inv = 1.0 - saturation;
    final r = lr * inv;
    final g = lg * inv;
    final b = lb * inv;
    final bias = isDark ? 4.0 : 6.0;
    return <double>[
      r + saturation,
      g,
      b,
      0,
      bias,
      r,
      g + saturation,
      b,
      0,
      bias,
      r,
      g,
      b + saturation,
      0,
      bias,
      0,
      0,
      0,
      1,
      0,
    ];
  }
}

// ==============================
// 私有光学反光与边缘高光绘制器
// ==============================

class _LiquidGlassOpticalPainter extends CustomPainter {
  const _LiquidGlassOpticalPainter({
    required this.borderRadius,
    required this.isCircle,
    required this.isDark,
    required this.hasCustomTint,
  });

  final double borderRadius; // 胶囊容器圆角半径。
  final bool isCircle; // 是否按正圆轮廓裁切高光层。
  final bool isDark; // 是否处于暗色模式以切换高光透明度。
  final bool hasCustomTint; // 是否叠加自定义品牌染色覆盖层。

  @override
  void paint(Canvas canvas, Size size) {
    if (size.isEmpty) {
      return;
    }
    final rect = Offset.zero & size;
    final rrect = isCircle
        ? RRect.fromRectAndRadius(rect, Radius.circular(size.shortestSide / 2))
        : RRect.fromRectAndRadius(rect, Radius.circular(borderRadius));

    // 上缘液面微凸内反光层
    final sheenPaint = Paint()
      ..shader = LinearGradient(
        begin: Alignment.topCenter,
        end: Alignment.bottomCenter,
        colors: <Color>[
          hasCustomTint
              ? const Color(0x42FFFFFF)
              : (isDark ? const Color(0x28FFFFFF) : const Color(0x66FFFFFF)),
          const Color(0x00FFFFFF),
        ],
        stops: const <double>[0.0, 0.44],
      ).createShader(rect);
    canvas.drawRRect(rrect, sheenPaint);

    // 方向性镜面玻璃边缘高光（左上主光源 + 右下折返轮廓）
    final rimPaint = Paint()
      ..style = PaintingStyle.stroke
      ..strokeWidth = 1.1
      ..shader = LinearGradient(
        begin: Alignment.topLeft,
        end: Alignment.bottomRight,
        colors: <Color>[
          isDark ? const Color(0x70FFFFFF) : const Color(0xCCFFFFFF),
          isDark ? const Color(0x16FFFFFF) : const Color(0x26FFFFFF),
          isDark ? const Color(0x40FFFFFF) : const Color(0x78FFFFFF),
        ],
        stops: const <double>[0.0, 0.52, 1.0],
      ).createShader(rect);
    canvas.drawRRect(rrect.deflate(0.55), rimPaint);
  }

  @override
  bool shouldRepaint(_LiquidGlassOpticalPainter oldDelegate) =>
      oldDelegate.borderRadius != borderRadius ||
      oldDelegate.isCircle != isCircle ||
      oldDelegate.isDark != isDark ||
      oldDelegate.hasCustomTint != hasCustomTint;
}
