/// 移动端统一矢量图标库：官方多色品牌/智能体徽标、`Verdor` 字标与 `1.75px` 线性功能图标。
///
/// 依据 `design/0018` 与 `spec/0007`：全站功能图标禁止使用 Emoji，
/// 仅依赖 `package:flutter/widgets.dart` 与已锁定的 `flutter_svg`。
library;

import 'dart:math' as math;

import 'package:flutter/widgets.dart';
import 'package:flutter_svg/flutter_svg.dart';

/// 幽篁官方多色矢量徽标与字标资产渲染组件。
class VerdorBrandBadge extends StatelessWidget {
  /// 构造官方多色徽标组件。
  const VerdorBrandBadge({
    super.key,
    required this.kind,
    this.size = 20,
  });

  /// 徽标标识（`verdor` / `claude` / `codex` / `bamboo` / `pi`）。
  final String kind;

  /// 渲染边长（逻辑像素）。
  final double size;

  @override
  Widget build(BuildContext context) {
    final assetPath = switch (kind.trim().toLowerCase()) {
      'claude' || 'claude_code' => 'assets/icons/agent-claude.svg',
      'codex' || 'openai_codex' => 'assets/icons/agent-codex.svg',
      'bamboo' => 'assets/icons/agent-bamboo.svg',
      'pi' || 'pi_agent' => 'assets/icons/agent-pi.svg',
      _ => 'assets/icons/verdor.svg',
    };
    return SvgPicture.asset(
      assetPath,
      width: size,
      height: size,
      fit: BoxFit.contain,
    );
  }
}

/// 静态矢量 `Verdor` 手写字标组件（源自 `Allura` 精确轮廓路径，零 `.woff2` 兼容风险）。
class VerdorWordmark extends StatelessWidget {
  /// 构造 `Verdor` 字标。
  const VerdorWordmark({
    super.key,
    required this.color,
    this.height = 24,
  });

  /// 字标填充颜色（跟随当前主题前景色）。
  final Color color;

  /// 目标高度（逻辑像素）。
  final double height;

  @override
  Widget build(BuildContext context) {
    return SvgPicture.asset(
      'assets/icons/verdor-wordmark.svg',
      height: height,
      fit: BoxFit.contain,
      colorFilter: ColorFilter.mode(color, BlendMode.srcIn),
    );
  }
}

/// 全站 `1.75px` 线性功能图标枚举。
enum VerdorIconKind {
  scan,
  settings,
  sidebar,
  panelRight,
  chevronDown,
  chevronUp,
  chevronLeft,
  chevronRight,
  plus,
  arrowUp,
  stop,
  check,
  close,
  more,
  search,
  compose,
  pin,
  archive,
  copy,
  rollback,
  laptop,
  server,
  folder,
  fileCode,
  gitBranch,
  gitCommit,
  terminal,
  shield,
  faceId,
  sparkles,
  sun,
  moon,
  layers,
  pie,
  globe,
}

/// 统一 `1.75px` 圆头线性图标绘制组件（零材质库耦合）。
class VerdorIcon extends StatelessWidget {
  /// 构造线性功能图标。
  const VerdorIcon(
    this.kind, {
    super.key,
    required this.color,
    this.size = 17,
    this.strokeWidth = 1.75,
  });

  /// 图标类型。
  final VerdorIconKind kind;

  /// 描边颜色。
  final Color color;

  /// 边长（默认 `17dp`）。
  final double size;

  /// 描边粗细（默认 `1.75dp`）。
  final double strokeWidth;

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: size,
      height: size,
      child: CustomPaint(
        painter: _VerdorIconPainter(
          kind: kind,
          color: color,
          strokeWidth: strokeWidth,
        ),
      ),
    );
  }
}

// ============================================================================
// 私有 24x24 坐标系线性图标绘制器
// ============================================================================

class _VerdorIconPainter extends CustomPainter {
  const _VerdorIconPainter({
    required this.kind,
    required this.color,
    required this.strokeWidth,
  });

  final VerdorIconKind kind;
  final Color color;
  final double strokeWidth;

  @override
  void paint(Canvas canvas, Size size) {
    final s = size.width / 24.0;
    final p = Paint()
      ..color = color
      ..style = PaintingStyle.stroke
      ..strokeWidth = strokeWidth
      ..strokeCap = StrokeCap.round
      ..strokeJoin = StrokeJoin.round;
    final fill = Paint()
      ..color = color
      ..style = PaintingStyle.fill;

    Offset pt(double x, double y) => Offset(x * s, y * s);
    RRect rr(double l, double t, double w, double h, double r) =>
        RRect.fromRectAndRadius(
          Rect.fromLTWH(l * s, t * s, w * s, h * s),
          Radius.circular(r * s),
        );

    switch (kind) {
      case VerdorIconKind.scan:
        canvas.drawPath(
          Path()
            ..moveTo(3 * s, 7 * s)
            ..lineTo(3 * s, 5 * s)
            ..quadraticBezierTo(3 * s, 3 * s, 5 * s, 3 * s)
            ..lineTo(7 * s, 3 * s)
            ..moveTo(17 * s, 3 * s)
            ..lineTo(19 * s, 3 * s)
            ..quadraticBezierTo(21 * s, 3 * s, 21 * s, 5 * s)
            ..lineTo(21 * s, 7 * s)
            ..moveTo(21 * s, 17 * s)
            ..lineTo(21 * s, 19 * s)
            ..quadraticBezierTo(21 * s, 21 * s, 19 * s, 21 * s)
            ..lineTo(17 * s, 21 * s)
            ..moveTo(7 * s, 21 * s)
            ..lineTo(5 * s, 21 * s)
            ..quadraticBezierTo(3 * s, 21 * s, 3 * s, 19 * s)
            ..lineTo(3 * s, 17 * s),
          p,
        );
        canvas.drawLine(pt(5, 12), pt(19, 12), p);

      case VerdorIconKind.settings:
        canvas.drawCircle(pt(12, 12), 3.2 * s, p);
        for (var i = 0; i < 8; i++) {
          final a = i * math.pi / 4;
          final r1 = 6.2 * s;
          final r2 = 8.6 * s;
          canvas.drawLine(
            Offset(12 * s + math.cos(a) * r1, 12 * s + math.sin(a) * r1),
            Offset(12 * s + math.cos(a) * r2, 12 * s + math.sin(a) * r2),
            p,
          );
        }

      case VerdorIconKind.sidebar:
        canvas.drawRRect(rr(3, 4, 18, 16, 3), p);
        canvas.drawLine(pt(9, 4), pt(9, 20), p);

      case VerdorIconKind.panelRight:
        canvas.drawRRect(rr(3, 4, 18, 16, 3), p);
        canvas.drawLine(pt(15, 4), pt(15, 20), p);

      case VerdorIconKind.chevronDown:
        canvas.drawPath(
          Path()
            ..moveTo(6 * s, 9 * s)
            ..lineTo(12 * s, 15 * s)
            ..lineTo(18 * s, 9 * s),
          p,
        );

      case VerdorIconKind.chevronUp:
        canvas.drawPath(
          Path()
            ..moveTo(6 * s, 15 * s)
            ..lineTo(12 * s, 9 * s)
            ..lineTo(18 * s, 15 * s),
          p,
        );

      case VerdorIconKind.chevronLeft:
        canvas.drawPath(
          Path()
            ..moveTo(15 * s, 6 * s)
            ..lineTo(9 * s, 12 * s)
            ..lineTo(15 * s, 18 * s),
          p,
        );

      case VerdorIconKind.chevronRight:
        canvas.drawPath(
          Path()
            ..moveTo(9 * s, 6 * s)
            ..lineTo(15 * s, 12 * s)
            ..lineTo(9 * s, 18 * s),
          p,
        );

      case VerdorIconKind.plus:
        canvas.drawLine(pt(12, 5), pt(12, 19), p);
        canvas.drawLine(pt(5, 12), pt(19, 12), p);

      case VerdorIconKind.arrowUp:
        canvas.drawLine(pt(12, 19), pt(12, 5), p);
        canvas.drawPath(
          Path()
            ..moveTo(6 * s, 11 * s)
            ..lineTo(12 * s, 5 * s)
            ..lineTo(18 * s, 11 * s),
          p,
        );

      case VerdorIconKind.stop:
        canvas.drawRRect(rr(7, 7, 10, 10, 2.2), fill);

      case VerdorIconKind.check:
        canvas.drawPath(
          Path()
            ..moveTo(5 * s, 12.5 * s)
            ..lineTo(9.5 * s, 17 * s)
            ..lineTo(19 * s, 7 * s),
          p,
        );

      case VerdorIconKind.close:
        canvas.drawLine(pt(6, 6), pt(18, 18), p);
        canvas.drawLine(pt(18, 6), pt(6, 18), p);

      case VerdorIconKind.more:
        canvas.drawCircle(pt(5.5, 12), 1.45 * s, fill);
        canvas.drawCircle(pt(12, 12), 1.45 * s, fill);
        canvas.drawCircle(pt(18.5, 12), 1.45 * s, fill);

      case VerdorIconKind.search:
        canvas.drawCircle(pt(11, 11), 6.5 * s, p);
        canvas.drawLine(pt(16, 16), pt(20, 20), p);

      case VerdorIconKind.compose:
        canvas.drawLine(pt(12, 20), pt(20, 20), p);
        canvas.drawPath(
          Path()
            ..moveTo(15.5 * s, 4.5 * s)
            ..lineTo(19.5 * s, 8.5 * s)
            ..lineTo(8.5 * s, 19.5 * s)
            ..lineTo(4 * s, 20.5 * s)
            ..lineTo(5 * s, 16 * s)
            ..close(),
          p,
        );

      case VerdorIconKind.pin:
        canvas.drawLine(pt(12, 16), pt(12, 21.5), p);
        canvas.drawPath(
          Path()
            ..moveTo(6.5 * s, 16 * s)
            ..lineTo(17.5 * s, 16 * s)
            ..lineTo(15.5 * s, 11 * s)
            ..lineTo(15.5 * s, 5.5 * s)
            ..lineTo(17 * s, 4 * s)
            ..lineTo(7 * s, 4 * s)
            ..lineTo(8.5 * s, 5.5 * s)
            ..lineTo(8.5 * s, 11 * s)
            ..close(),
          p,
        );

      case VerdorIconKind.archive:
        canvas.drawRRect(rr(2.5, 4, 19, 5, 1.5), p);
        canvas.drawPath(
          Path()
            ..moveTo(4.5 * s, 9 * s)
            ..lineTo(4.5 * s, 18 * s)
            ..quadraticBezierTo(4.5 * s, 20 * s, 6.5 * s, 20 * s)
            ..lineTo(17.5 * s, 20 * s)
            ..quadraticBezierTo(19.5 * s, 20 * s, 19.5 * s, 18 * s)
            ..lineTo(19.5 * s, 9 * s),
          p,
        );
        canvas.drawLine(pt(10, 13.5), pt(14, 13.5), p);

      case VerdorIconKind.copy:
        canvas.drawRRect(rr(9, 9, 11.5, 11.5, 2.5), p);
        canvas.drawPath(
          Path()
            ..moveTo(6 * s, 15 * s)
            ..lineTo(5 * s, 15 * s)
            ..quadraticBezierTo(3.5 * s, 15 * s, 3.5 * s, 13.5 * s)
            ..lineTo(3.5 * s, 5 * s)
            ..quadraticBezierTo(3.5 * s, 3.5 * s, 5 * s, 3.5 * s)
            ..lineTo(13.5 * s, 3.5 * s)
            ..quadraticBezierTo(15 * s, 3.5 * s, 15 * s, 5 * s)
            ..lineTo(15 * s, 6 * s),
          p,
        );

      case VerdorIconKind.rollback:
        canvas.drawArc(
          Rect.fromCircle(center: pt(12, 12), radius: 7.5 * s),
          -math.pi * 0.8,
          math.pi * 1.55,
          false,
          p,
        );
        canvas.drawPath(
          Path()
            ..moveTo(4 * s, 4.5 * s)
            ..lineTo(4 * s, 9 * s)
            ..lineTo(8.5 * s, 9 * s),
          p,
        );

      case VerdorIconKind.laptop:
        canvas.drawRRect(rr(3.5, 4.5, 17, 11.5, 2), p);
        canvas.drawLine(pt(2, 19.5), pt(22, 19.5), p);

      case VerdorIconKind.server:
        canvas.drawRRect(rr(3, 3.5, 18, 7, 2), p);
        canvas.drawRRect(rr(3, 13.5, 18, 7, 2), p);
        canvas.drawCircle(pt(7, 7), 1 * s, fill);
        canvas.drawCircle(pt(7, 17), 1 * s, fill);

      case VerdorIconKind.folder:
        canvas.drawPath(
          Path()
            ..moveTo(3 * s, 7 * s)
            ..quadraticBezierTo(3 * s, 5 * s, 5 * s, 5 * s)
            ..lineTo(9 * s, 5 * s)
            ..lineTo(11 * s, 7 * s)
            ..lineTo(19 * s, 7 * s)
            ..quadraticBezierTo(21 * s, 7 * s, 21 * s, 9 * s)
            ..lineTo(21 * s, 17.5 * s)
            ..quadraticBezierTo(21 * s, 19.5 * s, 19 * s, 19.5 * s)
            ..lineTo(5 * s, 19.5 * s)
            ..quadraticBezierTo(3 * s, 19.5 * s, 3 * s, 17.5 * s)
            ..close(),
          p,
        );

      case VerdorIconKind.fileCode:
        canvas.drawPath(
          Path()
            ..moveTo(14 * s, 3 * s)
            ..lineTo(6.5 * s, 3 * s)
            ..quadraticBezierTo(4.5 * s, 3 * s, 4.5 * s, 5 * s)
            ..lineTo(4.5 * s, 19 * s)
            ..quadraticBezierTo(4.5 * s, 21 * s, 6.5 * s, 21 * s)
            ..lineTo(17.5 * s, 21 * s)
            ..quadraticBezierTo(19.5 * s, 21 * s, 19.5 * s, 19 * s)
            ..lineTo(19.5 * s, 8.5 * s)
            ..close(),
          p,
        );
        canvas.drawPath(
          Path()
            ..moveTo(14 * s, 3 * s)
            ..lineTo(14 * s, 8.5 * s)
            ..lineTo(19.5 * s, 8.5 * s),
          p,
        );

      case VerdorIconKind.gitBranch:
        canvas.drawLine(pt(6.5, 4), pt(6.5, 16), p);
        canvas.drawCircle(pt(17.5, 6.5), 2.5 * s, p);
        canvas.drawCircle(pt(6.5, 18.5), 2.5 * s, p);
        canvas.drawPath(
          Path()
            ..moveTo(17.5 * s, 9 * s)
            ..quadraticBezierTo(17.5 * s, 15.5 * s, 9 * s, 16 * s),
          p,
        );

      case VerdorIconKind.gitCommit:
        canvas.drawCircle(pt(12, 12), 3.4 * s, p);
        canvas.drawLine(pt(3, 12), pt(8.5, 12), p);
        canvas.drawLine(pt(15.5, 12), pt(21, 12), p);

      case VerdorIconKind.terminal:
        canvas.drawPath(
          Path()
            ..moveTo(5 * s, 8 * s)
            ..lineTo(10 * s, 12.5 * s)
            ..lineTo(5 * s, 17 * s),
          p,
        );
        canvas.drawLine(pt(12, 17), pt(19, 17), p);

      case VerdorIconKind.shield:
        canvas.drawPath(
          Path()
            ..moveTo(12 * s, 21.5 * s)
            ..quadraticBezierTo(19.5 * s, 18 * s, 19.5 * s, 11.5 * s)
            ..lineTo(19.5 * s, 5.5 * s)
            ..lineTo(12 * s, 2.5 * s)
            ..lineTo(4.5 * s, 5.5 * s)
            ..lineTo(4.5 * s, 11.5 * s)
            ..quadraticBezierTo(4.5 * s, 18 * s, 12 * s, 21.5 * s)
            ..close(),
          p,
        );
        canvas.drawPath(
          Path()
            ..moveTo(9 * s, 12 * s)
            ..lineTo(11 * s, 14 * s)
            ..lineTo(15.5 * s, 9.5 * s),
          p,
        );

      case VerdorIconKind.faceId:
        canvas.drawPath(
          Path()
            ..moveTo(4 * s, 8 * s)
            ..lineTo(4 * s, 6 * s)
            ..quadraticBezierTo(4 * s, 4 * s, 6 * s, 4 * s)
            ..lineTo(8 * s, 4 * s)
            ..moveTo(16 * s, 4 * s)
            ..lineTo(18 * s, 4 * s)
            ..quadraticBezierTo(20 * s, 4 * s, 20 * s, 6 * s)
            ..lineTo(20 * s, 8 * s)
            ..moveTo(20 * s, 16 * s)
            ..lineTo(20 * s, 18 * s)
            ..quadraticBezierTo(20 * s, 20 * s, 18 * s, 20 * s)
            ..lineTo(16 * s, 20 * s)
            ..moveTo(8 * s, 20 * s)
            ..lineTo(6 * s, 20 * s)
            ..quadraticBezierTo(4 * s, 20 * s, 4 * s, 18 * s)
            ..lineTo(4 * s, 16 * s),
          p,
        );
        canvas.drawLine(pt(9, 9.5), pt(9, 11), p);
        canvas.drawLine(pt(15, 9.5), pt(15, 11), p);
        canvas.drawPath(
          Path()
            ..moveTo(9.5 * s, 15.5 * s)
            ..quadraticBezierTo(12 * s, 17.5 * s, 14.5 * s, 15.5 * s),
          p,
        );

      case VerdorIconKind.sparkles:
        canvas.drawPath(
          Path()
            ..moveTo(12 * s, 3 * s)
            ..lineTo(13.8 * s, 8.2 * s)
            ..lineTo(19 * s, 10 * s)
            ..lineTo(13.8 * s, 11.8 * s)
            ..lineTo(12 * s, 17 * s)
            ..lineTo(10.2 * s, 11.8 * s)
            ..lineTo(5 * s, 10 * s)
            ..lineTo(10.2 * s, 8.2 * s)
            ..close(),
          p,
        );

      case VerdorIconKind.sun:
        canvas.drawCircle(pt(12, 12), 4 * s, p);
        for (var i = 0; i < 8; i++) {
          final a = i * math.pi / 4;
          canvas.drawLine(
            Offset(12 * s + math.cos(a) * 6.8 * s, 12 * s + math.sin(a) * 6.8 * s),
            Offset(12 * s + math.cos(a) * 9.2 * s, 12 * s + math.sin(a) * 9.2 * s),
            p,
          );
        }

      case VerdorIconKind.moon:
        canvas.drawPath(
          Path()
            ..moveTo(19.5 * s, 14 * s)
            ..arcToPoint(
              pt(10, 4.5),
              radius: Radius.circular(8.2 * s),
              clockwise: true,
            )
            ..arcToPoint(
              pt(19.5, 14),
              radius: Radius.circular(6.5 * s),
              clockwise: false,
            )
            ..close(),
          p,
        );

      case VerdorIconKind.layers:
        canvas.drawPath(
          Path()
            ..moveTo(12 * s, 3 * s)
            ..lineTo(21 * s, 7.5 * s)
            ..lineTo(12 * s, 12 * s)
            ..lineTo(3 * s, 7.5 * s)
            ..close()
            ..moveTo(3 * s, 12.5 * s)
            ..lineTo(12 * s, 17 * s)
            ..lineTo(21 * s, 12.5 * s)
            ..moveTo(3 * s, 17 * s)
            ..lineTo(12 * s, 21.5 * s)
            ..lineTo(21 * s, 17 * s),
          p,
        );

      case VerdorIconKind.pie:
        canvas.drawArc(
          Rect.fromCircle(center: pt(12, 12), radius: 8.5 * s),
          math.pi * 0.05,
          math.pi * 1.45,
          false,
          p,
        );
        canvas.drawPath(
          Path()
            ..moveTo(12 * s, 3.5 * s)
            ..lineTo(12 * s, 12 * s)
            ..lineTo(20.5 * s, 12 * s),
          p,
        );

      case VerdorIconKind.globe:
        canvas.drawCircle(pt(12, 12), 8.5 * s, p);
        canvas.drawLine(pt(3.5, 12), pt(20.5, 12), p);
        canvas.drawOval(
          Rect.fromCenter(center: pt(12, 12), width: 8.5 * s, height: 17 * s),
          p,
        );
    }
  }

  @override
  bool shouldRepaint(covariant _VerdorIconPainter oldDelegate) =>
      oldDelegate.kind != kind ||
      oldDelegate.color != color ||
      oldDelegate.strokeWidth != strokeWidth;
}
