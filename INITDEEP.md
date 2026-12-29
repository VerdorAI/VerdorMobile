<!-- init-deep:synced@8bedd4a -->

# VerdorMobile · 项目知识索引

## 概述

幽篁（Verdor，`verdor.dev`）的移动三端远控客户端（iOS / Android / HarmonyOS NEXT），基于 `CPF-Flutter` 鸿蒙先锋同步线（`3.50.0+ohos-0.0.1-pre` / `Flutter 3.50 / Dart 3.14`），采用「琴漆朱批 × 月下竹影双配色四态 × 桌面同构三栏手势壳层 × 纯 `widgets.dart` 共享交互渲染器」八层单向依赖架构，经统一 `verdor.core.v1` / `verdor.hub.v1` gRPC 协议接入远端 `VerdorDaemon` 与 `VerdorHub`。

## 目录结构

```text
VerdorMobile/
├── .fvmrc                      # 锁定 CPF-Flutter 3.50.0-ohos-pre 先锋同步线
├── .github/workflows/ci.yml    # GitHub Actions 静态门禁（check-boundaries / proto+gen 完整性 / spec/0003 单测 <= 400 行）
├── AGENTS.md                   # 仓级 AI 协作入口与硬红线约束
├── ARCHITECTURE.md             # 八层单向依赖、两段式直觉拓扑与三栏全屏手势架构总览
├── CONTRIBUTING.md             # 贡献流程、PR/Issue 协作政策与门禁规范（另附 CONTRIBUTING.en.md）
├── SECURITY.md                 # 安全底线（Noise NK/TLS 钉扎/TOFU/硬件存储）与漏洞上报通道（另附 SECURITY.en.md）
├── CODE_OF_CONDUCT.md          # Contributor Covenant v2.1 中文社区行为准则（另附 CODE_OF_CONDUCT.en.md）
├── Makefile                    # pub-get / check-boundaries / analyze / test / gen-proto / build-ios / build-apk / build-hap
├── pubspec.yaml                # 零 material_ui；仅锁定 cupertino_ui、flutter_riverpod、go_router、grpc、cryptography、flutter_svg、xterm(core)、fl_chart 等
├── analysis_options.yaml       # strict-casts / strict-inference / strict-raw-types 与单引号等 linter 规则
├── proto/                      # verdor.core.v1 (全量 16 份) 与 verdor.hub.v1 (1 份) 共 17 份公开契约副本
├── assets/icons/               # 5 枚官方多色矢量徽标 SVG + 静态矢量 verdor-wordmark.svg + 2 枚 PNG 图标
├── ios/ · android/ · ohos/     # 三端原生宿主与桥接（Keychain/SceneDelegate/AVFoundation/PHPicker · Keystore AES-GCM/BiometricPrompt/PhotoPicker+受限CameraProvider · AssetStore+AES-GCM/LiveViewKit/ScanKit/Photo+Camera+DocumentPicker）
├── lib/
│   ├── main.dart               # 应用启动入口（ProviderScope + VerdorMobileApp）
│   ├── app/                    # VerdorMobileApp 根装配、GoRouter 两段式拓扑、系统栏反色、TOFU 阻断与实况胶囊守卫
│   ├── core/                   # 断点与环形窗常量、VerdorError 统一错误模型、指纹与 seq 工具、proto 生成代码（gen/）
│   ├── platform/               # 七大原生能力端口与 MethodChannel 降级封装（见下层索引）
│   ├── transport/              # Direct TLS 钉扎、PureDart E2EE (Noise NK + Yamux)、OAuth2 PKCE、HubRelayClient、TOFU（见下层索引）
│   ├── data/                   # 强类型领域仓储与六大 Grpc*Repository 实现（见下层索引）
│   ├── domain/                 # 纯 Dart 领域状态机（零 Flutter 依赖：时间线/计划归约/双轨问答与插件审批/双车道队列/子代理/检查点/恢复，见下层索引）
│   ├── ui/                     # 双配色四态令牌、图标、无头浮层、三栏手势壳层与纯 widgets 渲染器（见下层索引）
│   └── features/               # Riverpod 单向状态切片、落地页、三栏宿主、侧栏、零跳动分页对话舞台、独立输入舱、全屏工作区与二级页（见下层索引）
└── test/                       # unit / integration / widget 三层测试（全部单文件 <= 400 行，见下层索引）
```

## 代码地图

| 入口 / 模块 | 关键路径 | 职责边界 |
| --- | --- | --- |
| 应用启动与根路由装配 | `lib/main.dart` · `lib/app/app.dart` | `WidgetsApp.router` + `GoRouter`（`/`、`'/machine/:deviceId'`、`'/projects'`、`'/usage'`、`'/settings'`）、`AppLifecycleListener.onResume`、全局 `VerdorThemeScope`、TOFU 阻断弹窗与 `InAppLiveCapsule` 降级层 |
| 核心常量、错误与生成桩 | `lib/core/config/app_config.dart` · `lib/core/errors/verdor_error.dart` · `lib/core/utils/fingerprint_format.dart` · `lib/core/gen/` | 响应式断点（`600dp`/`840dp`）、环形窗上限（`2048`）、6 类 `VerdorErrorKind`、指纹分组工具与 `protoc` 生成的 Dart gRPC Stub（禁手改） |
| 原生能力桥接层 | `lib/platform/` · `ios/Runner/VerdorNativePlugin.swift` · `android/.../VerdorNativePlugin.kt` · `ohos/.../VerdorNativePlugin.ets` | 七大抽象端口与 7 条固定 `MethodChannel`（安全存储 / 生物识别 / 实况胶囊 / 扫码 / 推送 / 深链 / 零常驻权限媒体与文档采集），详见 `lib/platform/INITDEEP.md` |
| 传输与零知识安全层 | `lib/transport/` | Direct TLS（`cert_sha256` + Bearer `vpair_->vdir_` 换票）、PureDart E2EE（Noise NK + Yamux v0）、OAuth2 PKCE、Hub Happy Eyeballs 并发回退与 TOFU，详见 `lib/transport/INITDEEP.md` |
| 数据仓储层 | `lib/data/` | `GrpcNode` / `GrpcSession` / `GrpcNotice` / `GrpcUsage` / `GrpcWorkspace` / `GrpcPlugin` 六大仓储、原生工具映射与 `spec/0007` 项目名清洗，详见 `lib/data/INITDEEP.md` |
| 纯 Dart 领域层 | `lib/domain/` | 零 Flutter 依赖的时间线归并、计划与上下文构成归约、双轨交互式提问与 6 类 Harness 编码矩阵、插件写操作审批、多模态附件配额、双车道队列与子代理/检查点模型，详见 `lib/domain/INITDEEP.md` |
| 共享视觉与手势壳层 | `lib/ui/` · `lib/ui/renderers/` | 双配色四态令牌、45 枚矢量图标、无头浮层、`TriPaneGestureShell`、`AdaptiveSwitch` 与纯 `widgets.dart` 共享渲染器群，详见 `lib/ui/INITDEEP.md` |
| 业务视图与状态切片 | `lib/features/` | `workspace_state.dart`、`state/{preferences,projects,usage,session_delivery,subagent_inspector}_state.dart` 与业务视图目录，详见 `lib/features/INITDEEP.md` |
| 自动化测试套件 | `test/{unit,integration,widget}/` | 纯 Dart 单测、进程内真实 E2EE/gRPC 集成测试与交互 Widget 测试，详见 `test/INITDEEP.md` |

## 模块架构

本仓遵循「八层单向依赖 × 两段式直觉拓扑 × 桌面同构三栏手势空间」架构：

- 顶层 `app/` 负责纯 `WidgetsApp.router` 根路由与全局安全/实况守卫，装配 `features/`；
- `features/` 驱动真实 `data/` 仓储、`domain/` 纯 Dart 状态机与 `ui/` 视觉组件，运行时原生依赖收口于 `MobileRuntimeServices`；
- `data/` 消费统一 `ClientChannel`（`transport/` 屏蔽直连 TLS 与 Hub Noise NK + Yamux 隧道差异，零协议分叉）；
- `domain/` 严禁导入任何 `package:flutter/*`；`ui/` 禁止反向依赖业务/数据/传输/平台层，`cupertino_ui` 严格隔离于 `app/` 与 `ui/shell/`，`fl_chart` 单点收口于 `lib/ui/renderers/verdor_chart_renderer.dart`，`xterm` 仅允许导入 `package:xterm/core.dart`。

完整层级依赖图、手势拓扑与宽屏适配契约见 [ARCHITECTURE.md](./ARCHITECTURE.md)；权威设计规范见 [design/0018](../VerdorDocument/engineering/design/0018-mobile-project-architecture.md)、[design/0083](../VerdorDocument/engineering/design/0083-mobile-dual-palette-theme-system-and-switching-design.md) 与 [design/0096](../VerdorDocument/engineering/design/0096-mobile-full-feature-parity-and-phased-architecture-design.md)。

## 导航指南

| 任务 | 位置 | 说明 |
| --- | --- | --- |
| 修改顶层路由、页面转场、系统栏反色或全局 TOFU/实况守卫 | `lib/app/app.dart` | `GoRouter` 五条路由、`VerdorThemeScope`、`AppLifecycleListener` |
| 调整响应式断点、环形缓冲阈值或统一错误码 | `lib/core/config/app_config.dart` · `lib/core/errors/verdor_error.dart` | 修改后同步排查 `SessionRecoveryCoordinator` 与错误提示文案 |
| 同步后端 Protobuf 契约并重新生成 Dart Stub | `proto/` · `Makefile` (`gen-proto`) | 生成至 `lib/core/gen/`，严禁手动编辑生成文件 |
| 排查/修改三端原生安全存储、生物识别、扫码、深链或实况窗 | [lib/platform/INITDEEP.md](./lib/platform/INITDEEP.md) | 覆盖 Dart 端口及 iOS / Android / HarmonyOS 三端原生插件 |
| 排查/修改直连 TLS、Noise NK、Yamux、OAuth2 或 Hub 控面 | [lib/transport/INITDEEP.md](./lib/transport/INITDEEP.md) | 含 `BUG 0184` 保活、背压与 RTT 实测约定 |
| 排查/修改 gRPC 仓储、项目名清洗或 Diff/PTY 解析 | [lib/data/INITDEEP.md](./lib/data/INITDEEP.md) | 五大 `Grpc*Repository` 与 `SessionSummary` |
| 修改时间线归并、计划归约、审批收敛或 `verdor://` 校验 | [lib/domain/INITDEEP.md](./lib/domain/INITDEEP.md) | 纯 Dart 零 Flutter 依赖层 |
| 修改双配色四态主题、图标、无头浮层、三栏壳层或渲染器 | [lib/ui/INITDEEP.md](./lib/ui/INITDEEP.md) · [lib/ui/renderers/INITDEEP.md](./lib/ui/renderers/INITDEEP.md) | 视觉与交互原语层 |
| 修改落地页、三栏工作区、侧栏、对话舞台、二级页或状态机 | [lib/features/INITDEEP.md](./lib/features/INITDEEP.md) | Riverpod 状态切片与全部业务页面 |
| 编写或调试单元测试、集成测试与 Widget 测试 | [test/INITDEEP.md](./test/INITDEEP.md) | `spec/0003` 单文件 `<= 400` 行与进程内 E2EE 脚手架 |
| 修改 CI 架构红线、Proto 完整性或测试防膨胀门禁 | [`.github/workflows/ci.yml`](./.github/workflows/ci.yml) | 自动执行 `make check-boundaries`、16 份 `verdor.core.v1` + 1 份 `verdor.hub.v1` 共 17 份公开 proto 与 `lib/core/gen` 桩校验及 `<= 400` 行 / 零 `skip`/`solo` 巡检 |

## 约定

- **修改前必查依赖台账**：增改任何依赖前先核对 [spec/0013](../VerdorDocument/engineering/spec/0013-stack-mobile-library-registry.md) 与 [spec/0009](../VerdorDocument/engineering/spec/0009-stack-dependency-governance-and-oss-reuse.md)，严禁擅自引入 `material_ui` / `shadcn_ui` / `forui` / `getx` / `flutter_bloc` / `webview_flutter` / `dart_libp2p` 或未评审包。
- **修改前必查视觉与文案红线**：改动视觉布局须对照 `../VerdorDocument/.stitch/designs/0018/` 定稿原型并遵守 [spec/0007](../VerdorDocument/engineering/spec/0007-product-user-facing-interface-and-ux-writing.md)、[spec/0008](../VerdorDocument/engineering/spec/0008-product-ui-ux-motion-and-philosophy-sop.md)、[spec/0015](../VerdorDocument/engineering/spec/0015-product-border-radius-and-shape-system.md)、[spec/0018](../VerdorDocument/engineering/spec/0018-product-local-stitch-and-design-prototype-governance.md) 与 [spec/0020](../VerdorDocument/engineering/spec/0020-product-motion-spring-system-and-choreography-sop.md)。
- **架构静态门禁**：每次提交前必须运行 `make check-boundaries && make analyze && make test` 确保全部门禁全绿（校验 `domain` 零 Flutter、`renderers` 零壳层库、`cupertino_ui` 仅限 `app/` 与 `ui/shell/`、`xterm` 仅限 `core.dart`、`fl_chart` 单点收口、全仓零 `material_ui`/内置 `material`/`cupertino`、`ui/` 零反向依赖）。
- **鸿蒙先锋同步线与原生合规**：锁定 `.fvmrc` 指定的 `3.50.0-ohos-pre`（`CPF-Flutter`）与 HarmonyOS API 26 工具链，三端原生能力遵守 [spec/0019](../VerdorDocument/engineering/spec/0019-mobile-native-sdk-integration-and-os-compliance.md)。
- **测试与注释规范**：单测试文件严格 `<= 400` 行、零 `.skip`、零模拟假数据（[spec/0003](../VerdorDocument/engineering/spec/0003-testing-unit-and-ai-anti-bloat.md)）；注释遵循中央 `flutter-doc` 规范（中文 `///`、`library;` 入口文档、开放/私有分区注释与工程文档溯源）。

## 反模式

- 手动修改 `lib/core/gen/` 下的自动生成代码，或未同步 `VerdorDaemon` / `VerdorHub` 协议就擅自改 `proto/`。
- 在移动端运行本地 `VerdorDaemon`、本地 Git CLI、嵌入式 HTML 插件 WebView、`.wasm` 或 `eval`。
- 在 UI 或状态层塞入假数据、模拟开关、旧版纸墨轩墨绿硬编码或工程黑话报错文案。
- 在 `Makefile` 或本地脚本中使用 `! grep` 检测架构红线（目录缺失退出码 `2` 会被误判为通过；须沿用严格 `rc -eq 1` 写法）。
- 忽略 `analysis_options.yaml` 中的 `strict-casts` / `strict-inference` / `strict-raw-types` 强类型检查。

## 常用命令

```bash
# 拉取依赖（默认自动使用 ~/fvm/versions/3.50.0-ohos-pre/bin/flutter）
make pub-get

# 架构硬红线静态巡检（7 项边界检查）
make check-boundaries

# Dart / Flutter 静态分析
make analyze

# 分层执行测试
make test-unit          # dart test test/unit/
make test-integration   # dart test test/integration/
make test-widget        # flutter test test/widget/

# 全量本地门禁（check-boundaries + analyze + 三层测试）
make test

# 同步 proto 后重新生成 Dart gRPC Stub（需先安装 protoc-gen-dart）
make gen-proto

# 三端构建产物
make build-ios          # flutter build ios --no-codesign
make build-apk          # flutter build apk --release
make build-hap          # flutter build hap --release（自动注入 HOS_SDK_HOME / DEVECO_SDK_HOME）
```

## 调试路径

1. **架构或分析报错**：先执行 `make check-boundaries && make analyze` 精准定位违规导入或强类型/lint 问题。
2. **协议与隧道故障**：依次执行 `make test-unit` → `make test-integration`，先在纯 Dart 进程内排除 Noise NK / Yamux / Direct TLS / gRPC 仓储问题，再进入 [lib/transport/INITDEEP.md](./lib/transport/INITDEEP.md) 或 [lib/data/INITDEEP.md](./lib/data/INITDEEP.md) 细查。
3. **页面状态、手势或换肤异常**：执行 `make test-widget` 并结合 [lib/features/INITDEEP.md](./lib/features/INITDEEP.md) 与 [lib/ui/INITDEEP.md](./lib/ui/INITDEEP.md) 定位代际竞态、`VerdorThemeScope` 或手势物理边界。
4. **三端原生通道或鸿蒙真机构建问题**：核对 `.fvmrc`、`HOS_SDK_HOME`/`DEVECO_SDK_HOME` 与 [lib/platform/INITDEEP.md](./lib/platform/INITDEEP.md)；若确认为鸿蒙引擎回归，整理最小复现向 `CPF-Flutter/flutter_flutter` 提交 Issue。

## 引用

- [lib/platform · 知识索引](./lib/platform/INITDEEP.md) — 七大原生端口、MethodChannel 降级与 iOS/Android/HarmonyOS 桥接
- [lib/transport · 知识索引](./lib/transport/INITDEEP.md) — Direct TLS 钉扎、Noise NK + Yamux 零知识隧道、OAuth2 PKCE 与 Hub 控面
- [lib/data · 知识索引](./lib/data/INITDEEP.md) — 六大 `verdor.core.v1` gRPC 仓储与字段清洗契约
- [lib/domain · 知识索引](./lib/domain/INITDEEP.md) — 零 Flutter 依赖的纯 Dart 领域状态机与模型
- [lib/ui · 知识索引](./lib/ui/INITDEEP.md) — 双配色四态令牌、图标、无头浮层、三栏手势壳层与渲染器总览
- [lib/features · 知识索引](./lib/features/INITDEEP.md) — Riverpod 状态切片与两段式直觉拓扑全部页面
- [test · 知识索引](./test/INITDEEP.md) — 三层测试体系、`spec/0003` 红线与进程内 E2EE 测试脚手架
