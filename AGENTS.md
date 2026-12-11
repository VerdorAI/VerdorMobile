# VerdorMobile

幽篁（Verdor）的移动三端客户端（iOS / Android / HarmonyOS NEXT），基于 `CPF-Flutter` 鸿蒙先锋同步线（`oh-3.50.0-preview` / `Flutter 3.50 / Dart 3.14`），采用「平台原生壳层 × 跨端纯 `widgets` 共享交互渲染器」双层架构，通过 `verdor.core.v1` / `verdor.hub.v1` gRPC 接入远端 `VerdorDaemon` 与 `VerdorHub`。

## 工作前

- **SDK 与鸿蒙先锋同步线**：本仓锁定 `CPF-Flutter` 先锋线 `3.50.0+ohos-0.0.1-pre`（`.fvmrc` -> `~/fvm/versions/3.50.0-ohos-pre`）；开发或真机测试遇鸿蒙引擎/插件回归，优先整理最小复现向 `https://gitcode.com/CPF-Flutter/flutter_flutter` 提交 Issue 共建。
- **UI 包拆分与架构硬红线**：
  - 严禁使用已弃用的内置 `package:flutter/material.dart` 与 `package:flutter/cupertino.dart`；
  - 独立拆分包 `material_ui` 与 `cupertino_ui` **仅允许在 `lib/ui/shell/` 与 `lib/ui/theme/` 使用**；
  - `lib/ui/renderers/` 仅依赖轻量 `package:flutter/widgets.dart`，跨三端 100% 一致；
  - `lib/domain/` 严禁导入任何 `package:flutter/*`，保持纯 Dart 毫秒级可测；
  - 严禁在移动端运行本地 `VerdorDaemon`、本地 Git CLI、嵌入式 HTML 插件 WebView、`.wasm` 或 `eval`。
- **文案与设计红线**：面向用户的界面与错误提示严格遵守 `../VerdorDocument/engineering/spec/0007-product-user-facing-interface-and-ux-writing.md`（零工程黑话、中文引号「」）；所有 `.stitch/` 设计草稿严格本地忽略（遵守 `../VerdorDocument/engineering/spec/0018-product-local-stitch-and-design-prototype-governance.md`），定稿原型统一归口 `../VerdorDocument/.stitch/designs/0018/`。
- **依赖库治理硬门禁**：严格遵守 `../VerdorDocument/engineering/spec/0009-stack-dependency-governance-and-oss-reuse.md` 与 `../VerdorDocument/engineering/spec/0013-stack-mobile-library-registry.md`（严禁擅自引入 `shadcn_ui` / `forui` / `getx` / `flutter_bloc` / `webview_flutter` / `dart_libp2p` 或未评审依赖）。
- **注释规范**：遵循中央 `flutter-doc` 规范（中文 Dartdoc `///`、`library;` 入口文档、开放/私有分区注释与工程文档溯源）。
- **常用校验**：`make check-boundaries`、`make analyze`、`make test-unit`、`make test-widget`、`make test`。

## 按需阅读

- 仓级目录与代码地图：[项目知识索引](./INITDEEP.md)
- 模块分层与跨层边界：[架构总览](./ARCHITECTURE.md)
- 权威设计稿与依赖规范：[design/0018](../VerdorDocument/engineering/design/0018-mobile-project-architecture.md) · [spec/0013](../VerdorDocument/engineering/spec/0013-stack-mobile-library-registry.md) · [plan/0045](../VerdorDocument/plan/0045-mobile-project-bootstrap-and-native-shell-framework.md)
