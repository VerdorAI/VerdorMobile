<!-- init-deep:synced@8bedd4a -->

# test · 知识索引

## 概述

维护 `VerdorMobile` 的三层自动化测试体系（纯 Dart 领域与传输单测、进程内真实 gRPC + E2EE 集成测试、全量交互与主题 Widget 测试），严格遵守 `spec/0003` 单文件 `<= 400` 行、零 `.skip` 与真实协议栈验证红线。

## 目录结构

```text
test/
├── unit/                                         # 纯 Dart 毫秒级单测（dart test test/unit/，零 Flutter 引擎依赖）
│   ├── domain/
│   │   ├── core_domain_test.dart                 # 时间线去重排序、审批 First-Decision-Wins、恢复策略、指纹工具
│   │   ├── redesign_domain_test.dart             # 计划归约（8 工具名/M06 清空）、魔术链白名单、四态书脊、ReviewedFileKey、多机缓存
│   │   ├── context_composition_test.dart         # 上下文窗口六大分类构成与二级明细映射验证（design/0095）
│   │   ├── native_tool_mapper_test.dart          # 原生内置工具微卡映射与高危生物识别门禁判定（design/0093）
│   │   ├── notice_liveness_policy_test.dart      # 节点级通知保活软/硬超时与 60s 有界重连预算窗（design/0094）
│   │   ├── plugin_window_models_test.dart        # 插件独立窗口蓝图、图集规格与 $host 活动态派生（design/0091）
│   │   ├── session_plan_reducer_test.dart        # 服务端一等 SessionPlanSnapshot 高水位归约验证（design/0075）
│   │   ├── wave1_elicitation_and_queue_test.dart # Wave 1：6 类 Harness 问答编码、防钓鱼 URL、附件配额与双车道队列/幂等对账（design/0096）
│   │   └── wave1_subagent_and_checkpoint_test.dart # Wave 1：子代理快照+实时对称隔离、SubSession 控制模式、插件审批与多挂载检查点（design/0096）
│   └── transport/
│       ├── noise_yamux_poc_test.dart             # Noise NK 握手与 Yamux v0 双向流控互通验证
│       ├── e2ee_handshake_race_test.dart         # msg2 后早到密文帧暂存防 Nonce 失步竞态验证
│       ├── bug_0184_yamux_and_rtt_test.dart      # BUG 0184：串行写链、高优控制帧插队、保活超时、O(N) 读缓冲、Connect 竞速
│       └── hub_oauth_pkce_test.dart              # RFC 7636 PKCE S256、state 校验、深链与回环兑换/刷新
├── integration/                                  # 进程内真实网络/gRPC 集成测试（dart test test/integration/）
│   ├── direct_tls_bearer_auth_test.dart          # 自签 TLS 证书钉扎、篡改阻断与 vpair_->vdir_ Bearer 鉴权换票
│   ├── grpc_core_repos_test.dart                 # Node/Session/Notice/Workspace 真实 gRPC 仓储端到端验证
│   ├── grpc_e2ee_tunnel_test.dart                # WSS + Noise NK + Yamux + HTTP/2 gRPC 完整零知识隧道贯通
│   ├── grpc_plugin_repository_test.dart          # PluginService 分片静态资产 SHA-256 落盘与视图拉取验证
│   ├── grpc_usage_and_skills_test.dart           # UsageService（含 unimplemented 降级）、技能列表与项目库巡检
│   ├── grpc_wave1_session_and_approval_test.dart # Wave 1：CreateSessionStream、分页、检查点单文件 Diff、Redo、ReadExternalFile、插件审批及 2.5MiB E2EE 附件往返
│   └── session_snapshot_and_usage_regression_test.dart # 会话快照项目名清洗、计划/上下文提取与用量回归
└── widget/                                       # Flutter 组件与端到端交互测试（flutter test test/widget/）
    ├── test_hub_daemon_harness.dart              # 进程内真实 VerdorHub(HTTP+WSS) + VerdorDaemon(Noise+Yamux+gRPC) 测试脚手架与 waitUntilFound
    ├── test_mock_grpc_services.dart              # 脚手架配套全套 verdor.core.v1 Mock gRPC 服务定义
    ├── hub_and_sidebar_test.dart                 # 落地页、侧栏筛选/四态书脊与二级页交互
    ├── tri_pane_fullscreen_workspace_test.dart   # 右翼 100% 全屏铺满工作区、无圆角/边框/遮罩与文件跳转 Diff
    ├── tri_pane_math_and_theme_test.dart         # TriPaneLayoutMath 纯数学边界与主题解析验证
    ├── conversation_rim_and_terminal_test.dart   # DockedRimTray 顶沿融合托盘与 xterm/core 持久终端渲染
    ├── context_composition_renderer_test.dart    # 上下文构成详情面板四态组件验证
    ├── docked_rim_tray_plan_test.dart            # 五态权威计划清单折叠摘要与前置依赖展示验证
    ├── dual_palette_switching_and_renderers_test.dart # 琴漆朱批 × 月下竹影双配色四态切换与各渲染器语义染色
    ├── native_tool_card_renderer_test.dart       # 原生内置工具微卡四态渲染与点击交互验证
    ├── notice_liveness_watchdog_test.dart        # 通知保活软/硬看门狗与前台恢复单飞探活验证
    ├── plugin_windows_controller_test.dart       # 插件悬浮胶囊与独立窗口控制器交互验证
    ├── preferences_hydration_and_popover_theme_test.dart # 冷启偏好水合防覆盖竞态与浮层实时换肤
    ├── mobile_state_races_and_biometric_test.dart# 切机/切会话竞态、生物识别门控与审批撤卡
    ├── bug_0184_mobile_reconnect_and_rtt_test.dart # 断链自动换票重连、真实 RTT 刷新与假在线消除
    ├── sdui_sprite_sheet_renderer_test.dart      # 声明式 2D 图集动画帧沉降与减动效验证
    ├── session_waiting_async_quiet_test.dart     # 前景 WAITING_ASYNC 静默收束与用户发消息恢复运行态验证
    ├── usage_chart_renderer_test.dart            # VerdorTrendChartRenderer 面积/柱图、边界数值与触摸选择
    ├── wave1_elicitation_and_plugin_approval_test.dart # Wave 1：四态双轨问答、防钓鱼外链解锁门禁与插件 previewDiff 审批
    ├── wave1_delivery_queue_and_multimodal_test.dart   # Wave 1：媒体采集/拦截、Lightbox 懒加载、@// 浮层、双车道队列与撤回回填
    ├── wave1_pagination_redo_and_subagent_test.dart    # Wave 1：CustomScrollView(center:) 0.0px 零跳动分页、检查点 Diff 回退重做与子代理/SubSession 接管
    └── wave1_controller_races_regression_test.dart     # Wave 1：Carbon 审计回归（Notice->Session 审批骨架富化升级、重连 inFlightCommands 幂等保护与 AI_MANAGED 门控/中断交还）
```

## 导航指南

| 任务 | 位置 | 说明 |
| --- | --- | --- |
| 运行全部纯 Dart 领域与传输单测 | `unit/` | 执行 `make test-unit`（`dart test test/unit/`） |
| 运行进程内真实 gRPC / TLS / E2EE 集成测试 | `integration/` | 执行 `make test-integration`（`dart test test/integration/`） |
| 运行全部 Widget 与端到端界面交互测试 | `widget/` | 执行 `make test-widget`（`flutter test test/widget/`） |
| 复用进程内真实 Hub + Noise + Yamux + gRPC 环境 | `widget/test_hub_daemon_harness.dart` | 启动 `TestHubDaemonHarness.start()` 并通过 `ProviderScope.overrides` 注入 `mobileRuntimeServicesProvider` |
| 扩展进程内测试桩的 `verdor.core.v1` RPC 响应 | `widget/test_mock_grpc_services.dart` | 保持单文件 `<= 400` 行，新增方法需与真实 proto 契约一致 |

## 约定

- **严格执行 `spec/0003` 单文件体量上限**：本目录下**每一份** `.dart` 测试与脚手架文件必须严格 `<= 400` 行（当前全部 22 份文件均已达标）；超限时按职责垂直拆分为独立测试文件或辅助夹具，严禁堆砌巨石测试。
- **零 `.skip` 与零假业务状态**：严禁提交被跳过（`skip: true`）的用例；集成与端到端 Widget 测试优先走 `TestHubDaemonHarness` 真实进程内协议栈（本地 loopback HTTP/WSS + Noise NK + Yamux + gRPC Server），仅在端口边界使用 `InMemorySecureStorage`、`StubBiometricPort` 等可控桩。
- **纯 Dart 与 Flutter 测试执行器分治**：`test/unit/` 与 `test/integration/` 不得引入 `package:flutter_test/flutter_test.dart`，始终使用 `dart test` 保证毫秒级速度与纯 Dart 边界；仅 `test/widget/` 使用 `flutter test`。
- **真实异步网络等待**：涉及本地 Socket/gRPC 的 Widget 测试使用 `test_hub_daemon_harness.dart` 提供的 `waitUntilFound` 轮询 `pump`，避免脆弱的固定长 `sleep` 或无限 `pumpAndSettle` 卡死（尤其是存在持续动画或周期定时器时）。
- **测试隔离与资源释放**：每个启动 `TestHubDaemonHarness` 或 `HttpServer` / `grpc.Server` 的用例必须在 `addTearDown` / `tearDown` 中关闭服务端并调用 `HubRelayClient.clearConnectPreferredHubsForTest()` 防止跨用例状态污染。

## 反模式

- 单个测试文件突破 400 行上限，或把所有新回归用例不断追加进已有逼近 400 行的文件（如 `bug_0184_mobile_reconnect_and_rtt_test.dart` 已 397 行、`mobile_state_races_and_biometric_test.dart` 已 389 行）。
- 在 `test/unit/` 中导入 `flutter_test` 导致 `make test-unit` 无法由 `dart test` 运行。
- 在测试中使用生产 `reconnectDelays`（长达 8 秒）拖慢套件；应通过 `MobileRuntimeServices(reconnectDelays: ...)` 注入毫秒级退避序列。
- 测试 `ProviderScope` 卸载前未释放自建 `StreamController` 或未等待异步清理，造成跨测试定时器泄露。

## 调试路径

1. **全量本地门禁复核**：运行 `make test`（顺序执行 `check-boundaries` → `analyze` → `test-unit` → `test-integration` → `test-widget`）。
2. **定位单条失败用例**：使用定向过滤命令快速迭代，如 `dart test test/unit/transport/bug_0184_yamux_and_rtt_test.dart -n "<用例名>"` 或 `flutter test test/widget/tri_pane_fullscreen_workspace_test.dart`。
3. **排查 Widget 测试超时或定时器残留**：检查是否误用了 `pumpAndSettle()` 等待循环动画/Yamux 保活定时器，改为有限步 `pump()` 或 `waitUntilFound()`，并确认 `ProviderContainer` / `TestHubDaemonHarness` 已在 `tearDown` 彻底 `dispose()` / `close()`。
4. **核查文件行数红线**：执行 `wc -l test/unit/*/*.dart test/integration/*.dart test/widget/*.dart`，确保所有文件严格 `<= 400` 行。
