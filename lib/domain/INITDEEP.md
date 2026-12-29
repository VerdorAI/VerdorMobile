<!-- init-deep:synced@8bedd4a -->

# lib/domain · 知识索引

## 概述

纯 Dart 业务领域模型与确定性状态机层，承载时间线归并、计划步骤归约、跨端审批冲突收敛、前后台恢复策略、`verdor://` 魔术链安全校验、声明式卡片与多机摘要聚合，**严禁导入任何 `package:flutter/*`**，确保毫秒级无头单测回归。

## 目录结构

```text
lib/domain/
├── approval/
│   ├── approval_models.dart          # ApprovalDecisionState、PendingApproval（含跨会话来源与 Elicitation 字段）、ApprovalCoordinator
│   ├── ask_question_models.dart      # MobileApprovalKind、AskQuestionPayload、ElicitationFormSpec、ParsedElicitationUrlHost、PendingTurnAskQuestion 与 6 类 Harness 编码器 AskQuestionCodec
│   └── plugin_approval_models.dart   # PendingPluginApproval、PluginApprovalLifecycle 与 PluginApprovalCoordinator
├── recovery/
│   ├── magic_link_parser.dart        # VerdorMagicLinkParser 与 ParsedVerdorMagicLink 密封类（design/0047 白名单）
│   ├── notice_liveness_policy.dart   # NoticeLivenessPolicy（节点级通知保活软/硬看门狗与 60s 有界重连预算窗）
│   └── session_recovery.dart         # SessionRecoveryCoordinator（after_seq 增量补流 vs 2048 窗口超限全量快照）
├── sdui/
│   ├── plugin_window_models.dart     # 插件独立窗口蓝图、声明式视图节点、图集动画规格与 $host 活动态模型
│   └── sdui_models.dart              # RollbackMode（三模态）、SduiCardModel / SduiMetric、DiffFileModel / DiffLineModel
├── session/
│   ├── checkpoint_diff_models.dart   # CheckpointFileChangeItem（保留 mountKey）、TurnCheckpointItem、SessionCheckpointsSnapshot、CheckpointFileDiffPreview
│   ├── delivery_queue_models.dart    # 三层附件模型、AttachmentQuotaValidator、ComposerTriggerDetector、DeliveryQueueSnapshot / DeliveryQueueReducer、InFlightCommandRecord、formatBootstrapPhaseCopy
│   └── subagent_models.dart          # MobileSessionControlMode、SessionControlBannerState、SubagentThreadSnapshot / SubagentThreadReducer
├── timeline/
│   ├── context_composition.dart      # 上下文窗口六大分类构成与二级明细纯 Dart 模型（design/0095）
│   ├── native_tool_models.dart       # 原生内置工具强类型微卡领域模型与终态单调合并锁（design/0093）
│   ├── plan_extractor.dart           # 服务端一等 SessionPlanSnapshot 归约器、降级提取器与 ContextWindowSnapshot
│   └── timeline_models.dart          # TimelineItem 密封类（含附件/引用、关联子代理 ID 与 SlashOutputTimelineItem）及 TimelineReducer
└── workspace/
    └── mobile_domain_models.dart     # SessionSpineKind、ColorPalette、ThemePreference、MotionPreference、ReviewedFileKey、Usage/Project/Harness 与多机缓存模型
```

## 导航指南

| 任务 | 位置 | 说明 |
| --- | --- | --- |
| 修改时间线乱序合并、过程轨排序或流式增量拼接 | `timeline/timeline_models.dart` | `TimelineReducer.merge`、`appendAssistantDelta`、`upsertProcessStep`、`SlashOutputTimelineItem` |
| 修改双轨提问解析、6 类引擎答案序列化或防钓鱼 URL 提取 | `approval/ask_question_models.dart` | `AskQuestionCodec`（Claude `answers[question]` / Codex `answers[id]` / Pi `selectedValue` / ACP Form 原生布尔值 / ACP URL 主机提取 / 非阻塞 `【问答确认】`） |
| 修改插件宿主写操作审批生命周期与会话归属过滤 | `approval/plugin_approval_models.dart` | `PendingPluginApproval.actionKindLabel`、`isActionableAt`、`PluginApprovalCoordinator` |
| 修改多模态附件配额、`@`/`/` 触发检测或双车道队列归约 | `session/delivery_queue_models.dart` | `AttachmentQuotaValidator`（`16 项 / 图 10M / 文 4M / 总 20M / 禁压缩包`）、`DeliveryQueueReducer`（无 ID 引擎项防撤回、`evaluateCommandResult`） |
| 修改外部子代理独立轨迹归约或 `SubSession` 控制模式 | `session/subagent_models.dart` | `SubagentThreadReducer`、`SessionControlBannerState` |
| 修改两阶段检查点文件统计与多挂载同名文件区分 | `session/checkpoint_diff_models.dart` | `CheckpointFileChangeItem.displayPath`、`SessionCheckpointsSnapshot` |
| 修改计划步骤识别、上下文窗口构成或原生工具微卡 | `timeline/plan_extractor.dart` · `timeline/context_composition.dart` · `timeline/native_tool_models.dart` | `SessionPlanReducer`、`ContextCompositionSnapshot`、`NativeToolCardModel` |
| 修改跨端审批冲突收敛逻辑 | `approval/approval_models.dart` | `ApprovalCoordinator.applyLocalDecision` / `applyRemoteResolution` / `countPending` |
| 修改 `verdor://` 扫码与深链白名单或凭据提取 | `recovery/magic_link_parser.dart` | `VerdorMagicLinkParser.parse`（2,048B 上限、控制字符拦截、`verdor://hub/pair` 显式拦截） |
| 调整切回前台补流、保活看门狗与重连退避预算 | `recovery/session_recovery.dart` · `recovery/notice_liveness_policy.dart` | `SessionRecoveryCoordinator.plan`、`NoticeLivenessPolicy` |
| 扩展主题配色枚举、已审阅复合键、用量/项目/多机摘要模型 | `workspace/mobile_domain_models.dart` | `ColorPalette`（`qinqi`/`moon`）、`ReviewedFileKey`（FNV-1a）、`DeviceSummaryCacheEntry` |
| 扩展三模态回退、声明式卡片或单栏 Diff 数据模型 | `sdui/sdui_models.dart` · `sdui/plugin_window_models.dart` | `RollbackMode`、`SduiCardModel`、`DiffFileModel`、`SduiViewDocumentModel` |

## 约定

- **零 Flutter 依赖硬红线**：`lib/domain/` 全目录严禁 `import`/`export` 任何 `package:flutter/*`（由 `make check-boundaries` 静态阻断）；仅允许 Dart 标准库与 `lib/core/` 纯 Dart 工具。
- **时间线 `(seq, subOrder)` 稳定序**：`TimelineReducer.merge` 按唯一 `item.id` 幂等去重，再按 `(seq, subOrder)` 升序排列（`UserMessageItem=0 < ProcessTraceGroupItem=1 < AssistantMarkdownItem=2`），同条助手消息拆分出的过程轨与正文共享原 `seq`，严禁伪造 `seq + 1` 挤占后续事件。
- **计划归约 M06 清空语义**：`extractSessionPlanEntries` 倒序扫描 8 类计划工具名（支持 `mcp__` 与 `.` 前缀剥离），最近一次有效计划传入空数组 `[]` 时返回空列表以清空托盘；`ContextWindowSnapshot` 在 `contextWindowTokens <= 0` 时返回 `null` 比例，严禁捏造 `200k` 假分母。
- **审批 `First-Decision-Wins`**：`ApprovalCoordinator` 仅允许从 `pending` 状态跃迁，已本机裁决或已被他端裁决（`resolvedElsewhere`）的条目永不二次覆写。
- **魔术链安全红线**：`VerdorMagicLinkParser` 拒绝超 `2,048` 字节或含 ASCII 控制字符的输入，显式拦截 `verdor://hub/pair` 防止移动端误消耗宿主机一次性绑定码；`DirectConnectMagicLink.toString()` 强制脱敏 `token`。
- **瞬时延迟禁落盘**：`DeviceSummaryCacheEntry.toJson()` 与 `fromJson()` 严禁持久化或恢复瞬时 `latencyMs`，防止跨会话残留过期延迟值。

## 反模式

- 在 `lib/domain/` 引入 `package:flutter/material.dart`、`package:flutter/widgets.dart` 或 `Color` 等 UI 类型，破坏纯 Dart 边界。
- 放行未校验长度与控制字符的 `verdor://` 字符串，或把 `verdor://hub/pair` 当作移动端登录链接处理。
- 用 `seq` 作为唯一去重键合并 `TimelineItem`，导致同 `seq` 的过程轨与正文互相覆盖。
- 将 `ReviewedFileKey` 仅按文件路径索引而忽略 `daemonId` / `workspaceRoot` / `diffContentHash`，导致代码再次修改后仍误显示「已审阅」。

## 调试路径

1. **先跑边界检查**：运行 `make check-boundaries`，确认 `lib/domain/` 零 `package:flutter` 导入。
2. **毫秒级单测回归**：运行 `dart test test/unit/domain/`（`core_domain_test.dart` 与 `redesign_domain_test.dart`）。
3. **定位模型归约异常**：直接构造最小输入调用纯函数（如 `TimelineReducer.merge`、`extractSessionPlanEntries`、`VerdorMagicLinkParser.parse`、`SessionRecoveryCoordinator.plan`）编写纯 Dart 复现用例，无需启动 Widget 渲染树。
