# VerdorMobile 架构总览

权威架构来源：[`VerdorDocument/engineering/design/0018-mobile-project-architecture.md`](../VerdorDocument/engineering/design/0018-mobile-project-architecture.md)。

## 1. 八层单向依赖边界

```text
app/* -> features/* -> data/* -> transport/* -> core/gen/*
                             -> platform/*   -> core/errors/*
                    -> domain/*              -> core/utils/*
                    -> ui/shell/*   -> ui/theme/* + (cupertino_ui / material_ui)
                    -> ui/renderers/* -> ui/theme/* + package:flutter/widgets.dart (零 UI 包耦合)
```

- `lib/domain/`：**严禁导入 `package:flutter/*`**，纯 Dart 实现时间线 `seq` 归并、审批 `First-Decision-Wins`、SDUI 模型与断流恢复策略，`dart test test/unit/` 毫秒级回归。
- `lib/ui/renderers/`：**仅允许导入 `package:flutter/widgets.dart`**，禁止引入 `material_ui`、`cupertino_ui` 或任何业务仓储，确保三端视觉与触控状态机完全一致。
- `lib/ui/shell/`：唯一允许引入独立拆分包 `cupertino_ui` / `material_ui` 的目录，负责根据运行平台切换原生 3-Tab 导航、二级沉浸对话悬浮顶栏与半模态 Sheet。
- `lib/platform/`：三端原生桥接严格收敛至三件套抽象端口（`SecureStoragePort`、`BiometricPort`、`PushPort`）。

## 2. 导航与交互框架

1. **根层级（原生 3-Tab：「会话 / 待办 / 设备」）**：
   - iOS：底部悬浮分离式液态毛玻璃 3-Tab 药丸 + 独立悬浮圆形 `+` 新建钮；
   - Android / HarmonyOS NEXT：原生 MD3 `NavigationBar`（Tonal 选中药丸 + 待办角标）+ 右下圆角方形 FAB。
2. **二级沉浸对话页**：点击任意会话推入后自动隐藏底部 3-Tab，顶栏收口为 3 枚悬浮玻璃控件（`←` 返回含待批微点 / 设备与引擎下拉胶囊 / 工作区圆钮），底部仅留悬空药丸输入舱。
3. **原生半模态工作区 Sheet**：四段原生切换 `变更 / 文件 / 实况 / 终端`，内置单栏移动端 Unified Diff 与只读终端。
