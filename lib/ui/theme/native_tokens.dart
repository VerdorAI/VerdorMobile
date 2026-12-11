/// 移动端原生浅暗双主题语义 Token（仅依赖 `widgets.dart`，零设计系统强绑定）。
///
/// 依据 `design/0018` 与 `.stitch/designs/0018/` 定稿原型：
/// 放弃桌面端暖黄纸色与重边框盒子，以系统原生纯白/深墨画布为主，
/// 仅在主选中态、在线微点与进度轨上以 ≤3% 面积点缀幽篁竹青色。
library;

import 'package:flutter/widgets.dart';

/// 移动端双主题语义色彩与圆角令牌集合。
class NativeTokens {
  /// 构造一套主题令牌。
  const NativeTokens({
    required this.brightness,
    required this.canvas,
    required this.surface,
    required this.surfaceStrong,
    required this.glass,
    required this.glassBorder,
    required this.textPrimary,
    required this.textSecondary,
    required this.textTertiary,
    required this.hairline,
    required this.primaryActionBg,
    required this.primaryActionFg,
    required this.accent,
    required this.accentSoft,
    required this.accentText,
    required this.androidPillBg,
    required this.androidPillFg,
    required this.barSurface,
    required this.amber,
    required this.amberSoft,
    required this.amberText,
    required this.danger,
    required this.diffAddBg,
    required this.diffAddText,
    required this.diffDelBg,
    required this.diffDelText,
    required this.codeBg,
    required this.userBubbleBg,
  });

  /// 明暗模式标识。
  final Brightness brightness;

  /// 主画布背景色。
  final Color canvas;

  /// 无边框柔和次级表面色。
  final Color surface;

  /// 选中或强调态表面色。
  final Color surfaceStrong;

  /// 悬浮液态毛玻璃半透明表面色。
  final Color glass;

  /// 悬浮玻璃极细微描边。
  final Color glassBorder;

  /// 主正文文字色。
  final Color textPrimary;

  /// 次级说明文字色。
  final Color textSecondary;

  /// 弱辅助与时间戳文字色。
  final Color textTertiary;

  /// 极淡发丝分割线。
  final Color hairline;

  /// 主行动按钮填充色（浅墨黑 / 暗暖白）。
  final Color primaryActionBg;

  /// 主行动按钮文字色。
  final Color primaryActionFg;

  /// 幽篁克制品牌竹青色（在线点 / 勾选态 / 进度轨）。
  final Color accent;

  /// 竹青柔和底色。
  final Color accentSoft;

  /// 高对比竹青文字色。
  final Color accentText;

  /// Android 策略底栏选中药丸背景色。
  final Color androidPillBg;

  /// Android 策略底栏选中图标文字色。
  final Color androidPillFg;

  /// 贴边底栏（HarmonyOS `Tabs` / Android 策略底栏）表面底色。
  final Color barSurface;

  /// 待审批提醒暖琥珀色。
  final Color amber;

  /// 待审批柔和提示底色。
  final Color amberSoft;

  /// 待审批文字色。
  final Color amberText;

  /// 拒绝或删除语义红。
  final Color danger;

  /// Diff 新增行柔和底色。
  final Color diffAddBg;

  /// Diff 新增行文字色。
  final Color diffAddText;

  /// Diff 删除行柔和底色。
  final Color diffDelBg;

  /// Diff 删除行文字色。
  final Color diffDelText;

  /// 代码块与命令槽底色。
  final Color codeBg;

  /// 用户消息柔和胶囊底色。
  final Color userBubbleBg;

  /// 浅色原生极简令牌（纯白通透 + 柔灰分组 + 深竹青点缀）。
  static const NativeTokens light = NativeTokens(
    brightness: Brightness.light,
    canvas: Color(0xFFFFFFFF),
    surface: Color(0xFFF5F5F7),
    surfaceStrong: Color(0xFFEAEAEF),
    glass: Color(0xD1FFFFFF),
    glassBorder: Color(0x12000000),
    textPrimary: Color(0xFF111111),
    textSecondary: Color(0xFF66666E),
    textTertiary: Color(0xFF9898A0),
    hairline: Color(0x10000000),
    primaryActionBg: Color(0xFF111111),
    primaryActionFg: Color(0xFFFFFFFF),
    accent: Color(0xFF1E5641),
    accentSoft: Color(0x1A1E5641),
    accentText: Color(0xFF174634),
    androidPillBg: Color(0xFFD8EBE2),
    androidPillFg: Color(0xFF164533),
    barSurface: Color(0xFFF6F8F7),
    amber: Color(0xFFB4690E),
    amberSoft: Color(0xFFFDF5E9),
    amberText: Color(0xFF8E5209),
    danger: Color(0xFFC23B3B),
    diffAddBg: Color(0x171E5641),
    diffAddText: Color(0xFF174634),
    diffDelBg: Color(0x17C23B3B),
    diffDelText: Color(0xFF9E2A2A),
    codeBg: Color(0xFFF7F7F9),
    userBubbleBg: Color(0xFFF2F2F5),
  );

  /// 暗色原生 OLED 极简令牌（深墨黑 + 暗液态玻璃 + 青瓷竹绿点缀）。
  static const NativeTokens dark = NativeTokens(
    brightness: Brightness.dark,
    canvas: Color(0xFF0C0D11),
    surface: Color(0xFF161820),
    surfaceStrong: Color(0xFF222633),
    glass: Color(0xD1161820),
    glassBorder: Color(0x17FFFFFF),
    textPrimary: Color(0xFFF3F3F1),
    textSecondary: Color(0xFF979BA6),
    textTertiary: Color(0xFF636875),
    hairline: Color(0x13FFFFFF),
    primaryActionBg: Color(0xFFF3F3F1),
    primaryActionFg: Color(0xFF0C0D11),
    accent: Color(0xFF4A9976),
    accentSoft: Color(0x294A9976),
    accentText: Color(0xFF6CC49B),
    androidPillBg: Color(0x384A9976),
    androidPillFg: Color(0xFF87D9B3),
    barSurface: Color(0xFF12141A),
    amber: Color(0xFFD99B43),
    amberSoft: Color(0x21D99B43),
    amberText: Color(0xFFE8B568),
    danger: Color(0xFFE06666),
    diffAddBg: Color(0x244A9976),
    diffAddText: Color(0xFF7ED4AC),
    diffDelBg: Color(0x24E06666),
    diffDelText: Color(0xFFF09292),
    codeBg: Color(0xFF13151C),
    userBubbleBg: Color(0xFF1A1D26),
  );

  /// 按当前明暗亮度返回对应令牌集。
  static NativeTokens ofBrightness(Brightness brightness) =>
      brightness == Brightness.dark ? dark : light;

  /// 错误或高危提示柔和底色（复用删除差异底色保持克制视觉）。
  Color get dangerSoft => diffDelBg;
}
