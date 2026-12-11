# VerdorMobile

幽篁（Verdor，`verdor.dev`）的移动三端远控客户端，面向 **iOS**、**Android** 与 **HarmonyOS NEXT（`ohos`）**，聚焦离开电脑后的异步巡检、一键权限审批、轻量化对话与随手查看变更/终端。

## 核心架构

- **SDK 基线**：`CPF-Flutter` 鸿蒙先锋同步线 **`3.50.0+ohos-0.0.1-pre`**（`oh-3.50.0-preview`，对齐上游 `Flutter 3.50 / Dart 3.14`），三端默认 **Impeller**（鸿蒙同步启用 **HCPP**）。
- **界面双层架构**：
  - **平台原生壳层（`lib/ui/shell/`）**：采用 `Flutter 3.50` 独立拆分的 `cupertino_ui` 与 `material_ui` 贴合各系统原生范式——根层级原生 3-Tab（会话 / 待办 / 设备），推入二级对话立即隐藏底栏回归极简悬浮画布，工作区收口于原生半模态 Sheet。
  - **跨端共享交互渲染器（`lib/ui/renderers/`）**：仅依赖纯 `package:flutter/widgets.dart`，承载过程轨、权限审批（含生物识别与跨端同步撤卡）、多选提问、声明式插件卡、三模态回退与移动端单栏 Diff。
- **通信与零知识安全**：全套 `verdor.core.v1` / `verdor.hub.v1` gRPC 零协议分叉，支持直连 TLS（`cert_sha256` 钉扎）与 `VerdorHub` 零知识 E2EE 隧道（TOFU 公钥钉扎）。

## 快速开发

```bash
# 1. 拉取依赖
make pub-get

# 2. 架构边界巡检 + 静态分析 + 单测 + Widget 测试
make test

# 3. 同步 proto 后生成 Dart Stub（需先安装 protoc-gen-dart）
make gen-proto
```

详见 [ARCHITECTURE.md](./ARCHITECTURE.md) 与 [INITDEEP.md](./INITDEEP.md)。
