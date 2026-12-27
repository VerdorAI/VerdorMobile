<!-- init-deep:synced@8bedd4a -->

# lib/ui · 知识索引

## 概述

幽篁移动端共享视觉与交互原语层，承载琴漆朱批 × 月下竹影双配色四态语义令牌、矢量徽标与线性图标库、无头一体式浮层与实况胶囊、三端平台壳层与桌面同构三栏手势物理壳层，以及纯 `widgets.dart` 跨端共享渲染器。

## 目录结构

```text
lib/ui/
├── theme/
│   └── paper_ink_tokens.dart       # VerdorThemeTokens（兼容别名 PaperInkTokens）、MobileRadii、VerdorThemeScope
├── icons/
│   └── verdor_icons.dart           # VerdorBrandBadge（5 枚多色 SVG）、VerdorWordmark、VerdorIcon（35 枚 1.75px 线性图标）
├── overlays/
│   ├── headless_popover.dart       # HeadlessPopoverShell、HeadlessMenuAction、showHeadlessPopover、showAdaptiveContextMenu
│   ├── appearance_pickers.dart     # MobileThemePickerGrid、MobilePalettePickerGrid、MobileAppearanceQuickPanel、showAppearanceQuickPopover
│   ├── in_app_live_capsule.dart    # InAppLiveCapsule（系统实况窗不可用时的常驻暗底顶部降级胶囊）
│   └── plugin_overlay_host.dart    # PluginOverlayHost（前景安全区可拖拽贴边弹簧浮标，避让键盘与 DockedRimTray，多插件长按轮换，纯回调上报）
├── shell/
│   ├── tri_pane_gesture_shell.dart # TriPaneGestureShell、TriPanePosition、TriPaneLayoutMath（三栏水平手势 + 宽屏折痕避让）
│   ├── adaptive_shell.dart         # AdaptiveShellStyle、resolveDefaultShellStyle、AdaptiveSwitch（唯一引入 cupertino_ui 的 UI 文件）
│   └── liquid_glass.dart           # LiquidGlassSurface（纯 dart:ui ImageFilter.compose 光学折射玻璃表面）
└── renderers/                      # 纯 widgets.dart 跨端共享交互渲染器（见下层索引）
```

## 导航指南

| 任务 | 位置 | 说明 |
| --- | --- | --- |
| 修改双配色四态色板、同心圆角或精简动效时长 | `theme/paper_ink_tokens.dart` | `qinqiLight` / `qinqiDark` / `moonLight` / `moonDark`、`MobileRadii`、`VerdorThemeTokens.motionDuration` |
| 新增品牌徽标或线性功能图标 | `icons/verdor_icons.dart` | `VerdorBrandBadge` 映射 `assets/icons/*.svg`；`VerdorIconKind` + `_VerdorIconPainter`（24×24 坐标系） |
| 调整无头浮层磨砂外壳、遮罩或上下文菜单样式 | `overlays/headless_popover.dart` | 单层 `HeadlessPopoverShell`，经 `VerdorThemeScope.maybeOf` 实时响应主题切换 |
| 修改主题/配色缩略图选择卡或底栏长按外观浮层 | `overlays/appearance_pickers.dart` | `MobileThemePickerGrid`（跟随系统对角斜切）、`MobilePalettePickerGrid`、`showAppearanceQuickPopover` |
| 调整应用内实况降级胶囊样式 | `overlays/in_app_live_capsule.dart` | 固定采样当前配色暗态令牌（`Brightness.dark`），杜绝浅色模式下黑底浓墨字冲突 |
| 修改前景安全区插件悬浮贴边浮标 | `overlays/plugin_overlay_host.dart` | 纯 `widgets.dart` 贴边弹簧吸附、避让软键盘与 `DockedRimTray`，退后台停帧零刷新 |
| 调整三栏手势物理参数、右翼全屏行为或宽屏折痕布局 | `shell/tri_pane_gesture_shell.dart` | `TriPaneLayoutMath` 确定性纯函数与 `TriPaneGestureShell` |
| 修改平台自适应开关或壳层判定策略 | `shell/adaptive_shell.dart` | iOS/macOS 走 `CupertinoSwitch`，HarmonyOS/Android 走纯 `widgets.dart` 胶囊开关 |
| 修改 Markdown、过程轨、顶沿托盘、Diff、终端或趋势图 | `./renderers/INITDEEP.md` | 详见下层渲染器知识索引 |

## 约定

- **严格隔离 `cupertino_ui` 与零 MD3**：全 `lib/ui/` 严禁导入 `material_ui`、`flutter/material.dart`、`flutter/cupertino.dart`；`cupertino_ui` **仅允许**在 `lib/ui/shell/`（当前仅 `adaptive_shell.dart`）引入，`theme/`、`icons/`、`overlays/`、`renderers/` 一律禁引（`make check-boundaries` 门禁）。
- **零向上层反向依赖**：`lib/ui/` 严禁导入 `features/`、`data/`、`transport/`、`platform/`（仅可依赖 `core/`、`domain/` 与本层内模块）。
- **五维色彩语义分流（`design/0083`）**：
  - `primary`：主动作实心填充、开启开关轨道、光标、运行中书脊；
  - `emphasis` / `emphasisSoft`：选中描边与文字、菜单勾选、可点击文字强调（漆夜取黛 `#86A6D6`）；
  - `lapis` / `lapisSoft`：副强调色（琴漆取朱批、月下取竹黄），专用于 `@` 文件引用芯片与待审阅提示；
  - `done` / `doneSoft`：全配色恒定固定完成绿（浅 `#14652E` / 深 `#56C46B`），用于新完成书脊、已审阅与 Diff 新增；
  - `inlineCodeFg` / `inlineCodeBg`：Markdown 行内代码独立语义色。
- **右翼 `100%` 全屏铺满铁律**：`TriPaneGestureShell` 展开右翼时严格铺满视口——零圆角、零边框、零阴影、零遮罩、零视觉把手；中屏仅作 `-0.28×` 纯水平视差且缩放恒为 `1.0`、圆角恒为 `0.0`；右翼最左缘挂载 `22dp` 透明返回热区避免与内部横向滚动冲突。
- **零套娃玻璃边框**：外观快选等动态换肤浮层统一复用单层 `HeadlessPopoverShell` + 透明路由 `barrierColor`，避免内外双层卡片残留旧主题白框。

## 反模式

- 在 `lib/ui/overlays/`、`lib/ui/theme/` 或 `lib/ui/icons/` 中引入 `cupertino_ui`，触发 `make check-boundaries` 阻断。
- 在 `secondary` 中性底块上二次叠放半透明 `*Soft` 色彩，或写死旧版纸墨轩墨绿 Hex。
- 在右翼 `FullScreenWorkspacePane` 外侧增加圆角、阴影、遮罩或模拟底部 Sheet 拖拽横条。
- 在 `lib/ui/` 组件内部直接读取 Riverpod Provider 或调用 gRPC 仓储（必须通过构造参数与回调解耦）。
- 使用 Emoji 替代 `VerdorIcon` / `VerdorBrandBadge` 功能图标（违反 `spec/0007`）。

## 调试路径

1. **先跑边界静态巡检**：运行 `make check-boundaries`，校验 `cupertino_ui` 隔离、零 `material_ui` 与 `lib/ui/` 零反向依赖。
2. **验证三栏手势数学与全屏工作区**：运行 `flutter test test/widget/tri_pane_math_and_theme_test.dart test/widget/tri_pane_fullscreen_workspace_test.dart`。
3. **验证双配色四态切换与浮层实时换肤**：运行 `flutter test test/widget/dual_palette_switching_and_renderers_test.dart test/widget/preferences_hydration_and_popover_theme_test.dart`。
4. **核对视觉定稿基线**：调整布局、圆角或色值前对照 `../VerdorDocument/.stitch/designs/0018/` 定稿原型与 `design/0083`。

## 引用

- [lib/ui/renderers · 知识索引](./renderers/INITDEEP.md) — 跨端纯 `widgets.dart` 共享交互渲染器（Markdown / 过程轨 / 顶沿托盘 / Diff / `xterm/core.dart` 终端 / `fl_chart` 单点图表）
