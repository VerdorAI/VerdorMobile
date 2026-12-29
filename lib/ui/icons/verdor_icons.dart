/// 移动端统一矢量图标库：官方多色品牌/智能体徽标、`Verdor` 字标与 `1.75px` 线性功能图标。
///
/// 依据 `design/0018`、`design/0097` 与 `spec/0007`：全站功能图标禁止使用 Emoji，
/// 仅依赖 `package:flutter/widgets.dart` 与已锁定的 `flutter_svg`；同时提供开放插件时间线
/// 23 项白名单语义图标键至 [VerdorIconKind] 的确定性映射（未命中回落 [VerdorIconKind.puzzle]）。
library;

import 'dart:math' as math;

import 'package:flutter/widgets.dart';
import 'package:flutter_svg/flutter_svg.dart';

/// 幽篁官方多色矢量徽标与字标资产渲染组件。
class VerdorBrandBadge extends StatelessWidget {
  /// 构造官方多色徽标组件。
  const VerdorBrandBadge({super.key, required this.kind, this.size = 20});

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
  const VerdorWordmark({super.key, required this.color, this.height = 24});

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
  /// 扫码配对取景框图标。
  scan,

  /// 设置齿轮图标。
  settings,

  /// 左侧栏抽屉开关图标。
  sidebar,

  /// 右侧全屏工作区入口图标。
  panelRight,

  /// 向下展开箭头图标。
  chevronDown,

  /// 向上收起箭头图标。
  chevronUp,

  /// 向左返回箭头图标。
  chevronLeft,

  /// 向右进入箭头图标。
  chevronRight,

  /// 新建加号图标。
  plus,

  /// 向上发送箭头图标。
  arrowUp,

  /// 停止生成方块图标。
  stop,

  /// 已完成勾选图标。
  check,

  /// 关闭叉号图标。
  close,

  /// 更多操作三点图标。
  more,

  /// 搜索放大镜图标。
  search,

  /// 新建撰写图标。
  compose,

  /// 置顶图钉图标。
  pin,

  /// 归档收纳盒图标。
  archive,

  /// 复制双页图标。
  copy,

  /// 回退撤销弧形箭头图标。
  rollback,

  /// 笔记本电脑设备图标。
  laptop,

  /// 远端服务器节点图标。
  server,

  /// 文件夹目录图标。
  folder,

  /// 代码文件图标。
  fileCode,

  /// Git 分支图标。
  gitBranch,

  /// Git 提交节点图标。
  gitCommit,

  /// 终端命令行图标。
  terminal,

  /// 安全与审批盾牌图标。
  shield,

  /// 生物识别面容/指纹图标。
  faceId,

  /// 智能助手与技能星芒图标。
  sparkles,

  /// 浅色主题太阳图标。
  sun,

  /// 深色主题月亮图标。
  moon,

  /// 多图层与上下文堆叠图标。
  layers,

  /// 用量与配额饼图图标。
  pie,

  /// 网络与浏览器地球图标。
  globe,

  /// 拍摄取景相机图标。
  camera,

  /// 相册与图片缩略图标。
  image,

  /// 附件回形针图标。
  paperclip,

  /// 恢复与重做向右弧形箭头图标。
  redo,

  /// 暂停双竖线图标。
  pause,

  /// 继续与播放三角图标。
  play,

  /// `@` 文件与实体引用图标。
  atSign,

  /// `/` 斜杠快捷指令图标。
  slashCommand,

  /// 外部浏览器打开跳转图标。
  externalLink,

  /// 子代理与智能体协作图标。
  bot,

  /// 开放扩展与拼图默认图标（`design/0097` 白名单兜底项）。
  puzzle,

  /// Git 拉取请求（Pull Request）合并图标。
  gitPullRequest,

  /// 实心圆点问题/状态指示图标。
  circleDot,

  /// 圆形勾选成功状态图标。
  checkCircle,

  /// 三角警示提示图标。
  alertTriangle,

  /// 圆形叉号失败状态图标。
  xCircle,

  /// 数据库存储图标。
  database,

  /// 评论与消息气泡图标。
  messageSquare,

  /// 时钟与耗时状态图标。
  clock,

  /// 实时脉冲与流水线活动图标。
  activity,
}

/// 开放插件时间线 23 项官方白名单语义图标键至 [VerdorIconKind] 的确定性映射表（`design/0097`）。
const Map<String, VerdorIconKind> pluginTimelineIconAllowlist =
    <String, VerdorIconKind>{
      'puzzle': VerdorIconKind.puzzle,
      'git-pull-request': VerdorIconKind.gitPullRequest,
      'git-commit': VerdorIconKind.gitCommit,
      'git-commit-horizontal': VerdorIconKind.gitCommit,
      'git-branch': VerdorIconKind.gitBranch,
      'circle-dot': VerdorIconKind.circleDot,
      'check-circle': VerdorIconKind.checkCircle,
      'alert-triangle': VerdorIconKind.alertTriangle,
      'x-circle': VerdorIconKind.xCircle,
      'search': VerdorIconKind.search,
      'file-code': VerdorIconKind.fileCode,
      'terminal': VerdorIconKind.terminal,
      'globe': VerdorIconKind.globe,
      'database': VerdorIconKind.database,
      'layers': VerdorIconKind.layers,
      'message-square': VerdorIconKind.messageSquare,
      'sparkles': VerdorIconKind.sparkles,
      'shield': VerdorIconKind.shield,
      'shield-check': VerdorIconKind.shield,
      'play': VerdorIconKind.play,
      'clock': VerdorIconKind.clock,
      'activity': VerdorIconKind.activity,
      'external-link': VerdorIconKind.externalLink,
    };

/// 将开放插件白名单语义图标键 [iconKey] 解析为 [VerdorIconKind]（`design/0097`）。
///
/// 自动忽略首尾空白与大小写；任何空字符串或不在 23 项白名单内的键名均确定性回落为
/// [VerdorIconKind.puzzle]。
VerdorIconKind resolvePluginTimelineIcon(String? iconKey) {
  final normalized = (iconKey ?? '').trim().toLowerCase();
  if (normalized.isEmpty) {
    return VerdorIconKind.puzzle;
  }
  return pluginTimelineIconAllowlist[normalized] ?? VerdorIconKind.puzzle;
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

// ==============================
// 私有 24x24 坐标系线性图标绘制器
// ==============================

class _VerdorIconPainter extends CustomPainter {
  const _VerdorIconPainter({
    required this.kind,
    required this.color,
    required this.strokeWidth,
  });

  final VerdorIconKind kind; // 目标绘制图标枚举。
  final Color color; // 线条描边与实心点填充色。
  final double strokeWidth; // 线条描边粗细（逻辑像素）。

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
            Offset(
              12 * s + math.cos(a) * 6.8 * s,
              12 * s + math.sin(a) * 6.8 * s,
            ),
            Offset(
              12 * s + math.cos(a) * 9.2 * s,
              12 * s + math.sin(a) * 9.2 * s,
            ),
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

      case VerdorIconKind.camera:
        canvas.drawPath(
          Path()
            ..moveTo(8.5 * s, 5 * s)
            ..lineTo(7 * s, 7.2 * s)
            ..lineTo(4.5 * s, 7.2 * s)
            ..quadraticBezierTo(2.8 * s, 7.2 * s, 2.8 * s, 9 * s)
            ..lineTo(2.8 * s, 17.5 * s)
            ..quadraticBezierTo(2.8 * s, 19.5 * s, 4.8 * s, 19.5 * s)
            ..lineTo(19.2 * s, 19.5 * s)
            ..quadraticBezierTo(21.2 * s, 19.5 * s, 21.2 * s, 17.5 * s)
            ..lineTo(21.2 * s, 9 * s)
            ..quadraticBezierTo(21.2 * s, 7.2 * s, 19.5 * s, 7.2 * s)
            ..lineTo(17 * s, 7.2 * s)
            ..lineTo(15.5 * s, 5 * s)
            ..close(),
          p,
        );
        canvas.drawCircle(pt(12, 13.2), 3.3 * s, p);

      case VerdorIconKind.image:
        canvas.drawRRect(rr(3.5, 4, 17, 16, 2.6), p);
        canvas.drawCircle(pt(8.5, 9), 1.5 * s, p);
        canvas.drawPath(
          Path()
            ..moveTo(4 * s, 17.5 * s)
            ..lineTo(9.5 * s, 12.2 * s)
            ..lineTo(13.5 * s, 15.8 * s)
            ..lineTo(16.5 * s, 13.2 * s)
            ..lineTo(20 * s, 17.5 * s),
          p,
        );

      case VerdorIconKind.paperclip:
        canvas.drawPath(
          Path()
            ..moveTo(17.5 * s, 11.2 * s)
            ..lineTo(10.8 * s, 17.9 * s)
            ..arcToPoint(
              pt(5.2, 12.3),
              radius: Radius.circular(4 * s),
              clockwise: true,
            )
            ..lineTo(13.3 * s, 4.2 * s)
            ..arcToPoint(
              pt(17.1, 8.0),
              radius: Radius.circular(2.7 * s),
              clockwise: true,
            )
            ..lineTo(9.3 * s, 15.8 * s)
            ..arcToPoint(
              pt(7.4, 13.9),
              radius: Radius.circular(1.35 * s),
              clockwise: true,
            )
            ..lineTo(14.3 * s, 7 * s),
          p,
        );

      case VerdorIconKind.redo:
        canvas.drawArc(
          Rect.fromCircle(center: pt(12, 12), radius: 7.5 * s),
          -math.pi * 0.2,
          -math.pi * 1.55,
          false,
          p,
        );
        canvas.drawPath(
          Path()
            ..moveTo(20 * s, 4.5 * s)
            ..lineTo(20 * s, 9 * s)
            ..lineTo(15.5 * s, 9 * s),
          p,
        );

      case VerdorIconKind.pause:
        canvas.drawRRect(rr(6.5, 5, 3.5, 14, 1.2), p);
        canvas.drawRRect(rr(14, 5, 3.5, 14, 1.2), p);

      case VerdorIconKind.play:
        canvas.drawPath(
          Path()
            ..moveTo(7 * s, 5 * s)
            ..lineTo(19 * s, 12 * s)
            ..lineTo(7 * s, 19 * s)
            ..close(),
          p,
        );

      case VerdorIconKind.atSign:
        canvas.drawCircle(pt(12, 12), 3.4 * s, p);
        canvas.drawPath(
          Path()
            ..moveTo(15.4 * s, 8.6 * s)
            ..lineTo(15.4 * s, 13.5 * s)
            ..arcToPoint(
              pt(20.2, 12),
              radius: Radius.circular(2.4 * s),
              clockwise: false,
            )
            ..arcToPoint(
              pt(15.8, 19.6),
              radius: Radius.circular(8.5 * s),
              largeArc: true,
              clockwise: false,
            ),
          p,
        );

      case VerdorIconKind.slashCommand:
        canvas.drawRRect(rr(3.5, 3.5, 17, 17, 4), p);
        canvas.drawLine(pt(14.6, 7.5), pt(9.4, 16.5), p);

      case VerdorIconKind.externalLink:
        canvas.drawPath(
          Path()
            ..moveTo(11 * s, 5 * s)
            ..lineTo(6 * s, 5 * s)
            ..quadraticBezierTo(4 * s, 5 * s, 4 * s, 7 * s)
            ..lineTo(4 * s, 18 * s)
            ..quadraticBezierTo(4 * s, 20 * s, 6 * s, 20 * s)
            ..lineTo(17 * s, 20 * s)
            ..quadraticBezierTo(19 * s, 20 * s, 19 * s, 18 * s)
            ..lineTo(19 * s, 13 * s),
          p,
        );
        canvas.drawPath(
          Path()
            ..moveTo(14 * s, 4 * s)
            ..lineTo(20 * s, 4 * s)
            ..lineTo(20 * s, 10 * s),
          p,
        );
        canvas.drawLine(pt(10.5, 13.5), pt(20, 4), p);

      case VerdorIconKind.bot:
        canvas.drawLine(pt(12, 3.5), pt(12, 7), p);
        canvas.drawCircle(pt(12, 3.2), 1 * s, fill);
        canvas.drawRRect(rr(4.5, 7, 15, 12.5, 3.5), p);
        canvas.drawLine(pt(2.5, 13), pt(4.5, 13), p);
        canvas.drawLine(pt(19.5, 13), pt(21.5, 13), p);
        canvas.drawCircle(pt(9.2, 12.5), 1.2 * s, fill);
        canvas.drawCircle(pt(14.8, 12.5), 1.2 * s, fill);
        canvas.drawLine(pt(9.5, 16), pt(14.5, 16), p);

      case VerdorIconKind.puzzle:
        canvas.drawPath(
          Path()
            ..moveTo(5.5 * s, 9 * s)
            ..lineTo(9.5 * s, 9 * s)
            ..arcToPoint(
              pt(14.5, 9),
              radius: Radius.circular(2.5 * s),
              clockwise: true,
            )
            ..lineTo(17.5 * s, 9 * s)
            ..quadraticBezierTo(19 * s, 9 * s, 19 * s, 10.5 * s)
            ..lineTo(19 * s, 12 * s)
            ..arcToPoint(
              pt(19, 16.5),
              radius: Radius.circular(2.25 * s),
              clockwise: true,
            )
            ..lineTo(19 * s, 18.5 * s)
            ..quadraticBezierTo(19 * s, 20 * s, 17.5 * s, 20 * s)
            ..lineTo(6.5 * s, 20 * s)
            ..quadraticBezierTo(5 * s, 20 * s, 5 * s, 18.5 * s)
            ..lineTo(5 * s, 10.5 * s)
            ..quadraticBezierTo(5 * s, 9 * s, 5.5 * s, 9 * s)
            ..close(),
          p,
        );

      case VerdorIconKind.gitPullRequest:
        canvas.drawCircle(pt(6, 6), 2.4 * s, p);
        canvas.drawCircle(pt(6, 18), 2.4 * s, p);
        canvas.drawCircle(pt(18, 18), 2.4 * s, p);
        canvas.drawLine(pt(6, 8.4), pt(6, 15.6), p);
        canvas.drawPath(
          Path()
            ..moveTo(13 * s, 6 * s)
            ..lineTo(16 * s, 6 * s)
            ..quadraticBezierTo(18 * s, 6 * s, 18 * s, 8 * s)
            ..lineTo(18 * s, 15.6 * s),
          p,
        );
        canvas.drawPath(
          Path()
            ..moveTo(15.2 * s, 3.8 * s)
            ..lineTo(13 * s, 6 * s)
            ..lineTo(15.2 * s, 8.2 * s),
          p,
        );

      case VerdorIconKind.circleDot:
        canvas.drawCircle(pt(12, 12), 8.5 * s, p);
        canvas.drawCircle(pt(12, 12), 2.1 * s, fill);

      case VerdorIconKind.checkCircle:
        canvas.drawCircle(pt(12, 12), 8.5 * s, p);
        canvas.drawPath(
          Path()
            ..moveTo(8.3 * s, 12.2 * s)
            ..lineTo(10.8 * s, 14.8 * s)
            ..lineTo(16 * s, 9.4 * s),
          p,
        );

      case VerdorIconKind.alertTriangle:
        canvas.drawPath(
          Path()
            ..moveTo(12 * s, 3.8 * s)
            ..lineTo(20.6 * s, 19.2 * s)
            ..lineTo(3.4 * s, 19.2 * s)
            ..close(),
          p,
        );
        canvas.drawLine(pt(12, 9.4), pt(12, 13.8), p);
        canvas.drawCircle(pt(12, 16.5), 1.0 * s, fill);

      case VerdorIconKind.xCircle:
        canvas.drawCircle(pt(12, 12), 8.5 * s, p);
        canvas.drawLine(pt(9.2, 9.2), pt(14.8, 14.8), p);
        canvas.drawLine(pt(14.8, 9.2), pt(9.2, 14.8), p);

      case VerdorIconKind.database:
        canvas.drawOval(
          Rect.fromCenter(center: pt(12, 6), width: 14 * s, height: 5.2 * s),
          p,
        );
        canvas.drawLine(pt(5, 6), pt(5, 18), p);
        canvas.drawLine(pt(19, 6), pt(19, 18), p);
        canvas.drawArc(
          Rect.fromCenter(center: pt(12, 12), width: 14 * s, height: 5.2 * s),
          0,
          math.pi,
          false,
          p,
        );
        canvas.drawArc(
          Rect.fromCenter(center: pt(12, 18), width: 14 * s, height: 5.2 * s),
          0,
          math.pi,
          false,
          p,
        );

      case VerdorIconKind.messageSquare:
        canvas.drawPath(
          Path()
            ..moveTo(4 * s, 6.5 * s)
            ..quadraticBezierTo(4 * s, 4.5 * s, 6 * s, 4.5 * s)
            ..lineTo(18 * s, 4.5 * s)
            ..quadraticBezierTo(20 * s, 4.5 * s, 20 * s, 6.5 * s)
            ..lineTo(20 * s, 14.5 * s)
            ..quadraticBezierTo(20 * s, 16.5 * s, 18 * s, 16.5 * s)
            ..lineTo(9 * s, 16.5 * s)
            ..lineTo(4 * s, 20 * s)
            ..close(),
          p,
        );

      case VerdorIconKind.clock:
        canvas.drawCircle(pt(12, 12), 8.5 * s, p);
        canvas.drawPath(
          Path()
            ..moveTo(12 * s, 7.2 * s)
            ..lineTo(12 * s, 12 * s)
            ..lineTo(15.6 * s, 14.2 * s),
          p,
        );

      case VerdorIconKind.activity:
        canvas.drawPath(
          Path()
            ..moveTo(2.5 * s, 12 * s)
            ..lineTo(6.2 * s, 12 * s)
            ..lineTo(9.2 * s, 4.8 * s)
            ..lineTo(14.8 * s, 19.2 * s)
            ..lineTo(17.8 * s, 12 * s)
            ..lineTo(21.5 * s, 12 * s),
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
