# 贡献指南（Contributing to VerdorMobile）

**简体中文** · [English](./CONTRIBUTING.en.md)

感谢你关注 **幽篁（Verdor，`verdor.dev`）移动三端客户端（VerdorMobile）**！

本仓库面向 **iOS**、**Android** 与 **HarmonyOS NEXT（`ohos`）**，遵循「琴漆朱批 × 月下竹影双配色四态 × 桌面同构三栏手势壳层 × 纯 `widgets.dart` 共享交互渲染器」架构。

## PR 与 Issue 协作政策（必读）

1. **当前阶段暂不接受外部 PR**：项目正处于主体能力建设与三端体验完善期，**当前阶段拒绝所有外部 Pull Request**；如遇缺陷、兼容问题或有功能建议，请统一提交 **Issue**。
2. **主体完善后仅开放 `Fix` 类型 PR**：待软件主体完善并正式开放 PR 后，**仅允许提交 `Fix` 类型（缺陷修复、平台适配修复、文案/文档纠偏等）的 PR**，用于对现有内容进行快速补丁修复。
3. **`Feature` 新特性不接受直接 PR，统一走 Issue 审定**：外部直接提交的 `Feature` 往往代表各自不同的产品想法，容易让客户端变得臃肿、交互相互排斥并最终不可维护。所有新功能设想请先提交 **Issue**，经核心团队审定并作出决策后再安排开发。

> 下文保留的开发环境、架构红线与本地门禁，用于核心开发协作、本地复现排查，以及未来开放 `Fix` 补丁 PR 时的统一基线。

---

## 开发环境基线

1. **Flutter / Dart SDK 先锋同步线**：
   - 本仓通过 `.fvmrc` 锁定 `CPF-Flutter` 鸿蒙先锋同步线 **`3.50.0+ohos-0.0.1-pre`**（默认路径 `~/fvm/versions/3.50.0-ohos-pre`，对齐上游 `Flutter 3.50 / Dart 3.14`）；
   - 如在开发或真机验证中遇到鸿蒙引擎回归问题，请优先整理最小复现向 [`CPF-Flutter/flutter_flutter`](https://gitcode.com/CPF-Flutter/flutter_flutter) 提交 Issue 共建。
2. **HarmonyOS NEXT 工具链**：
   - API 26 工具链由 `Makefile` 自动探测并注入 `HOS_SDK_HOME` 与 `DEVECO_SDK_HOME`（默认探测 `~/command-line-tools/sdk` 或 `/Applications/DevEco-Studio.app/Contents/sdk`）。
3. **拉取依赖与同步 Proto**：
   - 执行 `make pub-get` 安装 Dart / Flutter 依赖；
   - 修改 `proto/verdor/core/v1/*.proto` 或 `proto/verdor/hub/v1/*.proto` 后执行 `make gen-proto` 重新生成 Stub（需安装 `protoc-gen-dart`），**严禁手改 `lib/core/gen/`**。

---

## 架构与代码硬门禁

提交任何变更前，请确认满足以下全部硬性约束：

1. **UI 包拆分与八层单向依赖红线**（由 `make check-boundaries` 自动巡检）：
   - 全仓**严禁**导入 `material_ui`、已弃用的内置 `package:flutter/material.dart` 与 `package:flutter/cupertino.dart`；
   - 独立拆分包 `cupertino_ui` **仅允许**在 `lib/app/` 与 `lib/ui/shell/` 使用；
   - `lib/ui/renderers/` 仅依赖轻量 `package:flutter/widgets.dart`，终端仅允许导入 `package:xterm/core.dart`（禁止 `xterm.dart` / `ui.dart`），图表库 `package:fl_chart` 严格单点收口于 `lib/ui/renderers/verdor_chart_renderer.dart`；
   - `lib/domain/` **严禁**导入任何 `package:flutter/*`，保持纯 Dart 毫秒级可测；
   - `lib/ui/` 禁止反向导入 `features/`、`data/`、`transport/`、`platform/`；
   - 严禁在移动端运行本地 `VerdorDaemon`、本地 Git CLI、嵌入式 HTML 插件 WebView、`.wasm` 或 `eval`。
2. **依赖库治理硬门禁**：
   - 严禁擅自修改 `pubspec.yaml` 引入未评审依赖（严禁引入 `material_ui` / `shadcn_ui` / `forui` / `getx` / `flutter_bloc` / `webview_flutter` / `dart_libp2p`）；若涉及新增或调整第三方包，因关联团队技术选型与供应链决策，须先经核心维护团队评审。
3. **测试与防膨胀规范**：
   - 严格保持单测试文件 **`<= 400` 行**、**零 `.skip` / `.solo`**、**零模拟假业务数据**；
   - 静态分析遵循 `analysis_options.yaml`（`strict-casts`、`strict-inference`、`strict-raw-types` 与 linter 规则）。
4. **文案、视觉动效与原生合规基线**：
   - 面向用户的界面文案与错误提示须保持自然简体中文、中文引号「」、零工程黑话与零 Emoji 功能图标；
   - 视觉双配色四态、弹簧动效、同心圆角阶梯及 iOS / Android / HarmonyOS 原生桥接与权限合规改动均关联团队统一产品与架构决策，须经核心维护团队评审。
5. **中文 Dartdoc 注释规范**：
   - 公开 API 与核心模块保持清晰的中文 `///` Dartdoc 注释、文件级 `library;` 入口说明与开放/私有分区边界。

---

## 本地校验与提交流程（开放 `Fix` PR 后适用 / 核心开发基线）

> 再次提醒：**当前阶段拒绝外部 PR**，请优先提交 Issue 反馈问题或提出 Feature 设想；待主体完善开放 PR 后，外部贡献仅限 `Fix` 补丁类型。

1. Fork 本仓库并从主干切出聚焦单一问题的修复分支（如 `fix/...`），不夹带未经审定的新特性；
2. 修改前查阅 [INITDEEP.md](./INITDEEP.md)、对应子模块 `INITDEEP.md` 与 [ARCHITECTURE.md](./ARCHITECTURE.md)；
3. 完成修复后运行全量本地门禁（涉及鸿蒙构建时追加 `make build-hap`）：

```bash
make check-boundaries
make analyze
make test-unit
make test-integration
make test-widget
# 或一键运行全量门禁：
make test
# 鸿蒙 Release HAP 构建验证：
make build-hap
```

4. 确认新增/修改的测试文件均满足 `<= 400` 行，且无未清理的本地临时设计草稿或构建缓存；
5. 提交 `Fix` Pull Request，清晰说明问题复现路径、根因、验证命令结果与影响范围。

---

## 社区规范与安全报告

- 所有参与协作的开发者须遵守 [CODE_OF_CONDUCT.md](./CODE_OF_CONDUCT.md)；
- 如发现安全漏洞，请勿在公开 Issue 披露，详见 [SECURITY.md](./SECURITY.md)。
