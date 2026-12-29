<!-- init-deep:synced@8bedd4a -->

# lib/data · 知识索引

## 概述

封装面向 `features/` 的强类型数据仓储层，基于统一 `ClientChannel` 消费 `lib/core/gen/verdor/core/v1/` 生成的 gRPC Stub，将底层 Protobuf 消息归并、清洗并映射为符合 `spec/0007` 文案规范与 `lib/domain/` 契约的领域模型。

## 目录结构

```text
lib/data/
├── mobile_repositories.dart       # SessionSummary（含四态 spineKind、controlMode、undo/redo 计数）与 MobileWorkspaceRepository 抽象接口
├── grpc_mobile_repositories.dart  # 五大核心 gRPC 仓储：GrpcNode / GrpcSession / GrpcNotice / GrpcUsage / GrpcWorkspace 及 HydratedSessionSnapshot
├── grpc_plugin_repository.dart    # PluginRepository 与 GrpcPluginRepository（插件视图、<=1MiB 分片资产缓存及插件宿主写操作审批）
└── native_tool_mapper.dart        # NativeToolMapper（原生内置工具微卡映射与高危域生物识别门禁判定）
```

## 导航指南

| 任务 | 位置 | 说明 |
| --- | --- | --- |
| 修改会话概要字段或四态书脊判定优先级 | `mobile_repositories.dart` | `SessionSummary.spineKind`：待处理 > 运行中 > 未读新完成 > 空闲；含 `controlMode` / `undoCount` / `redoCount` |
| 节点握手、直连换票、引擎发现与项目库接口 | `grpc_mobile_repositories.dart` (`GrpcNodeRepository`) | `handshake`、`issueDirectCredential`、`listHarnesses`、`warmupHarness`、`getConfigSummary`、`listProjects`、`listRegisteredRepos`、`inspectRegisteredRepo` |
| 会话列表、流式建会、快照对称水合、分页、双轨审批、队列与检查点 Diff 回退/重做 | `grpc_mobile_repositories.dart` (`GrpcSessionRepository`) | `listSessions`、`createSessionStream`、`getSessionSnapshot`（水合非阻塞 `ask_question`、双车道队列与 `recentEvents` 子代理轨迹）、`listSessionMessages`、`getSessionCommandResult`、`inspectTurnCheckpoints`、`getTurnCheckpointDiff`、`rollbackSessionDetailed`、`redoSession`、`deliverTurn`、`resolveApprovalDetailed`、`manageDelivery`、`clearQueue`、`sendSlashCommand`、`cancelSubagent`、`takeoverSession`、`releaseSessionControl` |
| 跨会话全局审批与撤卡轻通知流 | `grpc_mobile_repositories.dart` (`GrpcNoticeRepository`) | `watchNotices(afterNoticeId: ...)` |
| 订阅配额与近 7 日消耗总览 | `grpc_mobile_repositories.dart` (`GrpcUsageRepository`) | `getUsageOverview`、`refreshQuota`、`mapOverviewResponse`（含旧版 Daemon 温和降级） |
| Git 状态/Diff、目录文件、`@`/`/` 补全、历史原图读取与 PTY 终端 | `grpc_mobile_repositories.dart` (`GrpcWorkspaceRepository`) | `getGitStatus`、`getFileDiff`、`listDirectory`、`readWorkspaceFile`、`completeMention`、`listCommands`、`readExternalFile(allowBinaryImage: true)`、`listSkills`、`updateSessionSkills`、`listWorktrees`、`listBackgroundTasks`、`createUserTerminal`、`writePtyInput`、`watchBackgroundOutput` |
| 插件声明式视图、静态资产分片缓存与宿主写操作审批 | `grpc_plugin_repository.dart` (`GrpcPluginRepository`) | `listPlugins`、`getPluginView`、`invokePluginAction`、`readPluginAssetChunk`、`reportPluginWindowState`、`listPendingPluginApprovals`、`resolvePluginApproval` |

## 约定

- **严守 `spec/0007` 项目名清洗**：`GrpcSessionRepository.resolveSessionProjectName` 优先从 `mountedRepos` 提取可读 `mountAlias` / 目录名，显式过滤内部不透明 ID（`proj_*` / `sess_*` / UUID / 十六进制哈希）与虚拟投影路径（`~/.verdor/daemon/p/<hash>`），无挂载时统一回退为「自由对话」。
- **流断层显式信号转换**：`GrpcSessionRepository.watchSession` 收到 `StreamGapEvent` 时必须立即抛出 `VerdorError(kind: VerdorErrorKind.streamGap)`，驱动上层触发全量快照重建。
- **旧版 Daemon 向后兼容**：`GrpcUsageRepository` 捕获 `StatusCode.unimplemented` 时返回 `UsageOverviewModel(unsupportedByDaemon: true)`，不崩溃且呈现温和升级提示；`mapOverviewResponse` 必须防御非有限浮点数（`NaN`/`Infinity`）、统计全部 5 类 Token（含 `cacheReadTokens` / `cacheWriteTokens`），并按设备本地 `todayKey` 标注「今日」。
- **终端输出保真**：`GrpcWorkspaceRepository.watchBackgroundOutput` 按原始 UTF-8 分块（`allowMalformed: true`）直接流式产出，禁止按换行符切碎以保护 ANSI 转义序列与 `\r` 进度条。
- **高危审批识别**：`GrpcSessionRepository.mapPendingApproval` 对含 `bash`/`shell`/`exec`/`terminal`/`write`/`delete`/`push` 的工具自动标记 `requiresBiometric: true`。
- **单通道零分叉**：全部仓储仅接收 `grpc_api.ClientChannel`，不感知底层是 Direct TLS 还是 Hub E2EE 隧道。

## 反模式

- 直接向 `features/` 暴露原始未清洗的 `projectId`、`projectionDir` 或内部投影哈希路径。
- 在 `getSessionSnapshot` 中直接覆盖列表而不经 `TimelineReducer.merge` 去重排序，或忽略 `recentEvents` 中的 `usageUpdated` / `turnSettled` 上下文窗口指标与计划工具事件。
- 在 `watchBackgroundOutput` 中用 `LineSplitter` 切割 PTY 字节流，导致终端进度条与彩色转义序列乱码。
- 对未知或缺失的上下文总容量捏造默认分母（如 `200k`），或对非有限 `usedPercent` 直接 `.round()` 触发运行时 `UnsupportedError`。

## 调试路径

1. **回归验证全部 gRPC 仓储映射与边界**：运行 `dart test test/integration/grpc_core_repos_test.dart test/integration/grpc_usage_and_skills_test.dart test/integration/session_snapshot_and_usage_regression_test.dart`。
2. **排查会话项目名显示异常或出现哈希串**：检查 `GrpcSessionRepository.resolveSessionProjectName` 与 `_virtualProjectionRegex` / `_opaqueIdRegex` 匹配逻辑。
3. **排查用量页面数据缺失或 NaN 异常**：检查 `GrpcUsageRepository.mapOverviewResponse` 对 `usedPercent.isFinite`、`dailyBuckets` 总 Token 汇总与 `todayKey` 时区偏移（`tzOffsetMinutes`）的处理。
4. **同步最新后端协议**：若 `proto/verdor/core/v1/*.proto` 更新，先运行 `make gen-proto` 再更新对应仓储字段映射（禁止手改 `lib/core/gen/`）。
