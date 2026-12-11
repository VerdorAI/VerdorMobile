# VerdorMobile · 项目知识索引

## 目录地图

```text
VerdorMobile/
├── .fvmrc                      # 锁定 CPF-Flutter 3.50.0-ohos-pre 先锋同步线
├── AGENTS.md                   # 仓级 AI 协作与红线约束
├── ARCHITECTURE.md             # 八层单向依赖与原生壳 × 渲染器架构总览
├── Makefile                    # pub-get / check-boundaries / analyze / test / gen-proto / build-*
├── pubspec.yaml                # material_ui + cupertino_ui 拆分包与 spec/0013 锁定依赖
├── proto/                      # verdor.core.v1 与 verdor.hub.v1 契约副本
├── assets/icons/               # 幽篁官方品牌图标资产
├── ios/ · android/ · ohos/     # 三端原生宿主（ohos 默认启用 Impeller）
├── lib/
│   ├── main.dart               # 应用启动入口
│   ├── app/                    # ProviderScope 根装配与 GoRouter 声明式路由
│   ├── core/                   # 断点常量、错误模型、指纹与 seq 工具、proto 生成目录
│   ├── platform/               # 原生「三件套」端口（安全存储 / 生物识别 / 离线推送）
│   ├── transport/              # Direct TLS、TunnelTransport 抽象与 TOFU 公钥钉扎
│   ├── data/                   # 仓储抽象接口层
│   ├── domain/                 # 纯 Dart 领域状态机（零 Flutter 依赖）
│   ├── ui/
│   │   ├── theme/              # 原生浅/暗画布色阶与克制竹青语义 Token
│   │   ├── shell/              # 平台原生壳层（唯一允许 cupertino_ui / material_ui）
│   │   └── renderers/          # 跨三端共享核心交互渲染器（纯 widgets 层）
│   └── features/               # 垂直业务页面：sessions / todo / chat / inspector / devices
└── test/
    ├── unit/                   # 纯 Dart domain & transport 单测
    └── widget/                 # 原生壳与核心渲染器 Widget 冒烟测试
```

## 修改前必查

- 增改依赖前先核对 `../VerdorDocument/engineering/spec/0013-stack-mobile-library-registry.md`；
- 改动视觉布局须对照 `../VerdorDocument/.stitch/designs/0018/` 定稿原型并遵守 `spec/0007` 与 `spec/0018`；
- 每次提交前运行 `make test` 确保边界巡检、静态分析与全部测试通过。
