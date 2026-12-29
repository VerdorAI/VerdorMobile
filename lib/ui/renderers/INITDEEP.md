<!-- init-deep:synced@8bedd4a -->

# lib/ui/renderers · 知识索引

## 概述

跨三端（iOS / Android / HarmonyOS NEXT）100% 视觉与触控一致的共享交互渲染器集合，严格基于轻量 `package:flutter/widgets.dart` 构建，承载无气泡流式 Markdown、语义时间线左轨、顶沿融合托盘、权限审批卡、结构化提问、三模态回退、声明式扩展卡、单栏 Diff、持久 ANSI 终端与双模趋势图表。

## 目录结构

```text
lib/ui/renderers/
├── markdown_renderer.dart                # MarkdownRenderer（无气泡流式正文、副色文件芯片、独立行内代码色、代码块复制、横向滚动表格）
├── process_trace_renderer.dart           # ProcessTraceRenderer（2px 语义时间线左轨、折叠步骤、检查点胶囊与增删行数微标）
├── native_tool_card_renderer.dart        # NativeToolCardRenderer（主线高信号原生内置工具强类型微卡，design/0093）
├── context_composition_renderer.dart     # ContextCompositionDetailsRenderer（上下文窗口六大分类构成与二级明细面板，design/0095）
├── docked_rim_tray.dart                  # DockedRimTray（顶沿融合托盘：统一编排二元权限、双轨问答/Elicitation、插件审批 1/N 翻页与五态计划清单）
├── approval_card_renderer.dart           # ApprovalCardRenderer（普通/生物识别权限审批卡与他端已裁决回执）
├── elicitation_renderer.dart             # ElicitationCardRenderer（多题单选/多选/自定义输入问卷、Pi 交互提示、ACP 表单与防钓鱼外链解锁门禁）
├── plugin_approval_card_renderer.dart    # PluginApprovalCardRenderer（插件宿主写操作审批卡、可折叠 previewDiff 与过期禁用保护）
├── composer_attachment_strip.dart        # ComposerAttachmentStrip / TimelineAttachmentStrip（输入舱右侧错叠缩略图栈与消息气泡附件条）
├── media_lightbox_viewer.dart            # MediaLightboxViewer（无边框双指缩放全屏查看器、缩略图过渡、按需原图回调与 ±1 页滑动解码）
├── delivery_queue_bar_renderer.dart      # DeliveryQueueBarRenderer（双车道运行中队列管理条，严格隐藏无 ID 引擎内生项撤回动作）
├── mention_slash_popover_renderer.dart   # MentionSlashPopoverRenderer（无头 @ 工作区文件补全与 / 斜杠指令浮层，不可用命令置灰说明）
├── rollback_selector_renderer.dart       # RollbackSelectorRenderer（两阶段回合检查点选择、外部漂移 force 门控、单文件 Unified Diff 按需展开与 /redo 入口）
├── subagent_inspector_renderer.dart      # SubagentInspectorRenderer（只读外部子代理独立轨迹抽屉与停止子代理动作）
├── sdui_card_renderer.dart               # SduiCardRenderer（零 WebView 安全白名单进度/指标/日志/sprite_sheet 声明式卡与 open_window 动作）
├── sdui_sprite_sheet_renderer.dart       # SduiSpriteSheetRenderer（纯 widgets.dart CustomPaint 通用 2D 网格图集帧渲染、trackBinding 与 3 轮沉降）
├── unified_diff_renderer.dart            # UnifiedDiffRenderer（单栏 Unified Diff、文件切换胶囊、固定绿已审阅标记、软换行切换）
├── terminal_log_renderer.dart            # TerminalLogRenderer（仅依赖 xterm/core.dart VT100 状态机 + 快捷按键条 + 命令输入行）
└── verdor_chart_renderer.dart            # VerdorTrendChartRenderer（全仓唯一 fl_chart 入口，支持面积图/胶囊柱图与跟手探测）
```

## 导航指南

| 任务 | 位置 | 说明 |
| --- | --- | --- |
| 修改正文排版、行内代码色、`@file` 文件芯片或代码块复制 | `markdown_renderer.dart` | 行内代码消费 `inlineCodeFg/Bg`，文件芯片消费 `lapis/lapisSoft` 并触发 `onTapFileChip` |
| 修改思考/工具过程折叠轨与检查点跳转 | `process_trace_renderer.dart` | `2px` 垂直左轨，无厚重卡片边框 |
| 修改输入舱顶沿审批与计划步骤切换托盘 | `docked_rim_tray.dart` | `DockedRimTray` 支持审批与计划双模式平滑切换 |
| 修改权限审批卡片与高危面容标识 | `approval_card_renderer.dart` | 消费 `PendingApproval`，支持 `resolvedElsewhere` 回执 |
| 修改单栏 Diff 渲染、软换行或审阅按钮 | `unified_diff_renderer.dart` | `diffAddBg/Fg`、`diffDelBg/Fg` 与 `done` 固定完成绿 |
| 修改远端流式终端 ANSI 着色与快捷按键条 | `terminal_log_renderer.dart` | `didUpdateWidget` 增量喂入原始 UTF-8 `chunks`，内部固定解析同配色暗态令牌 |
| 修改用量趋势面积图/柱状图或数值格式化 | `verdor_chart_renderer.dart` | `VerdorTrendChartRenderer`、`VerdorMobileChartMode`、`formatCompactChartValue` |
| 修改多选提问 / 三模态回退 / 声明式卡片与图集帧动画 | `elicitation_renderer.dart` / `rollback_selector_renderer.dart` / `sdui_card_renderer.dart` / `sdui_sprite_sheet_renderer.dart` | 纯回调驱动，零业务状态耦合，遵循减动效与后台停帧 |

## 约定

- **纯 `widgets.dart` 隔离红线**：全目录严禁导入 `material_ui`、`cupertino_ui`、`flutter/material.dart`、`flutter/cupertino.dart`，也严禁反向导入 `features/`、`data/`、`transport/`、`platform/`（由 `make check-boundaries` 阻断）。
- **`xterm` 仅允许 `core.dart`**：`terminal_log_renderer.dart` 仅可导入 `package:xterm/core.dart`，**严禁**导入 `package:xterm/xterm.dart` 或 `package:xterm/ui.dart`（防止 `TargetPlatform.ohos` 枚举未覆盖导致鸿蒙运行时崩溃）。
- **`fl_chart` 单点收口**：全仓仅允许 `verdor_chart_renderer.dart` 导入 `package:fl_chart/fl_chart.dart`（由 `make check-boundaries` 强制校验），向业务层仅暴露纯 `widgets.dart` 数据契约 `VerdorChartDatum`。
- **双配色四态令牌消费**：所有色彩与圆角均消费 `PaperInkTokens`（`VerdorThemeTokens`）与 `MobileRadii`；终端内部视口固定通过 `VerdorThemeTokens.of(palette: widget.tokens.palette, brightness: Brightness.dark)` 取同配色暗态，保障 ANSI 16 色对比度。
- **数据防御**：图表渲染器必须过滤 `NaN`/`Infinity`/负值并处理单点与空列表；终端渲染器在 `chunks` 长度收缩时自动重建 `Terminal` 缓冲区，防止脏数据残留。

## 反模式

- 在任何渲染器中引入 `cupertino_ui` 或 `flutter_riverpod` 直接读取业务 Provider，破坏纯展示组件复用性与跨端一致性。
- 在 `terminal_log_renderer.dart` 中把 `chunks` 按行拆分后再逐行拼接 `\r\n`，破坏原始 ANSI 控制序列与 `\r` 进度刷新。
- 在 `lib/features/subpages/usage_page.dart` 等业务文件直接导入 `fl_chart`，违反单点收口门禁。
- 在 `sdui_card_renderer.dart` 或 `markdown_renderer.dart` 中尝试嵌入 HTML WebView 或执行外部脚本。

## 调试路径

1. **校验边界门禁**：运行 `make check-boundaries`，重点确认 `lib/ui/renderers/` 零 `cupertino_ui`/`material_ui`、`xterm/core.dart` 单点与 `fl_chart` 单点全部通过。
2. **运行渲染器与图表组件测试**：执行 `flutter test test/widget/dual_palette_switching_and_renderers_test.dart test/widget/conversation_rim_and_terminal_test.dart test/widget/usage_chart_renderer_test.dart`。
3. **排查四态配色与对比度**：在测试中分别注入 `VerdorThemeTokens.qinqiLight`、`qinqiDark`、`moonLight`、`moonDark` 验证文字对比度、行内代码色、副色芯片与固定完成绿语义是否正确分流。
