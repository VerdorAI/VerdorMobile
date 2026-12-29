<!-- init-deep:synced@8bedd4a -->

# lib/features · 知识索引

## 概述

实现幽篁移动端全部业务界面与 Riverpod v3 状态切片，落地「启动落地页 `/` → 进机三栏水平手势空间 `/machine/:deviceId` → 独立二级全屏页 `/projects` · `/usage` · `/settings`」两段式直觉拓扑，100% 驱动真实 gRPC 与安全存储数据（零模拟假数据）。

## 目录结构

```text
lib/features/
├── workspace_state.dart          # MobileWorkspaceState、MobileRuntimeServices（含 MediaPickerPort）、MobileWorkspaceNotifier（连接/单向广播流/双轨审批/分页/两阶段检查点回退重做主状态机）
├── state/
│   ├── preferences_state.dart        # mobilePreferencesProvider（三档明暗/双配色/动效/安全开关/复合已审阅键持久化）
│   ├── projects_state.dart           # mobileProjectsProvider（已登记项目库与展开按需懒加载规则/技能/Worktree）
│   ├── usage_state.dart              # mobileUsageProvider（7 日订阅配额与用量总览，自动跟随设备切换重置）
│   ├── plugin_windows_controller.dart# 插件独立窗口与贴边悬浮胶囊状态控制器（design/0091）
│   ├── session_delivery_state.dart   # sessionDeliveryProvider（多模态草稿配额校验、@// 浮层、运行态意图、双车道队列 CAS、client_cmd_id 重连幂等对账与 CreateSessionStream）
│   └── subagent_inspector_state.dart # subagentInspectorProvider（快照+实时对称子代理独立轨迹抽屉与 SubSession AI_MANAGED ⇄ USER_TAKEN_OVER 接管/交还）
├── hub/
│   └── hub_screen.dart           # HubScreen（`/` 启动落地页：非阻塞中继引导卡 / 我的电脑 / 跨机需处理 / 近期对话 / 轻量底条）
├── machine/
│   └── tri_workspace_screen.dart # TriWorkspaceScreen（`/machine/:deviceId` 三栏手势宿主，协调左/中/右翼切换与自动建连）
├── sidebar/
│   └── machine_sidebar_drawer.dart # MachineSidebarDrawer（左翼 326dp 抽屉：搜索 / 新对话 / 项目筛选 / 四态书脊 / 长按菜单）
├── chat/
│   ├── welcome_stage_view.dart       # WelcomeStageView（中屏欢迎舞台：CreateSessionStream 自然中文进度、未登录保草稿引导与多模态首轮发送）
│   ├── conversation_stage_view.dart  # ConversationStageView（CustomScrollView(center:) 零像素跳动分页、历史原图按需 Lightbox、子代理抽屉、DockedRimTray 与上下文构成环）
│   ├── chat_composer_bar.dart        # ChatComposerBar（独立素笺输入舱：+ 拍照/相册/文档菜单、右侧缩略图栈、@// 浮层、运行中意图切换与双车道队列条）
│   └── subsession_control_banner.dart# SubSessionControlBanner（派生子对话托管状态横幅与显式是否中断回合的接管/交还交互）
├── inspector/
│   └── fullscreen_workspace_pane.dart # FullScreenWorkspacePane（右翼 100% 全屏铺满工作区：变更 / 文件 / 实况 / 终端）
├── subpages/
│   ├── subpage_host.dart         # SubpageHost 与 SubpageSection（二级全屏页统一顶栏、三段切换器与扫码入口）
│   ├── projects_page.dart        # ProjectsPage（已登记项目列表、展开懒加载详情与一键建会）
│   ├── usage_page.dart           # UsagePage（各引擎配额窗口与 VerdorTrendChartRenderer 面积/柱图趋势）
│   └── settings_page.dart        # SettingsPage（中继账号、设备与 4 组 SHA-256 指纹、主题配色卡、动效与安全开关）
├── auth_hub/
│   └── hub_login_view.dart       # HubLoginView（OAuth2 PKCE 主路径 + 账密/TOTP MFA 备选，支持独立页与浮层复用）
└── connection/
    └── connection_sheets.dart    # ScanOrConnectPopover、PairDeviceSheet、DeviceQuickPickerSheet、TofuMismatchBlockView
```

## 导航指南

| 任务 | 位置 | 说明 |
| --- | --- | --- |
| 修改连接生命周期、自动换票重连、会话流、审批或深链处理 | `workspace_state.dart` | `MobileWorkspaceNotifier`、`mobileWorkspaceProvider`、`mobileRuntimeServicesProvider` |
| 修改主题/配色/动效/生物识别/已审阅键持久化 | `state/preferences_state.dart` | 存储键 `verdor.mobile.ui_prefs.v2`，内置 `_dirtyFields` 防冷启水合覆盖即时切换 |
| 修改二级页项目库或用量拉取逻辑 | `state/projects_state.dart` / `state/usage_state.dart` | 监听 `(activeDeviceId, connectionStatus)`，切换或断连自动递增 `_loadGen` 防止串机脏写 |
| 修改启动落地页卡片、跨机审批或底栏外观快切 | `hub/hub_screen.dart` | 单击底栏外观钮翻转明暗，长按呼出 `showAppearanceQuickPopover` |
| 修改进机自动建连或跨栏联动（文件芯片 → Diff） | `machine/tri_workspace_screen.dart` | 衔接 `TriPaneGestureShell`、`MachineSidebarDrawer`、中屏舞台与 `FullScreenWorkspacePane` |
| 修改欢迎舞台引擎/模型动态预热与建会 | `chat/welcome_stage_view.dart` | 经 `WarmupHarness` 动态拉取模型/权限模式选项，首条消息串行建会并启用预选技能 |
| 修改沉浸对话消息渲染、顶沿托盘或三模态回退 | `chat/conversation_stage_view.dart` | 挂载 `DockedRimTray`、`MarkdownRenderer`、`ProcessTraceRenderer`、`RollbackSelectorRenderer` |
| 修改右翼全屏工作区四分栏（变更/文件/实况/终端） | `inspector/fullscreen_workspace_pane.dart` | `focusedDiffPath` 自动切「变更」定位目标文件，已审阅状态绑定 `ReviewedFileKey` |
| 修改扫码/直连配对表单或 TOFU 指纹阻断弹窗 | `connection/connection_sheets.dart` | 经 `VerdorMagicLinkParser` 校验；`TofuMismatchBlockView` 默认引导中止连接 |

## 约定

- **严禁引入 `cupertino_ui` 或 `material_ui`**：`lib/features/` 全部视图只能使用 `package:flutter/widgets.dart` 与 `lib/ui/` 封装原语（平台开关经 `AdaptiveSwitch` 使用，由 `make check-boundaries` 校验）。
- **零模拟假数据与非阻塞首页**：未登录中继或未配对设备时展示诚实空态与内联引导卡，严禁构造演示会话/假设备；首页不以强制登录门阻挡直连扫码与二级设置页。
- **异步竞态代际守卫**：
  - `MobileWorkspaceNotifier` 通过 `_connectionGen` 与 `_sessionSelectGen` 拦截过期建连、切会话与重连回调，并在 `_disposeResources()` 完整注销所有订阅与 `DisposablePlatformPort`；
  - `MobilePreferencesNotifier` 通过 `_dirtyFields` 防止冷启异步 `_hydrate()` 回滚用户即时点击的主题或配色切换；
  - `MobileProjectsNotifier` 与 `MobileUsageNotifier` 通过 `_loadGen` + `_boundDeviceId` 防止切机期间旧机 RPC 回写新机页面。
- **安全存储键约定**：`verdor.mobile.hub_session.v1`、`pending_oauth.v1`、`direct_devices.v1`、`last_hub_url.v1`、`prefs.v1`、`device_summaries.v1`、`hub_connect_prefs.v1`、`ui_prefs.v2` 统一经 `SecureStoragePort` 读写。
- **可测性注入点**：所有原生端口、OAuth、TOFU 与连接管理器收口于 `MobileRuntimeServices`（`mobileRuntimeServicesProvider`），测试经 `ProviderScope.overrides` 精准替换（含缩短 `reconnectDelays` 实现毫秒级重连测试）。
- **面向用户文案红线**：全部 UI 文本与错误提示严格遵守 `spec/0007`（自然简体中文、中文引号「」、零工程黑话、零 Emoji 图标）。

## 反模式

- 在 `features/` 中直接 `import 'package:cupertino_ui/cupertino_ui.dart'` 或 `package:fl_chart/fl_chart.dart`（触发 `make check-boundaries` 失败）。
- 在 `build()` 中发起副作用请求，或在未检查 `ref.mounted` / `mounted` 及代际编号时直接写 `state` 引发 `Bad state` 或跨机串数据。
- 在 `SettingsPage`、`HubScreen` 或测试入口添加原型模拟开关、假延迟数据或写死旧版墨绿十六进制色值。
- 把单文件 `workspace_state.dart` 内的局部 UI 偏好继续膨胀回去（纯客户端偏好应归属 `state/preferences_state.dart`）。

## 调试路径

1. **排查连接、重连与竞态问题**：运行 `flutter test test/widget/bug_0184_mobile_reconnect_and_rtt_test.dart test/widget/mobile_state_races_and_biometric_test.dart`。
2. **排查偏好水合与弹层换肤滞后**：运行 `flutter test test/widget/preferences_hydration_and_popover_theme_test.dart`，检查 `MobilePreferencesNotifier._dirtyFields` 与 `VerdorThemeScope.maybeOf`。
3. **排查三栏交互、落地页、侧栏与全屏工作区**：运行 `flutter test test/widget/hub_and_sidebar_test.dart test/widget/tri_pane_fullscreen_workspace_test.dart test/widget/conversation_rim_and_terminal_test.dart`。
4. **排查切回前台恢复**：查看 `lib/app/app.dart` 的 `AppLifecycleListener.onResume` → `MobileWorkspaceNotifier.handleAppResumed()` → `SessionRecoveryCoordinator.plan()` 链路，确认 `isTransportAlive` 与 `after_seq` 续传或全量快照分支是否命中。
