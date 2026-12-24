/// 纸墨轩移动端双主题语义令牌、手机端同心圆角阶梯与动效节拍（仅依赖 `widgets.dart`）。
///
/// 依据 `design/0018`、`DESIGN_PHILOSOPHY.md`、`spec/0008`、`spec/0015` 与 `spec/0020`：
/// 100% 继承桌面端日和竹影浅色（`#FAF9F5` 宣纸底 × `#1E4D3B` 幽篁竹青）与
/// 墨竹夜露暗色（`#141518` 玄黑底 × `#4A9976` 浅竹青 × `#5B84C4` 青金石底光），
/// 并收口手机端更圆润的同心曲率阶梯（`6 / 12 / 18 / 22 / 28 / pill`）。
library;

import 'package:flutter/widgets.dart';
import 'package:verdor_mobile/domain/workspace/mobile_domain_models.dart';

/// 手机端同心圆角阶梯常量（对齐 `.stitch/designs/0018/` 与 `spec/0015`）。
abstract final class MobileRadii {
  /// 微胶囊与标签圆角（`6dp`）。
  static const double micro = 6;

  /// 按钮、输入框与分段选项圆角（`12dp`）。
  static const double ctrl = 12;

  /// 内容卡片与 Diff 容器圆角（`18dp`）。
  static const double card = 18;

  /// 悬浮输入舱与无头浮层圆角（`22dp`）。
  static const double float = 22;

  /// 侧栏抽屉外缘圆角（`28dp`）。
  static const double sheet = 28;

  /// 全圆胶囊圆角（`9999dp`）。
  static const double pill = 9999;
}

/// 纸墨轩移动端双主题语义色彩与动效令牌集合。
class PaperInkTokens {
  /// 构造一套完整纸墨轩主题令牌。
  const PaperInkTokens({
    required this.brightness,
    required this.background,
    required this.sidebar,
    required this.card,
    required this.popover,
    required this.secondary,
    required this.muted,
    required this.border,
    required this.borderSubtle,
    required this.input,
    required this.foreground,
    required this.sidebarForeground,
    required this.mutedForeground,
    required this.primary,
    required this.primaryForeground,
    required this.primarySoft,
    required this.lapis,
    required this.lapisSoft,
    required this.amber,
    required this.amberSoft,
    required this.amberBorder,
    required this.destructive,
    required this.destructiveSoft,
    required this.diffAddBg,
    required this.diffAddFg,
    required this.diffDelBg,
    required this.diffDelFg,
    required this.glassBg,
    required this.popoverGlass,
    required this.scrim,
    required this.segTrack,
    required this.segThumb,
    required this.ambientOrbPrimary,
    required this.ambientOrbMid,
  });

  /// 明暗亮度标识。
  final Brightness brightness;

  /// 主画布背景色（日和 `#FAF9F5` / 墨竹 `#141518`）。
  final Color background;

  /// 侧栏与次级分组容器背景色（日和 `#F3F1EB` / 墨竹 `#0E0F12`）。
  final Color sidebar;

  /// 内容浮卡背景色（日和 `#FFFFFF` / 墨竹 `#1B1D21`）。
  final Color card;

  /// 无头浮层背景色。
  final Color popover;

  /// 柔和填充色（芯片、胶囊与输入框底）。
  final Color secondary;

  /// 静默低对比表面色。
  final Color muted;

  /// 标准 `1dp` 发丝描边色。
  final Color border;

  /// 极轻内部分隔线色。
  final Color borderSubtle;

  /// 表单输入框描边色。
  final Color input;

  /// 主正文文字色。
  final Color foreground;

  /// 侧栏次强文字色。
  final Color sidebarForeground;

  /// 弱辅助与时间文字色。
  final Color mutedForeground;

  /// 幽篁主品牌竹青色。
  final Color primary;

  /// 主色按钮上的高对比文字色。
  final Color primaryForeground;

  /// 竹青柔和底色。
  final Color primarySoft;

  /// 幽篁青金石强调色（文件芯片、新完成书脊、墨竹底光）。
  final Color lapis;

  /// 青金石柔和底色。
  final Color lapisSoft;

  /// 暖琥珀待处理/待审批语义色。
  final Color amber;

  /// 琥珀柔和提示底色。
  final Color amberSoft;

  /// 琥珀柔和描边色。
  final Color amberBorder;

  /// 拒绝或高危删除语义红。
  final Color destructive;

  /// 语义红柔和底色。
  final Color destructiveSoft;

  /// Diff 新增行底色。
  final Color diffAddBg;

  /// Diff 新增行文字色。
  final Color diffAddFg;

  /// Diff 删除行底色。
  final Color diffDelBg;

  /// Diff 删除行文字色。
  final Color diffDelFg;

  /// 半透明磨砂顶栏表面色。
  final Color glassBg;

  /// 半透明磨砂浮层表面色。
  final Color popoverGlass;

  /// 抽屉与浮层背景压暗遮罩色。
  final Color scrim;

  /// 分段控制器轨道色。
  final Color segTrack;

  /// 分段控制器选中滑块色。
  final Color segThumb;

  /// 欢迎舞台中央环境光晕核心色。
  final Color ambientOrbPrimary;

  /// 欢迎舞台环境光晕过渡色。
  final Color ambientOrbMid;

  /// 日和竹影浅色令牌（100% 对齐 `.stitch/designs/0018/verdor-mobile-framework-light.html`）。
  static const PaperInkTokens light = PaperInkTokens(
    brightness: Brightness.light,
    background: Color(0xFFFAF9F5),
    sidebar: Color(0xFFF3F1EB),
    card: Color(0xFFFFFFFF),
    popover: Color(0xFFFFFFFF),
    secondary: Color(0xFFECEAE2),
    muted: Color(0xFFECEAE2),
    border: Color(0xFFE4E1D8),
    borderSubtle: Color(0x0F1E1D1A),
    input: Color(0xFFDAD7CD),
    foreground: Color(0xFF1E1D1A),
    sidebarForeground: Color(0xFF3C3A35),
    mutedForeground: Color(0xFF6B6962),
    primary: Color(0xFF1E4D3B),
    primaryForeground: Color(0xFFFAF9F5),
    primarySoft: Color(0x181E4D3B),
    lapis: Color(0xFF1D3C6E),
    lapisSoft: Color(0x1A1D3C6E),
    amber: Color(0xFFA96E1A),
    amberSoft: Color(0x1BA96E1A),
    amberBorder: Color(0x4DA96E1A),
    destructive: Color(0xFFB84444),
    destructiveSoft: Color(0x18B84444),
    diffAddBg: Color(0x161E4D3B),
    diffAddFg: Color(0xFF1E4D3B),
    diffDelBg: Color(0x16B84444),
    diffDelFg: Color(0xFF9F3333),
    glassBg: Color(0xD6FAF9F5),
    popoverGlass: Color(0xF0FFFFFF),
    scrim: Color(0x471A1916),
    segTrack: Color(0xE0ECEAE2),
    segThumb: Color(0xFFFFFFFF),
    ambientOrbPrimary: Color(0x1C48B88A),
    ambientOrbMid: Color(0x0A62C99E),
  );

  /// 墨竹夜露暗色令牌（100% 对齐 `.stitch/designs/0018/verdor-mobile-framework-dark.html`）。
  static const PaperInkTokens dark = PaperInkTokens(
    brightness: Brightness.dark,
    background: Color(0xFF141518),
    sidebar: Color(0xFF0E0F12),
    card: Color(0xFF1B1D21),
    popover: Color(0xFF1E2025),
    secondary: Color(0xFF23262C),
    muted: Color(0xFF22252B),
    border: Color(0xFF2A2D34),
    borderSubtle: Color(0x0FFFFFFF),
    input: Color(0xFF333740),
    foreground: Color(0xFFECECE9),
    sidebarForeground: Color(0xFFCCCDCB),
    mutedForeground: Color(0xFF93969E),
    primary: Color(0xFF4A9976),
    primaryForeground: Color(0xFF0C1712),
    primarySoft: Color(0x294A9976),
    lapis: Color(0xFF5B84C4),
    lapisSoft: Color(0x295B84C4),
    amber: Color(0xFFD49B3E),
    amberSoft: Color(0x26D49B3E),
    amberBorder: Color(0x57D49B3E),
    destructive: Color(0xFFD46262),
    destructiveSoft: Color(0x26D46262),
    diffAddBg: Color(0x244A9976),
    diffAddFg: Color(0xFF8DD2B1),
    diffDelBg: Color(0x24D46262),
    diffDelFg: Color(0xFFEDA0A0),
    glassBg: Color(0xD6141518),
    popoverGlass: Color(0xF21E2025),
    scrim: Color(0x8A000000),
    segTrack: Color(0xEB22252B),
    segThumb: Color(0xFF2B2F37),
    ambientOrbPrimary: Color(0x2B5B84C4),
    ambientOrbMid: Color(0x1335538A),
  );

  /// 按当前明暗亮度返回对应纸墨轩令牌。
  static PaperInkTokens ofBrightness(Brightness brightness) =>
      brightness == Brightness.dark ? dark : light;

  /// 按用户三档主题偏好与系统亮度解析最终令牌。
  static PaperInkTokens resolve({
    required ThemePreference preference,
    required Brightness platformBrightness,
  }) {
    return switch (preference) {
      ThemePreference.light => light,
      ThemePreference.dark => dark,
      ThemePreference.system => ofBrightness(platformBrightness),
    };
  }

  /// 依据动效偏好返回实际过渡时长（精简模式下压低至 90ms 以内）。
  static Duration motionDuration(
    int standardMs,
    MotionPreference preference,
  ) {
    if (preference == MotionPreference.reduced) {
      return Duration(milliseconds: (standardMs * 0.25).round().clamp(1, 90));
    }
    return Duration(milliseconds: standardMs);
  }

  /// 返回与语义书脊状态对应的颜色（`idle` 返回透明）。
  Color spineColor(SessionSpineKind kind) {
    return switch (kind) {
      SessionSpineKind.actionRequired => amber,
      SessionSpineKind.running => primary,
      SessionSpineKind.newlyCompleted => lapis,
      SessionSpineKind.idle => const Color(0x00000000),
    };
  }

  /// 欢迎舞台中央环境光晕渐变。
  RadialGradient get ambientStageGradient => RadialGradient(
    center: const Alignment(0, -0.52),
    radius: 0.95,
    colors: <Color>[
      ambientOrbPrimary,
      ambientOrbMid,
      background.withValues(alpha: 0),
    ],
    stops: const <double>[0.0, 0.48, 0.78],
  );

  /// 标准悬浮输入舱轻投影。
  List<BoxShadow> get composerShadow => <BoxShadow>[
    BoxShadow(
      color: brightness == Brightness.dark
          ? const Color(0x7A000000)
          : const Color(0x1A1E1D1A),
      blurRadius: 24,
      offset: const Offset(0, 8),
    ),
  ];

  /// 抽屉与无头浮层阴影。
  List<BoxShadow> get floatShadow => <BoxShadow>[
    BoxShadow(
      color: brightness == Brightness.dark
          ? const Color(0xAD000000)
          : const Color(0x2E1E1D1A),
      blurRadius: 36,
      offset: const Offset(0, 14),
    ),
  ];

  // ==========================================================================
  // 过渡兼容别名（供历史组件平滑迁移至纸墨轩语义字段，零编译断裂）
  // ==========================================================================

  /// 兼容旧 `NativeTokens.canvas`。
  Color get canvas => background;

  /// 兼容旧 `NativeTokens.surface`。
  Color get surface => secondary;

  /// 兼容旧 `NativeTokens.surfaceStrong`。
  Color get surfaceStrong => border;

  /// 兼容旧 `NativeTokens.glass`。
  Color get glass => glassBg;

  /// 兼容旧 `NativeTokens.glassBorder`。
  Color get glassBorder => border;

  /// 兼容旧 `NativeTokens.textPrimary`。
  Color get textPrimary => foreground;

  /// 兼容旧 `NativeTokens.textSecondary`。
  Color get textSecondary => mutedForeground;

  /// 兼容旧 `NativeTokens.textTertiary`。
  Color get textTertiary => mutedForeground.withValues(alpha: 0.78);

  /// 兼容旧 `NativeTokens.hairline`。
  Color get hairline => border;

  /// 兼容旧 `NativeTokens.primaryActionBg`。
  Color get primaryActionBg => primary;

  /// 兼容旧 `NativeTokens.primaryActionFg`。
  Color get primaryActionFg => primaryForeground;

  /// 兼容旧 `NativeTokens.accent`。
  Color get accent => primary;

  /// 兼容旧 `NativeTokens.accentSoft`。
  Color get accentSoft => primarySoft;

  /// 兼容旧 `NativeTokens.accentText`。
  Color get accentText => primary;

  /// 兼容旧 `NativeTokens.androidPillBg`。
  Color get androidPillBg => primarySoft;

  /// 兼容旧 `NativeTokens.androidPillFg`。
  Color get androidPillFg => primary;

  /// 兼容旧 `NativeTokens.barSurface`。
  Color get barSurface => sidebar;

  /// 兼容旧 `NativeTokens.amberText`。
  Color get amberText => amber;

  /// 兼容旧 `NativeTokens.danger`。
  Color get danger => destructive;

  /// 兼容旧 `NativeTokens.dangerSoft`。
  Color get dangerSoft => destructiveSoft;

  /// 兼容旧 `NativeTokens.diffAddText`。
  Color get diffAddText => diffAddFg;

  /// 兼容旧 `NativeTokens.diffDelText`。
  Color get diffDelText => diffDelFg;

  /// 兼容旧 `NativeTokens.codeBg`。
  Color get codeBg => sidebar;

  /// 兼容旧 `NativeTokens.userBubbleBg`。
  Color get userBubbleBg => secondary;
}
