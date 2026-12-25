# VerdorMobile · 项目知识索引

## 目录地图

```text
VerdorMobile/
├── .fvmrc                      # 锁定 CPF-Flutter 3.50.0-ohos-pre 先锋同步线
├── AGENTS.md                   # 仓级 AI 协作与红线约束
├── ARCHITECTURE.md             # 八层单向依赖、两段式直觉拓扑与三栏全屏手势架构总览
├── Makefile                    # pub-get / check-boundaries / analyze / test / gen-proto / build-hap
├── pubspec.yaml                # 零 material_ui；仅锁定 cupertino_ui、flutter_svg、xterm(core) 等
├── proto/                      # verdor.core.v1 (全量 15 份) 与 verdor.hub.v1 契约副本
├── assets/icons/               # 5 枚官方多色矢量徽标 SVG + 静态矢量 verdor-wordmark.svg
├── ios/ · android/ · ohos/     # 三端原生桥接（AssetStore+AES-GCM / SceneDelegate / BiometricPrompt）
├── lib/
│   ├── main.dart               # 应用启动入口
│   ├── app/                    # VerdorMobileApp 根装配、GoRouter 新拓扑、TOFU 与实况胶囊守卫
│   ├── core/                   # 断点常量、错误模型、指纹与 seq 工具、proto 生成代码
│   ├── platform/               # 六大原生端口（安全存储 / 生物识别 / 实况胶囊 / 扫码 / 推送 / 深链）
│   ├── transport/              # Direct TLS、PureDart E2EE (Noise NK + Yamux)、OAuth2 PKCE、TOFU
│   ├── data/                   # 强类型仓储与 GrpcUsage/Node/Session/Notice/Workspace 实现
│   ├── domain/                 # 纯 Dart 领域状态机（零 Flutter 依赖：计划归约 / 魔术链 / 四态书脊）
│   ├── ui/
│   │   ├── theme/              # 琴漆朱批 × 月下竹影双配色四态令牌（VerdorThemeTokens / PaperInkTokens）与手机同心圆角阶梯（MobileRadii）
│   │   ├── icons/              # 1.75px 线性图标集、VerdorBrandBadge 与 VerdorWordmark
│   │   ├── overlays/           # 无头一体式浮层（HeadlessPopoverShell）、双排主题配色选择器（appearance_pickers）与常驻暗底实况胶囊
│   │   ├── shell/              # TriPaneGestureShell（右翼 100% 全屏铺满）与 AdaptiveSwitch
│   │   └── renderers/          # 纯 widgets 渲染器（Markdown / 语义左轨 / DockedRim / Diff / xterm 终端）
│   └── features/
│       ├── state/              # 独立 Riverpod 状态切片（preferences / usage / projects）
│       ├── workspace_state.dart# 核心连接、会话流与多机摘要状态机
│       ├── hub/                # `/` 启动落地页（我的电脑 / 跨机需处理 / 近期对话）
│       ├── machine/            # `/machine/:deviceId` 三栏手势宿主（TriWorkspaceScreen）
│       ├── sidebar/            # 左翼 326dp 幽篁侧栏抽屉
│       ├── chat/               # 欢迎舞台（WelcomeStageView）与沉浸对话（ConversationStageView）
│       ├── inspector/          # 右翼 100% 全屏铺满工作区（FullScreenWorkspacePane）
│       ├── subpages/           # 独立二级全屏页（SubpageHost：项目 / 用量 / 设置与设备）
│       ├── auth_hub/           # VerdorHub OAuth2 PKCE 登录浮层
│       └── connection/         # 扫码/魔术链/直连配对与 TOFU 指纹阻断视图
└── test/
    ├── unit/                   # 纯 Dart domain & transport 单测
    ├── integration/            # 进程内 gRPC 仓储与 Noise+Yamux E2EE 集成测试（均 <= 400 行）
    └── widget/                 # 手势全屏工作区、落地页、侧栏、对话与二级页组件测试（均 <= 400 行）
```

## 修改前必查

- 增改依赖前先核对 `../VerdorDocument/engineering/spec/0013-stack-mobile-library-registry.md`；
- 改动视觉布局须对照 `../VerdorDocument/.stitch/designs/0018/` 定稿原型并遵守 `spec/0007`、`spec/0008` 与 `spec/0018`；
- 每次提交前运行 `make check-boundaries && make analyze && make test` 确保全部门禁全绿。
