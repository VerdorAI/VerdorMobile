# VerdorMobile · 架构总览

权威设计来源：[design/0018](../VerdorDocument/engineering/design/0018-mobile-project-architecture.md) · [design/0083](../VerdorDocument/engineering/design/0083-mobile-dual-palette-theme-system-and-switching-design.md) · [design/0047](../VerdorDocument/engineering/design/0047-product-verdor-url-scheme-and-magic-links-design.md) · [spec/0013](../VerdorDocument/engineering/spec/0013-stack-mobile-library-registry.md) · [spec/0019](../VerdorDocument/engineering/spec/0019-mobile-native-sdk-integration-and-os-compliance.md)。

## 系统边界

- **输入**：用户触控与三栏水平手势、三端原生能力事件（`verdor://` 深度链接、原生扫码、生物识别认证结果、离线推送与前后台生命周期恢复），以及远端 `VerdorDaemon` / `VerdorHub` 下发的 gRPC 响应、流式时间线与原始 UTF-8 终端输出。
- **输出**：面向 iOS / Android / HarmonyOS NEXT 的双配色四态交互界面（`WidgetsApp.router` + 纯 `widgets.dart` 跨端共享渲染器）、经 `verdor.core.v1` / `verdor.hub.v1` 发往远端的 RPC 与流式控制指令，以及经六条固定 `MethodChannel` 委托给三端原生宿主的硬件安全存储与系统实况更新。
- **外部依赖与运行边界**：锁定 `CPF-Flutter` 先锋同步线（`3.50.0+ohos-0.0.1-pre` / `Dart ^3.14.0`），通过统一 `ClientChannel` 接入远端 `VerdorDaemon`（Direct TLS 指纹钉扎或经 `VerdorHub` 的 WSS + Noise `NK` + Yamux 零知识隧道）。移动端**严禁**运行本地 `VerdorDaemon`、本地 Git CLI、嵌入式 HTML 插件 WebView、`.wasm` 或 `eval`。

## 层级与依赖方向

下列层级划分与依赖方向依据 `lib/` 全量 Dart `import` 实测绘制（含真实存在的跨层直接依赖与双向边，不掩盖现状）：

| 层级 | 代码位置 | 职责 | 真实依赖方向（内部 + 关键外部包） |
| --- | --- | --- | --- |
| 启动入口 | `lib/main.dart` | 装配全局 `ProviderScope` 并启动 `VerdorMobileApp` | `→ app`；外部：`flutter/widgets`、`flutter_riverpod` |
| 根装配层 | `lib/app/` | `WidgetsApp.router` + `GoRouter` 五条路由、`VerdorThemeScope`、系统栏反色同步、`AppLifecycleListener.onResume`、全局 TOFU 阻断弹窗与 `InAppLiveCapsule` 降级层 | `→ features`、`domain`、`ui/{theme,overlays,shell}`；外部：`go_router`、`flutter_riverpod`、`flutter/services`、**`cupertino_ui`**（两处允许目录之一） |
| 业务视图与状态层 | `lib/features/` | Riverpod v3 主状态机（`workspace_state.dart` 与 `state/*`）及两段式直觉拓扑全部页面；通过 `MobileRuntimeServices` 收口运行时服务注入 | `→ data`、`domain`、`ui/{theme,icons,overlays,shell,renderers}`、`transport`（6 文件）、`platform`（仅 `workspace_state.dart` 装配生产端口）、`core/{errors,utils,gen}`（4 文件直引 `verdor/core/v1/*.pb*.dart`）；外部：`flutter/{widgets,services}`、`flutter_riverpod`（零 `cupertino_ui` / `fl_chart` / `xterm`） |
| 数据仓储层 | `lib/data/` | `SessionSummary`（四态书脊）与五大 `Grpc*Repository`（`Node` / `Session` / `Notice` / `Usage` / `Workspace`），基于单一 `ClientChannel` 完成 Protobuf 映射、`spec/0007` 项目名清洗与旧版兼容降级 | `→ core/{gen,errors}`、`domain`、`transport`（仅 `mobile_repositories.dart` 引用 `EndpointProfile`）；外部：`grpc`、`fixnum` |
| 传输与零知识安全层 | `lib/transport/` | Direct TLS（`cert_sha256` 钉扎 + `vpair_→vdir_` 换票）、PureDart E2EE（WSS + TOFU + Noise `NK` + Yamux v0）、OAuth2 PKCE、`HubRelayClient`（gRPC h2 / Connect 并发回退）与 `GrpcChannelFactory` | `→ core/{errors,utils,gen}`（`verdor/hub/v1/hub.pbgrpc.dart`）、`platform`（`transport_contracts.dart` 依赖 `SecureStoragePort`）、**`data`**（`device_connection_manager.dart` 调用 `GrpcNodeRepository` 换票、握手与建连后 RTT 探测，见下方张力说明）；外部：`grpc`、`http2`、`fixnum`、`crypto`、`cryptography`（纯 Dart 零 Flutter） |
| 原生能力桥接层 | `lib/platform/` + `ios/` · `android/` · `ohos/` | 六大原生端口抽象（`SecureStoragePort`、`BiometricPort`、`LiveActivityPort`、`QrScannerPort`、`PushPort`、`SystemLinkPort`）、固定六条 `MethodChannel`（`dev.verdor.mobile/*`）与三端原生桥接（Swift / Kotlin / ArkTS），权限或宿主缺失时自动降级 | 内部零 `lib/*` 依赖；`platform_ports.dart` 纯 Dart，`method_channel_ports.dart` 仅依赖 `flutter/services` |
| 纯 Dart 领域层 | `lib/domain/` | 时间线归并（按唯一 `id` 幂等去重 + `(seq, subOrder)` 稳定排序）、计划归约（8 工具名 + 5 态 + M06 空数组清空）、审批 `First-Decision-Wins`、`verdor://` 白名单校验（`design/0047`）、前后台恢复策略（`2048` 窗口阈值）、声明式卡片与双配色/多机缓存模型 | `→ core/{config,utils}`；**严禁导入任何 `package:flutter/*`**，零外部包，纯 Dart 毫秒级可测 |
| 视觉令牌层 | `lib/ui/theme/` | 琴漆朱批 × 月下竹影双配色四态令牌（`VerdorThemeTokens` / `PaperInkTokens`）、`MobileRadii` 与 `VerdorThemeScope` | `→ domain`；外部：`flutter/widgets`（`lib/ui/` 全目录严禁反向依赖业务/数据/传输/平台层） |
| 图标资产层 | `lib/ui/icons/` | 5 枚官方多色 SVG 徽标、`VerdorWordmark` 与 35 枚 `1.75px` 线性功能图标 | 内部零 `lib/*` 依赖；外部：`flutter/widgets`、**`flutter_svg`** |
| 无头浮层层 | `lib/ui/overlays/` | 单层 `HeadlessPopoverShell`、外观快选与常驻暗底 `InAppLiveCapsule` | `→ ui/{theme,icons}`、`domain`；外部：`flutter/{widgets,services}` |
| 平台与手势壳层 | `lib/ui/shell/` | 三栏手势壳层 [TriPaneGestureShell](./lib/ui/shell/tri_pane_gesture_shell.dart)、平台自适应开关 [AdaptiveSwitch](./lib/ui/shell/adaptive_shell.dart) 与光学玻璃原语 [LiquidGlassSurface](./lib/ui/shell/liquid_glass.dart)（纯 `dart:ui` `ImageFilter.compose`，当前保留于壳层暂未被业务视图挂载） | `→ ui/theme`、`core/config`、`domain`；外部：`flutter/{widgets,foundation,services}`，**仅 `adaptive_shell.dart` 引入 `cupertino_ui`**（`lib/ui/` 唯一允许处） |
| 跨端交互渲染层 | `lib/ui/renderers/` | 10 个跨三端 100% 一致的纯 `widgets.dart` 交互渲染器（Markdown、过程轨、顶沿托盘、审批、提问、回退、SDUI、单栏 Diff、流式终端、双模趋势图） | `→ ui/{theme,icons}`、`domain`；外部：`flutter/{widgets,services}`；另有两个单点收口外部包：`terminal_log_renderer.dart` 仅引 **`xterm/core.dart`**、`verdor_chart_renderer.dart` 单点收口 **`fl_chart/fl_chart.dart`** |
| 核心基座与生成桩 | `lib/core/` | 全局断点/环形窗常量（`config/`）、统一错误模型（`errors/`）、指纹/序号工具（`utils/`）与 `protoc` 生成的 15 份 `verdor.core.v1` + 1 份 `verdor.hub.v1` Dart Stub（`gen/`，禁手改） | 内部零 `lib/*` 依赖；`gen/` 由 `proto/` 经 `make gen-proto` 生成 |

```text
main.dart -> app/ -> features/ -> data/ <──[双向耦合*]──> transport/ -> platform/ (6 MethodChannels)
                |         |    \-> domain/              \-> core/{errors,utils,gen(hub.v1)}
                |         |    \-> transport/ · platform/ · core/{errors,utils,gen(core.v1)}
                |         \-> ui/{shell,overlays,renderers,icons,theme}
                \-> domain/ · ui/{shell,overlays,theme}

ui/ 内部依赖（严禁反向依赖 features/data/transport/platform）：
  ui/shell/*     -> ui/theme/* + core/config + domain/*  (cupertino_ui 仅限 app/ 与 ui/shell/adaptive_shell.dart)
  ui/renderers/* -> ui/theme/* + ui/icons/*  + domain/*  (xterm/core.dart 仅终端；fl_chart 仅 verdor_chart_renderer.dart)
  ui/overlays/*  -> ui/theme/* + ui/icons/*  + domain/*
  ui/icons/*     -> flutter/widgets + flutter_svg
  ui/theme/*     -> domain/* + flutter/widgets
```

> **[*] 已知跨层耦合与待裁决张力（实测现状）**：
> 1. **`transport` ↔ `data` 双向依赖**：`lib/transport/device_connection_manager.dart` 直接实例化 `lib/data/grpc_mobile_repositories.dart` 中的 `GrpcNodeRepository` 完成直连 `issueDirectCredential` 换票、`handshake` 与建连后 RTT 探测；同时 `lib/data/mobile_repositories.dart` 为当前无实现方/调用方的抽象接口 `MobileWorkspaceRepository` 引入了 `lib/transport/transport_contracts.dart` 的 `EndpointProfile`。后续可裁决：让 `device_connection_manager.dart` 改调生成桩 `NodeServiceClient`（或回调注入）消除 `transport → data`，并将 `EndpointProfile` 下沉至 `domain/` 或清理未使用抽象，恢复单向分层。
> 2. **`features` 直连底层端口与生成桩**：`lib/features/workspace_state.dart` 兼任运行时依赖装配点（直接导入 `platform/` 与 `transport/`），另有 4 个 `features/` 文件直引 `lib/core/gen/verdor/core/v1/*.pb*.dart` 消息类型、5 个页面直引 `transport_contracts.dart`。当前通过 `MobileRuntimeServices` 保持测试替换隔离；后续可裁决是否将生产装配上收至 `lib/app/` 并补齐剩余领域 DTO。

## 跨层不变量

### 1. 静态门禁与依赖隔离（本地与 CI 自动阻断）

- **纯 Dart 领域层零 Flutter 依赖**：`lib/domain/` 严禁 `import`/`export` 任何 `package:flutter/*`，确保确定性状态机毫秒级无头单测（`make test-unit`）。
  - 验证：`make check-boundaries` 第 1 项与 [.github/workflows/ci.yml](./.github/workflows/ci.yml)（所有红线均要求 `grep` 退出码严格为 `1`，避免 `! grep` 吞掉目录缺失退出码 `2`）。
- **零 MD3 与零已弃用内置 UI 库**：全仓 `lib/` 严禁导入 `package:material_ui`、`package:flutter/material.dart` 与 `package:flutter/cupertino.dart`。
  - 验证：`make check-boundaries` 第 6 项。
- **`cupertino_ui` 仅限 `lib/app/` 与 `lib/ui/shell/`**：`core/`、`platform/`、`transport/`、`data/`、`domain/`、`features/`、`ui/{theme,icons,overlays,renderers}/` 均禁止导入 `package:cupertino_ui`，确保业务与共享渲染器跨三端一致。
  - 验证：`make check-boundaries` 第 2、3 项。
- **`xterm` 仅允许 `package:xterm/core.dart`**：全仓严禁导入 `package:xterm/xterm.dart` 或 `package:xterm/ui.dart`，规避 `TargetPlatform.ohos` 枚举未覆盖引发的鸿蒙运行时崩溃。
  - 验证：`make check-boundaries` 第 4 项。
- **`fl_chart` 严格单点收口**：全仓仅允许 [verdor_chart_renderer.dart](./lib/ui/renderers/verdor_chart_renderer.dart) 导入 `package:fl_chart/fl_chart.dart`，向 `features/` 仅暴露纯 `widgets.dart` 契约 `VerdorChartDatum`。
  - 验证：`make check-boundaries` 第 5 项。
- **`lib/ui/` 零反向依赖**：`lib/ui/` 严禁导入 `features/`、`data/`、`transport/`、`platform/`，组件仅通过构造参数与回调解耦。
  - 验证：`make check-boundaries` 第 7 项。
- **Proto 契约与生成桩完整性**：`proto/verdor/core/v1/*.proto`（当前 15 份）与 `proto/verdor/hub/v1/hub.proto` 必须与 `lib/core/gen/` 下的 `.pb.dart` / `.pbgrpc.dart` 完整对应，严禁手改生成桩。
  - 验证：[.github/workflows/ci.yml](./.github/workflows/ci.yml) `Verify proto contracts and generated Dart stubs integrity`。
- **测试防膨胀红线（[spec/0003](../VerdorDocument/engineering/spec/0003-testing-unit-and-ai-anti-bloat.md)）**：`test/` 下单文件严格 `<= 400` 行且零 `skip:` / `solo:`。
  - 验证：[.github/workflows/ci.yml](./.github/workflows/ci.yml) `Verify test anti-bloat guardrails (spec/0003)`。

### 2. 运行时安全、传输与状态不变量

- **单通道零协议分叉**：直连 TLS 与 Hub Noise `NK` + Yamux 隧道均经 `GrpcChannelFactory` 适配为标准 `ClientChannel`，全部 `Grpc*Repository` 不感知底层路由模式。
- **TOFU 变更硬阻断与凭据隔离**：指纹不匹配时立即抛 `VerdorErrorKind.trustPinMismatch` 并由 [lib/app/app.dart](./lib/app/app.dart) 弹窗阻断，仅允许用户显式确认后重钉扎；`EndpointProfile.toJson()` 禁落盘明文直连令牌；三端安全存储均经系统硬件/密钥库加密（HarmonyOS 由 `@kit.AssetStoreKit` 仅托管 32B 主密钥、密文以 `enc:v1:` 存 `@kit.ArkData` `preferences`，严守 `1,024B` 单条上限）。
- **魔术链入口统一校验**：原生扫码与三端 `verdor://` 深链必须先经 `VerdorMagicLinkParser.parse` 校验（`<= 2,048B`、拦截 ASCII 控制字符、显式拦截 `verdor://hub/pair`）；外部链接仅放行 `http://` 与 `https://`。
- **生物识别与实况胶囊失败闭环**：生物识别硬件不可用、未录入或用户取消时必返回 `false`（严禁假通过）；系统实况窗权限或权益缺失时返回 `false` 并自动降级为应用内 `InAppLiveCapsule`，实况摘要禁含明文代码、命令或本机路径。
- **确定性状态归约与代际防竞态**：时间线由 `TimelineReducer.merge` 按唯一 `id` 去重 + `(seq, subOrder)` 稳定排序（`UserMessageItem=0 < ProcessTraceGroupItem=1 < AssistantMarkdownItem=2`）；切回前台按 `SessionRecoveryCoordinator` 在 `after_seq` 补流与超 `2048` 环形窗全量快照间切换；审批严守 `First-Decision-Wins`；异步状态更新均受 `_connectionGen` / `_sessionSelectGen` / `_loadGen` / `_dirtyFields` 代际守卫，防止切机、断连或冷启水合脏写。
- **隧道保活与纯净 RTT（`BUG 0184`）**：中继 WebSocket 禁开 `ws.pingInterval`，统一由 Yamux `25s/45s` 错峰保活与 `idleTimeout: null` 维持长连接；面向用户的 `latencyMs` 仅取建连后纯净探测且绝不持久化至 `DeviceSummaryCacheEntry`。

## 两段式直觉拓扑 × 桌面三栏手势同构

1. **启动落地页（`/` · `HubScreen`）**：
   - 未登录中继时以非阻塞内联引导卡替代旧强制登录页，随时可扫码配对或进入二级设置页；
   - 聚合呈现「我的电脑」「跨机需处理（`2.5px` 金徽/柿漆书脊）」「近期对话（`2.5px` 主色运行中 / 固定绿新完成书脊）」，底部轻量条直达「项目 / 用量 / 设置 / 外观快切（点按切明暗、长按弹无头浮层选配色）」。
2. **进机三栏水平手势空间（`/machine/:deviceId` · `TriWorkspaceScreen`）**：
   - **左翼 `326dp` 幽篁侧栏抽屉**：右侧大圆角 `28dp`，展开时中屏右移 `+24dp` 并微缩 `0.965`，支持搜索、新对话、项目筛选、四态分组书脊与长按上下文菜单（置顶 / 重命名 / 归档）；
   - **中屏主舞台**：欢迎舞台（环境柔光、项目/技能/引擎模型快选、素笺输入舱）⇄ 沉浸对话（无气泡 Markdown、行内副色文件芯片直跳 Diff、独立行内代码色、语义时间线左轨、输入舱顶沿无缝融合 `DockedRimTray` 与底沿上下文环）；
   - **右翼 `100%` 全屏铺满工作区（`FullScreenWorkspacePane`）**：严格全屏铺满视口、零圆角/边框/阴影/遮罩/视觉把手、中屏 `-0.28×` 纯水平视差且零缩放，最左缘挂载 `22dp` 透明返回热区，左上 `<` 返回，内置「变更 / 文件 / 实况 / 终端」四段视图；
   - **宽屏 / 折叠屏（`>= 600dp` / `>= 840dp`）**：由 [TriPaneGestureShell](./lib/ui/shell/tri_pane_gesture_shell.dart) 平滑展开多栏常驻并避让物理折痕 `DisplayFeature`。
3. **独立二级全屏页（`/projects` · `/usage` · `/settings` · `SubpageHost`）**：
   - 统一顶栏与三段分段器，承载已登记项目懒加载详情、智能体订阅配额与 7 日趋势、无框设置与四组 SHA-256 指纹核对。

## 修改导航

- 改顶层路由、系统栏反色、生命周期恢复或全局 TOFU/实况守卫：看 [lib/app/app.dart](./lib/app/app.dart) 与 [项目知识索引](./INITDEEP.md)。
- 改页面视图、Riverpod 状态切片或运行时依赖装配：先读 [lib/features/INITDEEP.md](./lib/features/INITDEEP.md)。
- 改双配色四态令牌、矢量图标、无头浮层、三栏手势壳层或平台开关：先读 [lib/ui/INITDEEP.md](./lib/ui/INITDEEP.md)。
- 改 Markdown、过程轨、顶沿托盘、单栏 Diff、`xterm/core.dart` 终端或 `fl_chart` 趋势图：先读 [lib/ui/renderers/INITDEEP.md](./lib/ui/renderers/INITDEEP.md)。
- 改时间线归并、计划归约、审批收敛、`verdor://` 白名单或恢复策略：先读 [lib/domain/INITDEEP.md](./lib/domain/INITDEEP.md)。
- 改五大 `Grpc*Repository`、项目名清洗或 PTY/Diff 解析：先读 [lib/data/INITDEEP.md](./lib/data/INITDEEP.md)。
- 改 Direct TLS 钉扎、Noise `NK` + Yamux 隧道、OAuth2 PKCE 或 Hub 控面回退：先读 [lib/transport/INITDEEP.md](./lib/transport/INITDEEP.md)。
- 改六大原生端口或 iOS / Android / HarmonyOS 原生桥接：先读 [lib/platform/INITDEEP.md](./lib/platform/INITDEEP.md)。
- 改三层测试套件或检查 `spec/0003` 单文件体量红线：先读 [test/INITDEEP.md](./test/INITDEEP.md)。
- 同步后端协议或调整静态架构门禁：看 [Makefile](./Makefile)（`gen-proto` / `check-boundaries`）与 [.github/workflows/ci.yml](./.github/workflows/ci.yml)。
