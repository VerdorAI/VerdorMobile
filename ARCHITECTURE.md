# VerdorMobile 架构总览

权威架构来源：[`VerdorDocument/engineering/design/0018-mobile-project-architecture.md`](../VerdorDocument/engineering/design/0018-mobile-project-architecture.md) · [`design/0083-mobile-dual-palette-theme-system-and-switching-design.md`](../VerdorDocument/engineering/design/0083-mobile-dual-palette-theme-system-and-switching-design.md)。

## 1. 八层单向依赖边界

```text
app/* -> features/* -> data/* -> transport/* -> core/gen/*
                             -> platform/*   -> core/errors/*
                    -> domain/*              -> core/utils/*
                    -> ui/shell/*     -> ui/theme/* + (cupertino_ui 仅限壳层)
                    -> ui/renderers/* -> ui/theme/* + ui/icons/* + package:flutter/widgets.dart
                    -> ui/overlays/*  -> ui/theme/* + ui/icons/* + package:flutter/widgets.dart
```

- `lib/domain/`：**严禁导入 `package:flutter/*`**，纯 Dart 实现时间线 `seq` 归并、审批 `First-Decision-Wins`、计划步骤归约（8 工具名 + 5 态 + M06 空数组清空）、`verdor://` 白名单校验（`design/0047`）、四态语义书脊与多机摘要缓存，`dart test test/unit/` 毫秒级回归。
- `lib/ui/renderers/` 与 `lib/ui/overlays/`：**仅允许导入 `package:flutter/widgets.dart`**（与 `xterm/core.dart`），禁止引入 `material_ui`、`cupertino_ui` 或任何业务仓储，确保三端视觉与触控状态机完全一致。
- `lib/ui/shell/`：承载桌面同构三栏手势物理壳层 [TriPaneGestureShell](./lib/ui/shell/tri_pane_gesture_shell.dart) 与平台自适应开关 [AdaptiveSwitch](./lib/ui/shell/adaptive_shell.dart)（唯一允许引入 `cupertino_ui` 的 UI 目录）。
- `lib/platform/`：三端原生桥接收敛至六大抽象端口（`SecureStoragePort`、`BiometricPort`、`LiveActivityPort`、`QrScannerPort`、`PushPort`、`SystemLinkPort`），原生权限或权益受限时全部自动平滑降级。

## 2. 两段式直觉拓扑 × 桌面三栏手势同构

1. **启动落地页（`/` · `HubScreen`）**：
   - 未登录中继时以非阻塞内联引导卡替代旧强制登录页，随时可扫码配对或进入二级设置页；
   - 聚合呈现「我的电脑」「跨机需处理（`2.5px` 金徽/柿漆书脊）」「近期对话（`2.5px` 主色运行中 / 固定绿新完成书脊）」，底部轻量条直达「项目 / 用量 / 设置 / 外观快切（点按切明暗、长按弹无头浮层选配色）」。
2. **进机三栏水平手势空间（`/machine/:deviceId` · `TriWorkspaceScreen`）**：
   - **左翼 `326dp` 幽篁侧栏抽屉**：右侧大圆角 `28dp`，支持搜索、新对话、项目筛选、四态分组书脊与长按上下文菜单（置顶 / 重命名 / 归档）；
   - **中屏主舞台**：欢迎舞台（环境柔光、项目/技能/引擎模型快选、素笺输入舱）⇄ 沉浸对话（无气泡 Markdown、行内副色文件芯片直跳 Diff、独立行内代码色、语义时间线左轨、输入舱顶沿无缝融合 `DockedRimTray` 与底沿上下文环）；
   - **右翼 `100%` 全屏铺满工作区（`FullScreenWorkspacePane`）**：严格全屏铺满视口、零圆角/边框/阴影/视觉把手、中屏 `-0.28×` 纯水平视差且零缩放，最左缘挂载 `22dp` 透明返回热区，左上 `<` 返回，内置「变更 / 文件 / 实况 / 终端」四段视图。
   - **宽屏 / 折叠屏（`>= 600dp` / `>= 840dp`）**：平滑展开多栏常驻并避让物理折痕 `DisplayFeature`。
3. **独立二级全屏页（`/projects` · `/usage` · `/settings` · `SubpageHost`）**：
   - 统一顶栏与三段分段器，承载已登记项目懒加载详情、智能体订阅配额与 7 日趋势、无框设置与四组 SHA-256 指纹核对。
