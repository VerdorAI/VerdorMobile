/// 幽篁移动端双配色四态语义令牌、手机端同心圆角阶梯与动效节拍（仅依赖 `widgets.dart`）。
///
/// 依据 `design/0083`、`design/0018`、`DESIGN_PHILOSOPHY.md`、`spec/0008`、`spec/0015` 与 `spec/0020`：
/// - 全面清退早期纸墨轩墨绿双主题，与桌面端 1:1 同源落地「琴漆朱批（默认：素笺 / 漆夜）」与
///   「月下竹影（月白 / 夜黛）」正交四态色板；
/// - 落实「主色 [VerdorThemeTokens.primary] / 选中强调色 [VerdorThemeTokens.emphasis] /
///   副色 [VerdorThemeTokens.lapis] / 固定完成绿 [VerdorThemeTokens.done] /
///   独立行内代码色 [VerdorThemeTokens.inlineCodeFg]」五维语义分流；
/// - 收口手机端更圆润的同心曲率阶梯（`6 / 12 / 18 / 22 / 28 / pill`），并导出
///   [PaperInkTokens] 类型兼容别名以确保全仓平滑演进。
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

/// 兼容存量组件引用的历史类型别名。
typedef PaperInkTokens = VerdorThemeTokens;

/// 幽篁移动端双配色 × 明暗四态语义色彩与动效令牌集合。
class VerdorThemeTokens {
  /// 构造一套完整四态主题令牌。
  const VerdorThemeTokens({
    required this.palette,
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
    required this.emphasis,
    required this.emphasisSoft,
    required this.lapis,
    required this.lapisSoft,
    required this.plum,
    required this.done,
    required this.doneSoft,
    required this.inlineCodeFg,
    required this.inlineCodeBg,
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

  /// 所属配色方案（`qinqi` 琴漆朱批 / `moon` 月下竹影）。
  final ColorPalette palette;

  /// 明暗基调标识。
  final Brightness brightness;

  /// 92% 主画布背景色。
  final Color background;

  /// 左翼侧栏与分组次级容器背景色。
  final Color sidebar;

  /// 卡片、输入舱与设置分组卡背景色。
  final Color card;

  /// 无头浮层实底基准色。
  final Color popover;

  /// 用户消息底块与中性胶囊表面色（严禁在其上二次叠放半透明 `*Soft`）。
  final Color secondary;

  /// 静默低对比表面色。
  final Color muted;

  /// 标准 `1dp` 发丝描边色。
  final Color border;

  /// 组内极轻内部分隔线色。
  final Color borderSubtle;

  /// 表单输入框描边与关态开关轨道色。
  final Color input;

  /// 主正文文字色。
  final Color foreground;

  /// 侧栏次强文字与底栏图标色。
  final Color sidebarForeground;

  /// 弱辅助说明与时间文字色。
  final Color mutedForeground;

  /// 主动作实心填充、开启态开关轨道、输入光标与运行中会话书脊色。
  final Color primary;

  /// 实心主动作按钮上的高对比文字色（WCAG 对比度 `>= 8.36:1`）。
  final Color primaryForeground;

  /// 主色淡染底色（仅配运行态脉冲使用）。
  final Color primarySoft;

  /// 选中描边、选中文字、无头菜单勾选与可点击文字动作强调色（漆夜取黛 `#86A6D6`）。
  final Color emphasis;

  /// 选中浅底与文本选区高亮色（置于四类承载表面上与 [emphasis] 对比度 `>= 5.19:1`）。
  final Color emphasisSoft;

  /// 副强调色（琴漆朱批取朱批、月下竹影取竹黄；专用于 `@` 文件引用芯片与待审阅提示）。
  final Color lapis;

  /// 副强调色柔和底色。
  final Color lapisSoft;

  /// 绛紫语义色（浅 `#6A4F7C` / 深 `#C4A3D6`，与桌面端 `--verdor-plum` 1:1 对齐，
  /// 用于上下文窗口「系统指令」分类等六色语义分流，对齐 `design/0095`）。
  final Color plum;

  /// 全配色恒定固定完成绿（浅 `#14652E` / 深 `#56C46B`；新完成书脊与已审阅状态）。
  final Color done;

  /// 固定完成绿柔和底色。
  final Color doneSoft;

  /// Markdown 反引号行内代码文字色（琴漆取黛、月下取竹黄）。
  final Color inlineCodeFg;

  /// Markdown 反引号行内代码柔和底色。
  final Color inlineCodeBg;

  /// 待审批与告警语义色（金徽 / 柿漆）。
  final Color amber;

  /// 待审批柔和提示底色。
  final Color amberSoft;

  /// 待审批细描边色。
  final Color amberBorder;

  /// 拒绝、移除或高危阻断语义红（胭脂 / 朱砂）。
  final Color destructive;

  /// 危险动作柔和底色（置于含 [popover] 在内的四类承载表面上对比度 `>= 4.51:1`）。
  final Color destructiveSoft;

  /// Diff 新增行底色（全配色固定绿淡染）。
  final Color diffAddBg;

  /// Diff 新增行文字与 `+N` 统计色（全配色固定绿）。
  final Color diffAddFg;

  /// Diff 删除行底色。
  final Color diffDelBg;

  /// Diff 删除行文字与 `-M` 统计色。
  final Color diffDelFg;

  /// 半透明磨砂顶栏表面色。
  final Color glassBg;

  /// 半透明磨砂无头浮层表面色。
  final Color popoverGlass;

  /// 抽屉与浮层背景压暗遮罩色。
  final Color scrim;

  /// 分段控制器轨道底色。
  final Color segTrack;

  /// 分段控制器选中滑块实底色。
  final Color segThumb;

  /// 欢迎舞台中央环境光晕核心色（零绿色底光）。
  final Color ambientOrbPrimary;

  /// 欢迎舞台环境光晕过渡色。
  final Color ambientOrbMid;

  // ==============================
  // 四态编译期标准色板单例
  // ==============================

  /// 琴漆朱批 · 素笺（默认浅色：素笺 `#F7F6F3` × 浓墨 `#23211E` × 朱批 `#A43E28`）。
  static const VerdorThemeTokens qinqiLight = VerdorThemeTokens(
    palette: ColorPalette.qinqi,
    brightness: Brightness.light,
    background: Color(0xFFF7F6F3),
    sidebar: Color(0xFFEFEEEA),
    card: Color(0xFFFDFDFB),
    popover: Color(0xFFFFFFFF),
    secondary: Color(0xFFEBEAE5),
    muted: Color(0xFFEBEAE5),
    border: Color(0xFFE3E1DB),
    borderSubtle: Color(0x0F1C1B19),
    input: Color(0xFFD6D4CD),
    foreground: Color(0xFF1C1B19),
    sidebarForeground: Color(0xFF3A3936),
    mutedForeground: Color(0xFF5F5D58),
    primary: Color(0xFF23211E),
    primaryForeground: Color(0xFFF7F6F3),
    primarySoft: Color(0x1A23211E),
    emphasis: Color(0xFF23211E),
    emphasisSoft: Color(0x1A23211E),
    lapis: Color(0xFFA43E28),
    lapisSoft: Color(0x1AA43E28),
    plum: Color(0xFF6A4F7C),
    done: Color(0xFF14652E),
    doneSoft: Color(0x1A14652E),
    inlineCodeFg: Color(0xFF36598B),
    inlineCodeBg: Color(0x173C6194),
    amber: Color(0xFF855712),
    amberSoft: Color(0x1C855712),
    amberBorder: Color(0x4D855712),
    destructive: Color(0xFFA3303F),
    destructiveSoft: Color(0x1AA3303F),
    diffAddBg: Color(0x1A14652E),
    diffAddFg: Color(0xFF14652E),
    diffDelBg: Color(0x14A3303F),
    diffDelFg: Color(0xFF93293A),
    glassBg: Color(0xD6F7F6F3),
    popoverGlass: Color(0xF0FFFFFF),
    scrim: Color(0x471C1B19),
    segTrack: Color(0xE0EBEAE5),
    segThumb: Color(0xFFFFFFFF),
    ambientOrbPrimary: Color(0x0C23211E),
    ambientOrbMid: Color(0x0623211E),
  );

  /// 琴漆朱批 · 漆夜（默认深色：漆夜 `#141413` × 象牙丝弦 `#D4CFC4` × 黛色强调 `#86A6D6` × 朱批 `#E58266`）。
  static const VerdorThemeTokens qinqiDark = VerdorThemeTokens(
    palette: ColorPalette.qinqi,
    brightness: Brightness.dark,
    background: Color(0xFF141413),
    sidebar: Color(0xFF0E0E0D),
    card: Color(0xFF1B1B19),
    popover: Color(0xFF1F1F1D),
    secondary: Color(0xFF242422),
    muted: Color(0xFF222220),
    border: Color(0xFF2B2B28),
    borderSubtle: Color(0x0FFFFFFF),
    input: Color(0xFF353531),
    foreground: Color(0xFFEAE8E3),
    sidebarForeground: Color(0xFFCAC8C2),
    mutedForeground: Color(0xFF97948D),
    primary: Color(0xFFD4CFC4),
    primaryForeground: Color(0xFF161513),
    primarySoft: Color(0x24D4CFC4),
    emphasis: Color(0xFF86A6D6),
    emphasisSoft: Color(0x2486A6D6),
    lapis: Color(0xFFE58266),
    lapisSoft: Color(0x24E58266),
    plum: Color(0xFFC4A3D6),
    done: Color(0xFF56C46B),
    doneSoft: Color(0x2656C46B),
    inlineCodeFg: Color(0xFFA9C1E6),
    inlineCodeBg: Color(0x2486A6D6),
    amber: Color(0xFFD9A24D),
    amberSoft: Color(0x24D9A24D),
    amberBorder: Color(0x57D9A24D),
    destructive: Color(0xFFE26A7A),
    destructiveSoft: Color(0x1AE26A7A),
    diffAddBg: Color(0x2656C46B),
    diffAddFg: Color(0xFF56C46B),
    diffDelBg: Color(0x24E26A7A),
    diffDelFg: Color(0xFFF0A5AF),
    glassBg: Color(0xD6141413),
    popoverGlass: Color(0xF21F1F1D),
    scrim: Color(0x8A000000),
    segTrack: Color(0xEB222220),
    segThumb: Color(0xFF2E2E2B),
    ambientOrbPrimary: Color(0x10E8E5DE),
    ambientOrbMid: Color(0x06E8E5DE),
  );

  /// 月下竹影 · 月白（浅色：月白 `#F6F5F1` × 黛 `#2D4A6B` × 竹黄 `#7F5A20`）。
  static const VerdorThemeTokens moonLight = VerdorThemeTokens(
    palette: ColorPalette.moon,
    brightness: Brightness.light,
    background: Color(0xFFF6F5F1),
    sidebar: Color(0xFFEEEDE8),
    card: Color(0xFFFCFBF9),
    popover: Color(0xFFFFFFFF),
    secondary: Color(0xFFEAE8E2),
    muted: Color(0xFFEAE8E2),
    border: Color(0xFFE2E0D9),
    borderSubtle: Color(0x0F1D1E22),
    input: Color(0xFFD6D3CA),
    foreground: Color(0xFF1D1E22),
    sidebarForeground: Color(0xFF3A3B40),
    mutedForeground: Color(0xFF5D5E64),
    primary: Color(0xFF2D4A6B),
    primaryForeground: Color(0xFFF6F5F1),
    primarySoft: Color(0x1C2D4A6B),
    emphasis: Color(0xFF2D4A6B),
    emphasisSoft: Color(0x1C2D4A6B),
    lapis: Color(0xFF7F5A20),
    lapisSoft: Color(0x1C7F5A20),
    plum: Color(0xFF6A4F7C),
    done: Color(0xFF14652E),
    doneSoft: Color(0x1A14652E),
    inlineCodeFg: Color(0xFF7A561F),
    inlineCodeBg: Color(0x1A7F5A20),
    amber: Color(0xFF944A22),
    amberSoft: Color(0x1C944A22),
    amberBorder: Color(0x4D944A22),
    destructive: Color(0xFFAE3A3A),
    destructiveSoft: Color(0x17AE3A3A),
    diffAddBg: Color(0x1A14652E),
    diffAddFg: Color(0xFF14652E),
    diffDelBg: Color(0x14AE3A3A),
    diffDelFg: Color(0xFF9C3030),
    glassBg: Color(0xD6F6F5F1),
    popoverGlass: Color(0xF0FFFFFF),
    scrim: Color(0x471D1E22),
    segTrack: Color(0xE0EAE8E2),
    segThumb: Color(0xFFFFFFFF),
    ambientOrbPrimary: Color(0x122D4A6B),
    ambientOrbMid: Color(0x085A78A0),
  );

  /// 月下竹影 · 夜黛（深色：夜色 `#121419` × 月魄 `#A3B8DA` × 竹黄 `#D4AF6E`）。
  static const VerdorThemeTokens moonDark = VerdorThemeTokens(
    palette: ColorPalette.moon,
    brightness: Brightness.dark,
    background: Color(0xFF121419),
    sidebar: Color(0xFF0D0E12),
    card: Color(0xFF181A20),
    popover: Color(0xFF1C1E25),
    secondary: Color(0xFF20232A),
    muted: Color(0xFF1E2128),
    border: Color(0xFF272A32),
    borderSubtle: Color(0x0FFFFFFF),
    input: Color(0xFF30343D),
    foreground: Color(0xFFE6E7EA),
    sidebarForeground: Color(0xFFC7C9CE),
    mutedForeground: Color(0xFF8F939C),
    primary: Color(0xFFA3B8DA),
    primaryForeground: Color(0xFF10151F),
    primarySoft: Color(0x24A3B8DA),
    emphasis: Color(0xFFA3B8DA),
    emphasisSoft: Color(0x24A3B8DA),
    lapis: Color(0xFFD4AF6E),
    lapisSoft: Color(0x24D4AF6E),
    plum: Color(0xFFC4A3D6),
    done: Color(0xFF56C46B),
    doneSoft: Color(0x2656C46B),
    inlineCodeFg: Color(0xFFE0C28A),
    inlineCodeBg: Color(0x21D4AF6E),
    amber: Color(0xFFE3905F),
    amberSoft: Color(0x24E3905F),
    amberBorder: Color(0x57E3905F),
    destructive: Color(0xFFE46C6C),
    destructiveSoft: Color(0x1AE46C6C),
    diffAddBg: Color(0x2656C46B),
    diffAddFg: Color(0xFF56C46B),
    diffDelBg: Color(0x24E46C6C),
    diffDelFg: Color(0xFFF0A3A3),
    glassBg: Color(0xD6121419),
    popoverGlass: Color(0xF21C1E25),
    scrim: Color(0x8A000000),
    segTrack: Color(0xEB1E2128),
    segThumb: Color(0xFF282C35),
    ambientOrbPrimary: Color(0x21A3B8DA),
    ambientOrbMid: Color(0x0D6E87B4),
  );

  /// 默认浅色静态快捷入口（琴漆朱批 · 素笺，保持存量测试与调用兼容）。
  static const VerdorThemeTokens light = qinqiLight;

  /// 默认深色静态快捷入口（琴漆朱批 · 漆夜，保持存量测试与调用兼容）。
  static const VerdorThemeTokens dark = qinqiDark;

  // ==============================
  // 公开解析、动效与派生视觉方法
  // ==============================

  /// 按指定 [palette] 与显式 [brightness] 精确获取四态令牌之一。
  static VerdorThemeTokens of({
    required ColorPalette palette,
    required Brightness brightness,
  }) {
    return switch ((palette, brightness)) {
      (ColorPalette.qinqi, Brightness.light) => qinqiLight,
      (ColorPalette.qinqi, Brightness.dark) => qinqiDark,
      (ColorPalette.moon, Brightness.light) => moonLight,
      (ColorPalette.moon, Brightness.dark) => moonDark,
    };
  }

  /// 按当前明暗亮度返回对应配色的令牌（缺省取默认配色 `qinqi`）。
  static VerdorThemeTokens ofBrightness(
    Brightness brightness, {
    ColorPalette palette = ColorPalette.qinqi,
  }) => of(palette: palette, brightness: brightness);

  /// 按用户三档明暗偏好、双配色偏好与系统平台亮度解析最终生效令牌。
  static VerdorThemeTokens resolve({
    required ThemePreference preference,
    required Brightness platformBrightness,
    ColorPalette palette = ColorPalette.qinqi,
  }) {
    final effectiveBrightness = switch (preference) {
      ThemePreference.light => Brightness.light,
      ThemePreference.dark => Brightness.dark,
      ThemePreference.system => platformBrightness,
    };
    return of(palette: palette, brightness: effectiveBrightness);
  }

  /// 依据动效偏好返回实际过渡时长（精简模式下压低至 90ms 以内）。
  static Duration motionDuration(int standardMs, MotionPreference preference) {
    if (preference == MotionPreference.reduced) {
      return Duration(milliseconds: (standardMs * 0.25).round().clamp(1, 90));
    }
    return Duration(milliseconds: standardMs);
  }

  /// 返回与语义书脊状态对应的颜色（`newlyCompleted` 恒定返回固定绿 [done]）。
  Color spineColor(SessionSpineKind kind) {
    return switch (kind) {
      SessionSpineKind.actionRequired => amber,
      SessionSpineKind.running => primary,
      SessionSpineKind.newlyCompleted => done,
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
          : const Color(0x1A1C1B19),
      blurRadius: 24,
      offset: const Offset(0, 8),
    ),
  ];

  /// 抽屉与无头浮层阴影。
  List<BoxShadow> get floatShadow => <BoxShadow>[
    BoxShadow(
      color: brightness == Brightness.dark
          ? const Color(0xAD000000)
          : const Color(0x2E1C1B19),
      blurRadius: 36,
      offset: const Offset(0, 14),
    ),
  ];

  // ==============================
  // 过渡兼容别名（按三分语义精确分流）
  // ==============================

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

  /// 兼容旧 `NativeTokens.primaryActionBg`（实心主动作保持 [primary]）。
  Color get primaryActionBg => primary;

  /// 兼容旧 `NativeTokens.primaryActionFg`。
  Color get primaryActionFg => primaryForeground;

  /// 兼容旧 `NativeTokens.accent`（非实心强调分流至 [emphasis]）。
  Color get accent => emphasis;

  /// 兼容旧 `NativeTokens.accentSoft`（选中浅底分流至 [emphasisSoft]）。
  Color get accentSoft => emphasisSoft;

  /// 兼容旧 `NativeTokens.accentText`（强调文字分流至 [emphasis]）。
  Color get accentText => emphasis;

  /// 兼容旧 `NativeTokens.androidPillBg`。
  Color get androidPillBg => emphasisSoft;

  /// 兼容旧 `NativeTokens.androidPillFg`。
  Color get androidPillFg => emphasis;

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

/// 向全应用路由与顶层无头浮层实时广播当前生效 [VerdorThemeTokens] 的继承作用域。
class VerdorThemeScope extends InheritedWidget {
  /// 构造主题令牌作用域。
  const VerdorThemeScope({
    super.key,
    required this.tokens,
    required super.child,
  });

  /// 当前实时解析生效的四态主题令牌。
  final VerdorThemeTokens tokens;

  /// 响应式订阅最近的 [VerdorThemeScope]；若独立组件测试未挂载根作用域，
  /// 则在系统平台明暗变化时按 [fallback] 的配色自动派生对应深浅色令牌。
  static VerdorThemeTokens maybeOf(
    BuildContext context, {
    VerdorThemeTokens? fallback,
  }) {
    final scope = context
        .dependOnInheritedWidgetOfExactType<VerdorThemeScope>();
    if (scope != null) {
      return scope.tokens;
    }
    if (fallback != null) {
      final platformBrightness = MediaQuery.maybePlatformBrightnessOf(context);
      if (platformBrightness != null &&
          platformBrightness != fallback.brightness) {
        return VerdorThemeTokens.of(
          palette: fallback.palette,
          brightness: platformBrightness,
        );
      }
      return fallback;
    }
    final brightness =
        MediaQuery.maybePlatformBrightnessOf(context) ?? Brightness.light;
    return VerdorThemeTokens.ofBrightness(brightness);
  }

  @override
  bool updateShouldNotify(VerdorThemeScope oldWidget) =>
      tokens != oldWidget.tokens;
}
