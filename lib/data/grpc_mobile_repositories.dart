/// 基于 `verdor.core.v1` 生成 Stub 的真实 gRPC 仓储层实现。
///
/// 依据 `design/0018`、`design/0043`、`design/0056`、`design/0075`、`design/0076`、
/// `design/0093`、`design/0094`、`spec/0007` 与 `BUG 0195`：
/// - 无论底层是直连 TLS 还是 Hub 零知识 E2EE 隧道，均经由同一条 `ClientChannel`
///   调用标准 gRPC 接口，业务层零协议分叉；
/// - 覆盖节点握手与保活探活、会话快照与 `WatchSession` 增量订阅、服务端一等执行计划、
///   内置原生工具微卡映射、前景异步等待态收束、工作区 Diff/文件/终端与用量统计聚合。
library;

import 'dart:async';
import 'dart:convert';

import 'package:fixnum/fixnum.dart';
import 'package:grpc/grpc.dart' as grpc;
import 'package:grpc/service_api.dart' as grpc_api;
import 'package:verdor_mobile/core/errors/verdor_error.dart';
import 'package:verdor_mobile/core/gen/verdor/core/v1/background.pbgrpc.dart'
    as bgv1;
import 'package:verdor_mobile/core/gen/verdor/core/v1/common.pb.dart'
    as commonpb;
import 'package:verdor_mobile/core/gen/verdor/core/v1/common.pbenum.dart'
    as commonv1;
import 'package:verdor_mobile/core/gen/verdor/core/v1/config.pbgrpc.dart'
    as configv1;
import 'package:verdor_mobile/core/gen/verdor/core/v1/node.pbgrpc.dart'
    as nodev1;
import 'package:verdor_mobile/core/gen/verdor/core/v1/notice.pbgrpc.dart'
    as noticev1;
import 'package:verdor_mobile/core/gen/verdor/core/v1/project.pbgrpc.dart'
    as projv1;
import 'package:verdor_mobile/core/gen/verdor/core/v1/session.pbgrpc.dart'
    as sessionv1;
import 'package:verdor_mobile/core/gen/verdor/core/v1/usage.pbgrpc.dart'
    as usagev1;
import 'package:verdor_mobile/core/gen/verdor/core/v1/workspace.pbgrpc.dart'
    as wsv1;
import 'package:verdor_mobile/data/mobile_repositories.dart';
import 'package:verdor_mobile/data/native_tool_mapper.dart';
import 'package:verdor_mobile/domain/approval/approval_models.dart';
import 'package:verdor_mobile/domain/sdui/sdui_models.dart';
import 'package:verdor_mobile/domain/timeline/plan_extractor.dart';
import 'package:verdor_mobile/domain/timeline/timeline_models.dart';
import 'package:verdor_mobile/domain/workspace/mobile_domain_models.dart';

/// 节点握手、引擎发现、模型预热、配置与已登记仓库仓储。
class GrpcNodeRepository {
  /// 远端 Daemon 声明支持权威执行计划协议的能力标识（`design/0075`）。
  static const String capabilitySessionPlansV1 = kCapabilitySessionPlansV1;

  /// 判断握手返回的能力集 [capabilities] 是否声明支持服务端权威执行计划。
  static bool supportsServerPlans(Iterable<String> capabilities) {
    return capabilities.contains(capabilitySessionPlansV1);
  }

  /// 使用统一 gRPC 通道构造节点仓储。
  GrpcNodeRepository(grpc_api.ClientChannel channel)
    : _node = nodev1.NodeServiceClient(channel),
      _project = projv1.ProjectServiceClient(channel),
      _config = configv1.ConfigServiceClient(channel);

  final nodev1.NodeServiceClient _node;
  final projv1.ProjectServiceClient _project;
  final configv1.ConfigServiceClient _config;

  /// 执行客户端握手，获取 Daemon 标识、版本与能力集。
  ///
  /// 依据 `design/0094`：支持通过可选 [timeout] 注入 `CallOptions(timeout: timeout)`，
  /// 使节点保活软探活与前台恢复探活在超时时真正取消底层 HTTP/2 流。
  Future<nodev1.HandshakeResponse> handshake({
    required String clientId,
    String clientVersion = '0.2.0',
    Duration? timeout,
  }) {
    return _node.handshake(
      nodev1.HandshakeRequest(
        clientKind: 'mobile',
        clientId: clientId,
        clientVersion: clientVersion,
        protocolVersion: 1,
      ),
      options: timeout == null ? null : grpc.CallOptions(timeout: timeout),
    );
  }

  /// 使用一次性配对码（`vpair_*`）或待续期凭据签发持久直连访问令牌（`vdir_*`）。
  Future<nodev1.IssueDirectCredentialResponse> issueDirectCredential({
    required String clientId,
    required String deviceName,
    String renewCredentialId = '',
  }) {
    return _node.issueDirectCredential(
      nodev1.IssueDirectCredentialRequest(
        clientId: clientId,
        deviceName: deviceName,
        clientKind: 'mobile',
        renewCredentialId: renewCredentialId,
      ),
    );
  }

  /// 列举远端电脑上已发现与可用的智能体引擎。
  Future<List<commonpb.HarnessInfo>> listHarnesses() async {
    final resp = await _node.listHarnesses(nodev1.ListHarnessesRequest());
    return resp.harnesses;
  }

  /// 预热指定引擎并返回动态模型、权限模式等 [commonpb.SessionConfigOption]。
  Future<nodev1.WarmupHarnessResponse> warmupHarness({
    required commonv1.HarnessKind kind,
    String providerId = '',
  }) {
    return _node.warmupHarness(
      nodev1.WarmupHarnessRequest(harnessKind: kind, providerId: providerId),
    );
  }

  /// 获取远端电脑当前配置摘要（含模型服务商与默认引擎配置）。
  Future<configv1.GetConfigSummaryResponse> getConfigSummary() {
    return _config.getConfigSummary(configv1.GetConfigSummaryRequest());
  }

  /// 列举远端电脑上已登记的项目列表（兼容既有项目空间接口）。
  Future<List<projv1.ProjectSummary>> listProjects() async {
    final resp = await _project.listProjects(projv1.ListProjectsRequest());
    return resp.projects;
  }

  /// 列举远端电脑项目库中全部已登记本地仓库。
  Future<List<projv1.RegisteredRepo>> listRegisteredRepos() async {
    final resp = await _project.listRegisteredRepos(
      projv1.ListRegisteredReposRequest(),
    );
    return resp.repos;
  }

  /// 按需巡检单个已登记仓库（返回规则文件与项目级技能清单）。
  Future<projv1.InspectRegisteredRepoResponse> inspectRegisteredRepo(
    String repoId,
  ) {
    return _project.inspectRegisteredRepo(
      projv1.InspectRegisteredRepoRequest(repoId: repoId),
    );
  }
}

/// 会话快照水合、创建、增量流监听、元数据操作、计划/上下文提取与三模态回退仓储。
class GrpcSessionRepository {
  /// 使用统一 gRPC 通道构造会话仓储。
  GrpcSessionRepository(grpc_api.ClientChannel channel)
    : _session = sessionv1.SessionServiceClient(channel);

  final sessionv1.SessionServiceClient _session;

  /// 拉取当前设备下全部会话摘要并映射为领域 [SessionSummary]。
  Future<List<SessionSummary>> listSessions({required String deviceId}) async {
    final resp = await _session.listSessions(sessionv1.ListSessionsRequest());
    return resp.sessions
        .map((s) => mapSessionSummary(s, deviceId: deviceId))
        .toList(growable: false);
  }

  /// 在远端电脑新建一条对话并返回映射后的 [SessionSummary]。
  Future<SessionSummary> createSession({
    required String deviceId,
    required String workspaceRoot,
    String title = '',
    String projectId = '',
    commonv1.HarnessKind? harnessKind,
    String modelId = '',
  }) async {
    final req = sessionv1.CreateSessionRequest(
      workspaceRoot: workspaceRoot,
      title: title,
      projectId: projectId,
      modelId: modelId,
    );
    if (harnessKind != null) {
      req.harnessKind = harnessKind;
    }
    final resp = await _session.createSession(req);
    return mapSessionSummary(resp.session, deviceId: deviceId);
  }

  /// 更新会话元数据（支持置顶、重命名及回写 `lastReadSeq` 消除未读新完成书脊）。
  Future<SessionSummary> updateSessionMetadata({
    required String deviceId,
    required String sessionId,
    String? title,
    bool? pinned,
    int? lastReadSeq,
  }) async {
    final req = sessionv1.UpdateSessionMetadataRequest(sessionId: sessionId);
    if (title != null) {
      req.title = title;
    }
    if (pinned != null) {
      req.pinned = pinned;
    }
    if (lastReadSeq != null && lastReadSeq > 0) {
      req.lastReadSeq = Int64(lastReadSeq);
    }
    final resp = await _session.updateSessionMetadata(req);
    return mapSessionSummary(resp.session, deviceId: deviceId);
  }

  /// 归档指定会话。
  Future<void> archiveSession(String sessionId) async {
    await _session.archiveSession(
      sessionv1.ArchiveSessionRequest(sessionId: sessionId),
    );
  }

  /// 查询指定会话的回合文件检查点列表。
  Future<List<sessionv1.TurnCheckpointSummary>> listTurnCheckpoints(
    String sessionId,
  ) async {
    final resp = await _session.listTurnCheckpoints(
      sessionv1.ListTurnCheckpointsRequest(
        sessionId: sessionId,
        includeFileList: true,
      ),
    );
    return resp.checkpoints;
  }

  /// 将 Protobuf [sessionv1.SessionSummary] 映射为移动端领域摘要模型。
  ///
  /// 严格遵守 `spec/0007`：绝不裸露内部 `projectId`（如 `proj_...` / UUID）或虚拟投影目录哈希
  /// （`~/.verdor/daemon/p/<16hex>`），优先从 `mountedRepos` 提取可读仓库名，无挂载时回退为 `自由对话`。
  static SessionSummary mapSessionSummary(
    sessionv1.SessionSummary s, {
    required String deviceId,
    bool hasPendingApproval = false,
  }) {
    final rawRunning = s.turnStatus == commonv1.TurnStatus.TURN_STATUS_RUNNING;
    final isWaitingAsync =
        rawRunning &&
        s.foregroundPhase ==
            commonv1
                .SessionForegroundPhase
                .SESSION_FOREGROUND_PHASE_WAITING_ASYNC;
    final isRunning = rawRunning && !isWaitingAsync;
    final projectName = resolveSessionProjectName(s);
    final root = s.workspaceRoot.isNotEmpty ? s.workspaceRoot : s.effectiveCwd;
    final subtitle = s.modelId.isNotEmpty
        ? s.modelId
        : (_isVirtualProjectionPath(root) || root.isEmpty ? projectName : root);
    final waiting = hasPendingApproval || s.waitingForDecision;
    return SessionSummary(
      sessionId: s.sessionId,
      projectName: projectName,
      branchName: s.worktreeBranch.isNotEmpty ? s.worktreeBranch : 'main',
      deviceId: deviceId,
      workspaceRoot: root,
      title: s.title.isNotEmpty ? s.title : '新对话',
      subtitle: subtitle,
      timeLabel: isRunning
          ? '执行中'
          : (waiting ? '待审批' : _formatUnixMs(s.updatedUnixMs.toInt())),
      isRunning: isRunning,
      isWaitingAsync: isWaitingAsync,
      hasPendingApproval: hasPendingApproval,
      waitingForDecision: s.waitingForDecision,
      pinned: s.pinned,
      latestSeq: s.latestSeq.toInt(),
      lastReadSeq: s.lastReadSeq.toInt(),
      archivedUnixMs: s.archivedUnixMs.toInt(),
      agentKind: mapHarnessKindToAgentKind(s.harnessKind),
      modelId: s.modelId,
    );
  }

  /// 从 [sessionv1.SessionSummary] 中解析面向用户展示的可读项目名（零裸 ID / 投影哈希）。
  static String resolveSessionProjectName(sessionv1.SessionSummary s) {
    final repoNames = <String>[];
    for (final mount in s.mountedRepos) {
      final alias = mount.mountAlias.trim();
      String candidate = '';
      if (alias.isNotEmpty && !_isOpaqueIdentifier(alias)) {
        candidate = alias;
      } else if (mount.originRootPath.trim().isNotEmpty &&
          !_isVirtualProjectionPath(mount.originRootPath)) {
        candidate = _basename(mount.originRootPath);
      } else if (mount.activeTargetPath.trim().isNotEmpty &&
          !_isVirtualProjectionPath(mount.activeTargetPath)) {
        candidate = _basename(mount.activeTargetPath);
      }
      candidate = candidate.trim();
      if (candidate.isNotEmpty &&
          !_isOpaqueIdentifier(candidate) &&
          !repoNames.contains(candidate)) {
        repoNames.add(candidate);
      }
    }
    if (repoNames.length == 1) {
      return repoNames.first;
    }
    if (repoNames.length > 1) {
      return '${repoNames.first} 等 ${repoNames.length} 项';
    }

    final rawRoot = s.workspaceRoot.trim().isNotEmpty
        ? s.workspaceRoot.trim()
        : s.effectiveCwd.trim();
    if (rawRoot.isNotEmpty && !_isVirtualProjectionPath(rawRoot)) {
      final folder = _basename(rawRoot).trim();
      if (folder.isNotEmpty && !_isOpaqueIdentifier(folder)) {
        return folder;
      }
    }
    return '自由对话';
  }

  /// 将 Protobuf 枚举 [commonv1.HarnessKind] 转为官方徽标标识。
  static String mapHarnessKindToAgentKind(commonv1.HarnessKind kind) {
    return switch (kind) {
      commonv1.HarnessKind.HARNESS_KIND_CLAUDE_CODE => 'claude',
      commonv1.HarnessKind.HARNESS_KIND_CODEX => 'codex',
      commonv1.HarnessKind.HARNESS_KIND_PI => 'pi',
      commonv1.HarnessKind.HARNESS_KIND_BAMBOO => 'bamboo',
      _ => 'verdor',
    };
  }

  /// 获取全量会话快照，归并有序时间线、待决审批、权威执行计划与最新上下文窗口指标。
  ///
  /// 依据 `design/0075`：直接映射服务端同事务返回的 `resp.plans` 作为权威快照，
  /// 不再重放 `recentEvents` 中的 `planUpdated` 帧，避免已回退轮次的历史事件倒灌。
  Future<
    ({
      int latestSeq,
      String workspaceRoot,
      List<TimelineItem> timeline,
      List<PendingApproval> approvals,
      List<SessionPlanModel> serverPlans,
      List<PlanToolEvent> planToolEvents,
      List<PlanStepModel> planSteps,
      ContextWindowSnapshot? contextWindow,
      List<commonpb.SessionConfigOption> configOptions,
    })
  >
  getSessionSnapshot({
    required String sessionId,
    String deviceId = '',
    required String deviceName,
    String projectName = '',
  }) async {
    final resp = await _session.getSessionSnapshot(
      sessionv1.GetSessionSnapshotRequest(
        sessionId: sessionId,
        recentMessageLimit: 60,
        recentEventLimit: 120,
      ),
    );
    return hydrateSnapshotResponse(
      resp,
      deviceId: deviceId,
      deviceName: deviceName,
      projectName: projectName,
    );
  }

  /// 将服务端返回的 [sessionv1.GetSessionSnapshotResponse] 纯函数水合为移动端领域快照。
  ///
  /// 依据 `design/0075`、`design/0093` 与 `design/0095`：
  /// - 历史 `StoredMessage` 消费 `toolUse.toolMeta` 与 `toolResult.toolMeta`，按高低信号分流
  ///   生成 [NativeToolCardItem] 或自然中文 [ProcessTraceGroupItem]；
  /// - 对当前活跃轮（`ev.turnId == activeTurnId && subagentId.isEmpty`）的 `recentEvents`
  ///   水合 `toolCallStarted` / `toolCallCompleted` / `nativeToolUpdated` 帧，确保断线重连后
  ///   活跃轮原生微卡与 `WAITING_HUMAN` 状态不丢失，同时隔离外部子代理与已结算旧轮；
  /// - 计划状态仍以同事务 `resp.plans` 为权威真源，跳过窗口内历史 `planUpdated` 帧防倒灌；
  /// - 上下文窗口水位优先采用权威 `resp.latestContextWindow`（兼容休眠、回退超窗口与
  ///   `ESTIMATED_ONLY` 新会话），旧版 Daemon 未下发时平滑回退扫描 `recentEvents`。
  static ({
    int latestSeq,
    String workspaceRoot,
    List<TimelineItem> timeline,
    List<PendingApproval> approvals,
    List<SessionPlanModel> serverPlans,
    List<PlanToolEvent> planToolEvents,
    List<PlanStepModel> planSteps,
    ContextWindowSnapshot? contextWindow,
    List<commonpb.SessionConfigOption> configOptions,
  })
  hydrateSnapshotResponse(
    sessionv1.GetSessionSnapshotResponse resp, {
    String deviceId = '',
    required String deviceName,
    String projectName = '',
  }) {
    final items = <TimelineItem>[];
    final planToolEvents = <PlanToolEvent>[];

    for (final msg in resp.messages) {
      final seq = msg.seq.toInt();
      final textBuf = StringBuffer();
      final traceSteps = <String>[];
      final nativeCards = <NativeToolCardItem>[];

      void appendNativeOrTrace(
        NativeToolCardModel? card,
        String legacyDescription,
      ) {
        if (card == null) {
          traceSteps.add(legacyDescription);
          return;
        }
        final cardId = NativeToolCardItem.resolveItemId(card);
        final alreadyPromoted =
            nativeCards.any((c) => c.id == cardId) ||
            items.any((it) => it is NativeToolCardItem && it.id == cardId);
        if (NativeToolMapper.shouldPromoteToNativeCard(card) ||
            alreadyPromoted) {
          nativeCards.add(
            NativeToolCardItem.withId(seq: seq, id: cardId, card: card),
          );
          return;
        }
        final stepDesc = NativeToolMapper.formatLowSignalTraceStep(card);
        if (!traceSteps.contains(stepDesc)) {
          traceSteps.add(stepDesc);
        }
      }

      for (final block in msg.blocks) {
        switch (block.whichBlock()) {
          case sessionv1.ContentBlock_Block.text:
            textBuf.write(block.text.text);
          case sessionv1.ContentBlock_Block.toolUse:
            final tu = block.toolUse;
            planToolEvents.add(
              PlanToolEvent(toolName: tu.toolName, inputJson: tu.inputJson),
            );
            final mappedCard = tu.hasToolMeta()
                ? NativeToolMapper.fromProto(
                    tu.toolMeta,
                    toolCallId: tu.toolCallId,
                    fallbackPhase: NativeToolPhase.running,
                  )
                : null;
            appendNativeOrTrace(mappedCard, '调用 ${tu.toolName}');
          case sessionv1.ContentBlock_Block.toolResult:
            final tr = block.toolResult;
            planToolEvents.add(
              PlanToolEvent(toolName: tr.toolName, output: tr.output),
            );
            final mappedCard = tr.hasToolMeta()
                ? NativeToolMapper.fromProto(
                    tr.toolMeta,
                    toolCallId: tr.toolCallId,
                    fallbackPhase: tr.isError
                        ? NativeToolPhase.failed
                        : NativeToolPhase.succeeded,
                  )
                : null;
            appendNativeOrTrace(mappedCard, '返回 ${tr.toolName}');
          case sessionv1.ContentBlock_Block.thinking:
          case sessionv1.ContentBlock_Block.attachment:
          case sessionv1.ContentBlock_Block.notSet:
            break;
        }
      }
      switch (msg.role) {
        case sessionv1.MessageRole.MESSAGE_ROLE_USER:
          items.add(
            UserMessageItem(
              seq: seq,
              id: msg.messageId,
              text: textBuf.toString(),
              turnId: msg.turnId,
              timestampLabel: _formatTimeHm(msg.createdUnixMs.toInt()),
            ),
          );
        case sessionv1.MessageRole.MESSAGE_ROLE_ASSISTANT:
          items.addAll(nativeCards);
          if (traceSteps.isNotEmpty) {
            items.add(
              ProcessTraceGroupItem(
                seq: seq,
                id: '${msg.messageId}-trace',
                summary: '过程步骤 · ${traceSteps.length} 项',
                steps: traceSteps,
              ),
            );
          }
          if (textBuf.isNotEmpty) {
            items.add(
              AssistantMarkdownItem(
                seq: seq,
                id: msg.messageId,
                markdown: textBuf.toString(),
              ),
            );
          }
        case sessionv1.MessageRole.MESSAGE_ROLE_TOOL:
          items.addAll(nativeCards);
          if (traceSteps.isNotEmpty) {
            items.add(
              ProcessTraceGroupItem(
                seq: seq,
                id: '${msg.messageId}-trace',
                summary: '过程步骤 · ${traceSteps.length} 项',
                steps: traceSteps,
              ),
            );
          }
        case sessionv1.MessageRole.MESSAGE_ROLE_SYSTEM:
        case sessionv1.MessageRole.MESSAGE_ROLE_UNSPECIFIED:
          break;
      }
    }

    var timeline = TimelineReducer.merge(const <TimelineItem>[], items);
    final activeTurnId = resp.session.activeTurnId.trim();

    ContextWindowSnapshot? contextWindow = resp.hasLatestContextWindow()
        ? mapContextWindow(resp.latestContextWindow)
        : null;
    final hasAuthoritativeContextWindow = contextWindow != null;
    var configOptions = const <commonpb.SessionConfigOption>[];
    for (final ev in resp.recentEvents) {
      final isActiveTurn =
          activeTurnId.isNotEmpty && ev.turnId.trim() == activeTurnId;
      final evSeq = ev.seq.toInt();
      switch (ev.whichEvent()) {
        case sessionv1.SessionServerFrame_Event.toolCallStarted:
          final tc = ev.toolCallStarted;
          if (tc.subagentId.trim().isNotEmpty) {
            break;
          }
          planToolEvents.add(
            PlanToolEvent(toolName: tc.toolName, inputJson: tc.inputJson),
          );
          if (!isActiveTurn) {
            break;
          }
          final groupId = 'trace-$activeTurnId';
          final card = tc.hasToolMeta()
              ? NativeToolMapper.fromProto(
                  tc.toolMeta,
                  toolCallId: tc.toolCallId,
                  fallbackPhase: NativeToolPhase.running,
                )
              : null;
          timeline = card != null
              ? NativeToolMapper.applyNativeToolToTimeline(
                  timeline,
                  seq: evSeq,
                  traceGroupId: groupId,
                  card: card,
                )
              : TimelineReducer.upsertProcessStep(
                  timeline,
                  seq: evSeq,
                  groupId: groupId,
                  stepDescription: '执行 ${tc.toolName}',
                );
        case sessionv1.SessionServerFrame_Event.toolCallCompleted:
          final tc = ev.toolCallCompleted;
          if (tc.subagentId.trim().isNotEmpty) {
            break;
          }
          planToolEvents.add(
            PlanToolEvent(toolName: tc.toolName, output: tc.output),
          );
          if (!isActiveTurn) {
            break;
          }
          final groupId = 'trace-$activeTurnId';
          final card = tc.hasToolMeta()
              ? NativeToolMapper.fromProto(
                  tc.toolMeta,
                  toolCallId: tc.toolCallId,
                  fallbackPhase: tc.isError
                      ? NativeToolPhase.failed
                      : NativeToolPhase.succeeded,
                )
              : null;
          timeline = card != null
              ? NativeToolMapper.applyNativeToolToTimeline(
                  timeline,
                  seq: evSeq,
                  traceGroupId: groupId,
                  card: card,
                )
              : TimelineReducer.upsertProcessStep(
                  timeline,
                  seq: evSeq,
                  groupId: groupId,
                  stepDescription: '${tc.isError ? '失败' : '完成'} ${tc.toolName}',
                );
        case sessionv1.SessionServerFrame_Event.nativeToolUpdated:
          final nt = ev.nativeToolUpdated;
          if (!isActiveTurn ||
              nt.subagentId.trim().isNotEmpty ||
              !nt.hasToolMeta()) {
            break;
          }
          final card = NativeToolMapper.fromProto(
            nt.toolMeta,
            toolCallId: nt.toolCallId,
            executionId: nt.nativeExecutionId,
            fallbackPhase: NativeToolPhase.running,
          );
          if (card != null) {
            timeline = NativeToolMapper.applyNativeToolToTimeline(
              timeline,
              seq: evSeq,
              traceGroupId: 'trace-$activeTurnId',
              card: card,
            );
          }
        case sessionv1.SessionServerFrame_Event.usageUpdated:
          if (!hasAuthoritativeContextWindow &&
              ev.usageUpdated.hasContextWindow()) {
            contextWindow = mapContextWindow(ev.usageUpdated.contextWindow);
          }
        case sessionv1.SessionServerFrame_Event.turnSettled:
          if (!hasAuthoritativeContextWindow &&
              ev.turnSettled.hasContextWindow()) {
            contextWindow = mapContextWindow(ev.turnSettled.contextWindow);
          }
        case sessionv1.SessionServerFrame_Event.configOptionsUpdated:
          configOptions = ev.configOptionsUpdated.configOptions;
        case sessionv1.SessionServerFrame_Event.planUpdated:
          // 依据 `design/0075`：resp.plans 已在同一只读事务内反映权威状态，跳过窗口内历史计划帧防倒灌。
          break;
        default:
          break;
      }
    }

    final resolvedProjectName = projectName.isNotEmpty
        ? projectName
        : resolveSessionProjectName(resp.session);

    final approvals = resp.pendingApprovals
        .map(
          (a) => mapPendingApproval(
            a,
            daemonId: deviceId,
            deviceName: deviceName,
            projectName: resolvedProjectName,
          ),
        )
        .toList(growable: false);
    final serverPlans = mapSessionPlans(resp.plans);
    final primaryServerPlan = SessionPlanReducer.selectPrimaryChecklist(
      serverPlans,
    );
    final resolvedPlanSteps = serverPlans.isNotEmpty
        ? (primaryServerPlan?.entries ?? const <PlanStepModel>[])
        : extractSessionPlanEntries(planToolEvents);

    return (
      latestSeq: resp.latestSeq.toInt(),
      workspaceRoot: resp.session.workspaceRoot.isNotEmpty
          ? resp.session.workspaceRoot
          : resp.session.effectiveCwd,
      timeline: timeline,
      approvals: approvals,
      serverPlans: serverPlans,
      planToolEvents: List<PlanToolEvent>.unmodifiable(planToolEvents),
      planSteps: resolvedPlanSteps,
      contextWindow: contextWindow,
      configOptions: configOptions,
    );
  }

  /// 将 Protobuf [sessionv1.PlanEntryStatus] 映射为领域五态枚举 [PlanStepStatus]。
  static PlanStepStatus mapPlanEntryStatus(sessionv1.PlanEntryStatus status) {
    return switch (status) {
      sessionv1.PlanEntryStatus.PLAN_ENTRY_STATUS_IN_PROGRESS =>
        PlanStepStatus.inProgress,
      sessionv1.PlanEntryStatus.PLAN_ENTRY_STATUS_COMPLETED =>
        PlanStepStatus.completed,
      sessionv1.PlanEntryStatus.PLAN_ENTRY_STATUS_SKIPPED =>
        PlanStepStatus.skipped,
      sessionv1.PlanEntryStatus.PLAN_ENTRY_STATUS_FAILED =>
        PlanStepStatus.failed,
      sessionv1.PlanEntryStatus.PLAN_ENTRY_STATUS_PENDING ||
      sessionv1.PlanEntryStatus.PLAN_ENTRY_STATUS_UNSPECIFIED =>
        PlanStepStatus.pending,
      _ => PlanStepStatus.pending,
    };
  }

  /// 将 Protobuf [sessionv1.SessionPlanEntry] 映射为领域步骤模型 [PlanStepModel]。
  static PlanStepModel mapSessionPlanEntry(sessionv1.SessionPlanEntry entry) {
    final content = entry.content.trim();
    final description = entry.description.trim();
    return PlanStepModel(
      id: entry.id.trim(),
      title: content.isNotEmpty ? content : description,
      status: mapPlanEntryStatus(entry.status),
      activeLabel: entry.activeLabel.trim(),
      description: description,
      priority: entry.priority.trim(),
      blockedBy: List<String>.unmodifiable(
        entry.blockedBy.map((id) => id.trim()).where((id) => id.isNotEmpty),
      ),
      owner: entry.owner.trim(),
    );
  }

  /// 将 Protobuf [sessionv1.SessionPlanSnapshot] 映射为权威执行计划模型 [SessionPlanModel]。
  static SessionPlanModel mapSessionPlanSnapshot(
    sessionv1.SessionPlanSnapshot snap,
  ) {
    final normalizedPlanId = snap.planId.trim();
    final entries = snap.entries
        .map(mapSessionPlanEntry)
        .where((entry) => entry.title.isNotEmpty)
        .toList(growable: false);
    return SessionPlanModel(
      planId: normalizedPlanId.isEmpty ? 'default' : normalizedPlanId,
      subagentId: snap.subagentId.trim(),
      isChecklist: snap.kind == sessionv1.PlanKind.PLAN_KIND_CHECKLIST,
      title: snap.title.trim(),
      explanation: snap.explanation.trim(),
      entries: List<PlanStepModel>.unmodifiable(entries),
      revision: snap.revision.toInt(),
      updatedUnixMs: snap.updatedUnixMs.toInt(),
    );
  }

  /// 将 Protobuf 权威计划快照列表批量映射并归一化为只读领域列表。
  static List<SessionPlanModel> mapSessionPlans(
    Iterable<sessionv1.SessionPlanSnapshot> snapshots,
  ) {
    return SessionPlanReducer.normalizeSnapshots(
      snapshots.map(mapSessionPlanSnapshot),
    );
  }

  /// 将 Protobuf [sessionv1.ContextWindowMetrics] 映射为移动端上下文窗口快照。
  ///
  /// 依据 `design/0095`：携带 `composition` 时同步映射六大分类构成与二级明细，
  /// 连接旧版 Daemon 未携带该字段时保持 `composition = null` 以平滑回退。
  static ContextWindowSnapshot mapContextWindow(
    sessionv1.ContextWindowMetrics m,
  ) {
    return ContextWindowSnapshot(
      usedTokens: _nonNegativeInt(m.usedTokens.toInt()),
      contextWindowTokens: _nonNegativeInt(m.maxTokens.toInt()),
      inputTokens: _nonNegativeInt(m.inputTokens.toInt()),
      outputTokens: _nonNegativeInt(m.outputTokens.toInt()),
      thoughtTokens: _nonNegativeInt(m.thoughtTokens.toInt()),
      cacheReadTokens: _nonNegativeInt(m.cacheReadTokens.toInt()),
      cacheWriteTokens: _nonNegativeInt(m.cacheWriteTokens.toInt()),
      compacted: m.compacted,
      composition: m.hasComposition()
          ? mapContextComposition(m.composition)
          : null,
    );
  }

  /// 将 Protobuf [sessionv1.ContextCompositionBreakdown] 映射为纯 Dart 构成快照。
  static ContextCompositionSnapshot mapContextComposition(
    sessionv1.ContextCompositionBreakdown b,
  ) {
    return ContextCompositionSnapshot(
      mode: mapContextBreakdownMode(b.mode),
      anchoredTotalTokens: _nonNegativeInt(b.anchoredTotalTokens.toInt()),
      rawEstimatedTokens: _nonNegativeInt(b.rawEstimatedTokens.toInt()),
      categories: List<ContextCategoryBreakdown>.unmodifiable(
        b.categories.map(mapContextCategoryBreakdown),
      ),
    );
  }

  /// 将 Protobuf [sessionv1.ContextCategoryBreakdown] 映射为纯 Dart 一级分类明细。
  static ContextCategoryBreakdown mapContextCategoryBreakdown(
    sessionv1.ContextCategoryBreakdown c,
  ) {
    return ContextCategoryBreakdown(
      category: mapContextCategory(c.category),
      tokens: _nonNegativeInt(c.tokens.toInt()),
      estimated: c.estimated,
      toolLoadMode: mapToolSchemaLoadMode(c.toolLoadMode),
      itemCount: _nonNegativeInt(c.itemCount),
      activeCount: _nonNegativeInt(c.activeCount),
      subItems: List<ContextBreakdownSubItem>.unmodifiable(
        c.subItems.map(mapContextBreakdownSubItem),
      ),
    );
  }

  /// 将 Protobuf [sessionv1.ContextBreakdownSubItem] 映射为纯 Dart 二级明细条目。
  static ContextBreakdownSubItem mapContextBreakdownSubItem(
    sessionv1.ContextBreakdownSubItem s,
  ) {
    return ContextBreakdownSubItem(
      key: s.key.trim(),
      label: s.label.trim(),
      kind: s.kind.trim(),
      tokens: _nonNegativeInt(s.tokens.toInt()),
      itemCount: _nonNegativeInt(s.itemCount),
      activeCount: _nonNegativeInt(s.activeCount),
    );
  }

  /// 将 Protobuf [sessionv1.ContextCategory] 映射为纯 Dart 六大分类枚举。
  static ContextCategory mapContextCategory(
    sessionv1.ContextCategory category,
  ) {
    return switch (category) {
      sessionv1.ContextCategory.CONTEXT_CATEGORY_SYSTEM_INSTRUCTIONS =>
        ContextCategory.systemInstructions,
      sessionv1.ContextCategory.CONTEXT_CATEGORY_SKILLS =>
        ContextCategory.skills,
      sessionv1.ContextCategory.CONTEXT_CATEGORY_TOOLS_AND_MCP =>
        ContextCategory.toolsAndMcp,
      sessionv1.ContextCategory.CONTEXT_CATEGORY_CONVERSATION =>
        ContextCategory.conversation,
      sessionv1.ContextCategory.CONTEXT_CATEGORY_TOOL_ACTIVITY =>
        ContextCategory.toolActivity,
      sessionv1.ContextCategory.CONTEXT_CATEGORY_HOST_AND_OTHER =>
        ContextCategory.hostAndOther,
      sessionv1.ContextCategory.CONTEXT_CATEGORY_UNSPECIFIED ||
      _ => ContextCategory.unspecified,
    };
  }

  /// 将 Protobuf [sessionv1.ContextBreakdownMode] 映射为纯 Dart 校准模式枚举。
  static ContextBreakdownMode mapContextBreakdownMode(
    sessionv1.ContextBreakdownMode mode,
  ) {
    return switch (mode) {
      sessionv1.ContextBreakdownMode.CONTEXT_BREAKDOWN_MODE_HYBRID_ANCHORED =>
        ContextBreakdownMode.hybridAnchored,
      sessionv1
          .ContextBreakdownMode
          .CONTEXT_BREAKDOWN_MODE_TRANSPARENT_CALIBRATED =>
        ContextBreakdownMode.transparentCalibrated,
      sessionv1.ContextBreakdownMode.CONTEXT_BREAKDOWN_MODE_ESTIMATED_ONLY =>
        ContextBreakdownMode.estimatedOnly,
      sessionv1.ContextBreakdownMode.CONTEXT_BREAKDOWN_MODE_SCALED_TO_TOTAL =>
        ContextBreakdownMode.scaledToTotal,
      sessionv1.ContextBreakdownMode.CONTEXT_BREAKDOWN_MODE_UNSPECIFIED ||
      _ => ContextBreakdownMode.unspecified,
    };
  }

  /// 将 Protobuf [sessionv1.ToolSchemaLoadMode] 映射为纯 Dart 工具加载模式枚举。
  static ToolSchemaLoadMode mapToolSchemaLoadMode(
    sessionv1.ToolSchemaLoadMode mode,
  ) {
    return switch (mode) {
      sessionv1.ToolSchemaLoadMode.TOOL_SCHEMA_LOAD_MODE_EAGER =>
        ToolSchemaLoadMode.eager,
      sessionv1.ToolSchemaLoadMode.TOOL_SCHEMA_LOAD_MODE_LAZY =>
        ToolSchemaLoadMode.lazy,
      sessionv1.ToolSchemaLoadMode.TOOL_SCHEMA_LOAD_MODE_UNSPECIFIED ||
      _ => ToolSchemaLoadMode.unspecified,
    };
  }

  static int _nonNegativeInt(int value) => value < 0 ? 0 : value;

  /// 将 Protobuf [sessionv1.PendingApproval] 映射为移动端审批领域模型。
  ///
  /// 依据 `design/0093`：当携带 `toolMeta` 时，优先依据 `nativeDomain` / `nativeAction`
  /// 判定高危生物识别确认（`COMPUTER`、`WORKSPACE_MOUNT`、`AUTOMATION` 与
  /// `SESSION_META(request_archive)` 强制高危并禁止「始终允许」），并生成自然中文摘要；
  /// 对旧版无 `toolMeta` 审批或引擎内建工具平滑回退至工具名启发式判定。
  static PendingApproval mapPendingApproval(
    sessionv1.PendingApproval a, {
    String daemonId = '',
    required String deviceName,
    required String projectName,
  }) {
    if (a.hasToolMeta()) {
      final meta = a.toolMeta;
      final mappedCard = NativeToolMapper.fromProto(
        meta,
        toolCallId: a.toolCallId,
        fallbackPhase: NativeToolPhase.waitingApproval,
      );
      if (mappedCard != null) {
        final strictHighRisk = NativeToolMapper.isStrictHighRiskApprovalMeta(
          meta,
        );
        final requiresBio =
            strictHighRisk || NativeToolMapper.requiresBiometricForMeta(meta);
        final copy = NativeToolMapper.formatApprovalCopy(a, meta: meta);
        return PendingApproval(
          approvalId: a.approvalId,
          sessionId: a.sessionId,
          daemonId: daemonId,
          deviceName: deviceName,
          projectName: projectName.isNotEmpty ? projectName : '当前项目',
          title: copy.title,
          commandPreview: copy.preview,
          requiresBiometric: requiresBio,
          disallowAllowAlways: strictHighRisk,
          nativeDomain: mappedCard.domain,
        );
      }
    }

    final lowerTool = a.toolName.toLowerCase();
    final isHighRisk =
        lowerTool.contains('bash') ||
        lowerTool.contains('shell') ||
        lowerTool.contains('exec') ||
        lowerTool.contains('terminal') ||
        lowerTool.contains('write') ||
        lowerTool.contains('delete') ||
        lowerTool.contains('push');
    return PendingApproval(
      approvalId: a.approvalId,
      sessionId: a.sessionId,
      daemonId: daemonId,
      deviceName: deviceName,
      projectName: projectName.isNotEmpty ? projectName : '当前项目',
      title: a.reason.isNotEmpty ? a.reason : '确认执行 ${a.toolName}',
      commandPreview: a.inputJson.isNotEmpty ? a.inputJson : a.toolName,
      requiresBiometric: isHighRisk,
    );
  }

  /// 按 [afterSeq] 订阅服务端增量事件流；若收到 `StreamGapEvent` 则抛出 [VerdorErrorKind.streamGap]。
  Stream<sessionv1.SessionServerFrame> watchSession({
    required String sessionId,
    required int afterSeq,
  }) {
    return _session
        .watchSession(
          sessionv1.WatchSessionRequest(
            sessionId: sessionId,
            afterSeq: Int64(afterSeq),
          ),
        )
        .map((frame) {
          if (frame.whichEvent() ==
              sessionv1.SessionServerFrame_Event.streamGap) {
            throw VerdorError(
              kind: VerdorErrorKind.streamGap,
              userMessage: '离线期间产生较多新记录，正在为您同步完整对话状态。',
              detail: frame.streamGap.reason,
            );
          }
          return frame;
        });
  }

  /// 发送用户消息指令（优先走统一 `DeliverTurn(AUTO)` 以在 `WAITING_ASYNC` 下支持无损热交接与原生 Steer，
  /// 连接旧版 Daemon 返回 `UNIMPLEMENTED` 时自动透明回退至 `SubmitTurn`，Q-11）。
  Future<sessionv1.SendSessionCommandResponse> submitPrompt({
    required String sessionId,
    required String clientCmdId,
    required String prompt,
  }) async {
    final content = sessionv1.SubmitTurnCommand(prompt: prompt);
    try {
      return await _session.sendSessionCommand(
        sessionv1.SendSessionCommandRequest(
          sessionId: sessionId,
          clientCmdId: clientCmdId,
          deliverTurn: sessionv1.DeliverTurnCommand(
            content: content,
            intent: sessionv1.DeliveryIntent.DELIVERY_INTENT_AUTO,
          ),
        ),
      );
    } on grpc.GrpcError catch (err) {
      if (err.code != grpc.StatusCode.unimplemented) {
        rethrow;
      }
      return _session.sendSessionCommand(
        sessionv1.SendSessionCommandRequest(
          sessionId: sessionId,
          clientCmdId: clientCmdId,
          submitTurn: content,
        ),
      );
    }
  }

  /// 中断当前运行中的对话回合。
  Future<sessionv1.SendSessionCommandResponse> interruptTurn({
    required String sessionId,
    required String clientCmdId,
  }) {
    return _session.sendSessionCommand(
      sessionv1.SendSessionCommandRequest(
        sessionId: sessionId,
        clientCmdId: clientCmdId,
        interrupt: sessionv1.InterruptCommand(),
      ),
    );
  }

  /// 切换当前引擎会话配置项（如模型或权限模式）。
  Future<sessionv1.SendSessionCommandResponse> setConfigOption({
    required String sessionId,
    required String clientCmdId,
    required String optionId,
    required String value,
  }) {
    return _session.sendSessionCommand(
      sessionv1.SendSessionCommandRequest(
        sessionId: sessionId,
        clientCmdId: clientCmdId,
        setConfigOption: sessionv1.SetSessionConfigOptionCommand(
          optionId: optionId,
          value: value,
        ),
      ),
    );
  }

  /// 发送权限审批裁决（支持一次允许 / 始终允许 / 拒绝）。
  Future<sessionv1.SendSessionCommandResponse> resolveApproval({
    required String sessionId,
    required String clientCmdId,
    required String approvalId,
    required bool allow,
    bool allowAlways = false,
  }) {
    final decision = !allow
        ? commonv1.ApprovalDecisionKind.APPROVAL_DECISION_KIND_DENY
        : (allowAlways
              ? commonv1
                    .ApprovalDecisionKind
                    .APPROVAL_DECISION_KIND_ALLOW_ALWAYS
              : commonv1.ApprovalDecisionKind.APPROVAL_DECISION_KIND_ALLOW);
    return _session.sendSessionCommand(
      sessionv1.SendSessionCommandRequest(
        sessionId: sessionId,
        clientCmdId: clientCmdId,
        resolveApproval: sessionv1.ResolveApprovalCommand(
          approvalId: approvalId,
          decision: decision,
        ),
      ),
    );
  }

  /// 执行三模态对话/工作区回退（对齐 `design/0043`）。
  Future<sessionv1.RollbackSessionResponse> rollback({
    required String sessionId,
    required RollbackMode mode,
    int steps = 1,
  }) {
    final protoMode = switch (mode) {
      RollbackMode.chatAndFiles =>
        sessionv1.RollbackMode.ROLLBACK_MODE_CONVERSATION_AND_FILES,
      RollbackMode.chatOnly =>
        sessionv1.RollbackMode.ROLLBACK_MODE_CONVERSATION_ONLY,
      RollbackMode.filesOnly => sessionv1.RollbackMode.ROLLBACK_MODE_FILES_ONLY,
    };
    return _session.rollbackSession(
      sessionv1.RollbackSessionRequest(
        sessionId: sessionId,
        steps: steps,
        mode: protoMode,
      ),
    );
  }

  // ==============================
  // 私有路径识别、标题过滤与时间格式化辅助
  // ==============================

  static String _basename(String path) {
    final normalized = path
        .replaceAll(r'\', '/')
        .replaceAll(RegExp(r'/+$'), '');
    if (normalized.isEmpty) {
      return '';
    }
    final idx = normalized.lastIndexOf('/');
    return idx >= 0 ? normalized.substring(idx + 1) : normalized;
  }

  static final RegExp _virtualProjectionRegex = RegExp(
    r'(^|/)\.verdor(/|$)|(^|/)daemon/p/[0-9a-fA-F]{8,64}(/|$)|(^|/)p/[0-9a-fA-F]{12,64}(/|$)',
  );

  static final RegExp _opaqueIdRegex = RegExp(
    r'^(proj|sess|repo|ws|mnt|turn)_[a-zA-Z0-9_-]{4,}$'
    r'|^[0-9a-fA-F]{8}-[0-9a-fA-F]{4}-[0-9a-fA-F]{4}-[0-9a-fA-F]{4}-[0-9a-fA-F]{12}$'
    r'|^[0-9a-fA-F]{12,64}$',
  );

  static bool _isVirtualProjectionPath(String rawPath) {
    final normalized = rawPath.trim().replaceAll(r'\', '/');
    if (normalized.isEmpty) {
      return false;
    }
    return _virtualProjectionRegex.hasMatch(normalized);
  }

  static bool _isOpaqueIdentifier(String raw) {
    final trimmed = raw.trim();
    if (trimmed.isEmpty) {
      return false;
    }
    return _opaqueIdRegex.hasMatch(trimmed);
  }

  static String _formatUnixMs(int unixMs) {
    if (unixMs <= 0) {
      return '最近';
    }
    final diff = DateTime.now().millisecondsSinceEpoch - unixMs;
    if (diff < 60 * 1000) {
      return '刚刚';
    }
    if (diff < 60 * 60 * 1000) {
      return '${diff ~/ (60 * 1000)} 分钟前';
    }
    if (diff < 24 * 60 * 60 * 1000) {
      return '${diff ~/ (60 * 60 * 1000)} 小时前';
    }
    return '${diff ~/ (24 * 60 * 60 * 1000)} 天前';
  }

  static String _formatTimeHm(int unixMs) {
    if (unixMs <= 0) {
      return '';
    }
    final dt = DateTime.fromMillisecondsSinceEpoch(unixMs);
    final hh = dt.hour.toString().padLeft(2, '0');
    final mm = dt.minute.toString().padLeft(2, '0');
    return '$hh:$mm';
  }
}

/// 全局轻通知流仓储（用于跨会话待审批提醒与他端已裁决撤卡同步）。
class GrpcNoticeRepository {
  /// 使用统一 gRPC 通道构造通知仓储。
  GrpcNoticeRepository(grpc_api.ClientChannel channel)
    : _notice = noticev1.NoticeServiceClient(channel);

  final noticev1.NoticeServiceClient _notice;

  /// 订阅全局通知流。
  Stream<noticev1.NoticeFrame> watchNotices({int afterNoticeId = 0}) {
    return _notice.watchNotices(
      noticev1.WatchNoticesRequest(afterNoticeId: Int64(afterNoticeId)),
    );
  }
}

/// 已登录智能体订阅配额与近 7 日消耗总览仓储（对齐 `design/0056`）。
class GrpcUsageRepository {
  /// 使用统一 gRPC 通道构造用量仓储。
  GrpcUsageRepository(grpc_api.ClientChannel channel)
    : _usage = usagev1.UsageServiceClient(channel);

  final usagev1.UsageServiceClient _usage;

  /// 拉取最近 7 日订阅配额与本地消耗总览；旧版 Daemon 缺 `UsageService` 时温和降级。
  Future<UsageOverviewModel> getUsageOverview() async {
    try {
      final resp = await _usage.getUsageOverview(
        usagev1.GetUsageOverviewRequest(
          range: usagev1.UsageTimeRange.USAGE_TIME_RANGE_7D,
          tzOffsetMinutes: DateTime.now().timeZoneOffset.inMinutes,
          includeUnsignedProviders: false,
        ),
      );
      return mapOverviewResponse(resp);
    } on grpc.GrpcError catch (e) {
      if (e.code == grpc.StatusCode.unimplemented) {
        return const UsageOverviewModel(unsupportedByDaemon: true);
      }
      return UsageOverviewModel(
        errorMessage: '读取配额用量失败：${e.message ?? '请稍后重试'}',
      );
    } catch (e) {
      return UsageOverviewModel(errorMessage: '读取配额用量失败：$e');
    }
  }

  /// 主动触发一次带防抖冷却的配额刷新。
  Future<void> refreshQuota({String providerId = ''}) async {
    try {
      await _usage.refreshProviderQuota(
        usagev1.RefreshProviderQuotaRequest(providerId: providerId),
      );
    } on grpc.GrpcError catch (e) {
      if (e.code == grpc.StatusCode.unimplemented) {
        return;
      }
      rethrow;
    }
  }

  /// 将服务端用量响应映射为领域模型（防御非有限浮点数、补齐缓存 Token 并按本地今日匹配 `dayKey`）。
  static UsageOverviewModel mapOverviewResponse(
    usagev1.GetUsageOverviewResponse resp, {
    DateTime? now,
  }) {
    final providers = resp.providers
        .map((p) {
          final primaryWin = p.windows.isEmpty
              ? null
              : p.windows.firstWhere(
                  (w) => w.isPrimary,
                  orElse: () => p.windows.first,
                );
          final remaining =
              (primaryWin == null || !primaryWin.usedPercent.isFinite)
              ? -1
              : (100.0 - primaryWin.usedPercent).clamp(0.0, 100.0).round();
          final resetSummary = primaryWin == null
              ? (p.statusMessage.isNotEmpty ? p.statusMessage : '按本地记录统计')
              : _formatResetTime(primaryWin.resetsAtUnixMs.toInt());
          final subtitle = p.planLabel.isNotEmpty
              ? '${p.planLabel} · 本周 ${p.rangeTurnCount} 轮对话'
              : (p.statusMessage.isNotEmpty
                    ? p.statusMessage
                    : '本周 ${p.rangeTurnCount} 轮对话');

          return ProviderQuotaModel(
            providerId: p.providerId,
            displayName: p.displayName.isNotEmpty
                ? p.displayName
                : p.providerId,
            agentKind: GrpcSessionRepository.mapHarnessKindToAgentKind(
              p.harnessKind,
            ),
            remainingPercent: remaining,
            resetSummary: resetSummary,
            subtitle: subtitle,
            windows: p.windows
                .map(
                  (w) => UsageQuotaWindowModel(
                    label: w.label.isNotEmpty ? w.label : w.windowId,
                    remainingPercent: w.usedPercent.isFinite
                        ? (100.0 - w.usedPercent).clamp(0.0, 100.0).round()
                        : 0,
                    resetLabel: _formatResetTime(w.resetsAtUnixMs.toInt()),
                  ),
                )
                .toList(growable: false),
          );
        })
        .toList(growable: false);

    final localNow = (now ?? DateTime.now()).toLocal();
    final todayKey =
        '${localNow.year.toString().padLeft(4, '0')}-'
        '${localNow.month.toString().padLeft(2, '0')}-'
        '${localNow.day.toString().padLeft(2, '0')}';

    final buckets = resp.dailyBuckets;
    var maxTokens = 1;
    for (final b in buckets) {
      final sum = _totalBucketTokens(b);
      if (sum > maxTokens) {
        maxTokens = sum;
      }
    }
    final dailyTrend = <DailyUsagePoint>[];
    for (var i = 0; i < buckets.length; i++) {
      final b = buckets[i];
      final tokens = _totalBucketTokens(b);
      final trimmedKey = b.dayKey.trim();
      final label = trimmedKey == todayKey
          ? '今日'
          : (trimmedKey.length >= 5
                ? trimmedKey.substring(trimmedKey.length - 5)
                : trimmedKey);
      dailyTrend.add(
        DailyUsagePoint(
          dayLabel: label,
          sessionsCount: b.turnCount,
          totalTokens: tokens,
          heightRatio: (tokens / maxTokens).clamp(0.12, 1.0),
        ),
      );
    }

    return UsageOverviewModel(providers: providers, dailyTrend: dailyTrend);
  }

  // ==============================
  // 私有桶汇总与重置时间格式化辅助
  // ==============================

  static int _totalBucketTokens(usagev1.UsageDailyBucket b) {
    if (!b.hasTotal()) {
      return 0;
    }
    final sum =
        b.total.inputTokens.toInt() +
        b.total.outputTokens.toInt() +
        b.total.thoughtTokens.toInt() +
        b.total.cacheReadTokens.toInt() +
        b.total.cacheWriteTokens.toInt();
    return sum < 0 ? 0 : sum;
  }

  static String _formatResetTime(int resetsAtUnixMs) {
    if (resetsAtUnixMs <= 0) {
      return '周期自动恢复';
    }
    final remainMs = resetsAtUnixMs - DateTime.now().millisecondsSinceEpoch;
    if (remainMs <= 0) {
      return '即将重置窗口';
    }
    final mins = remainMs ~/ (60 * 1000);
    if (mins < 60) {
      return '$mins 分钟后重置窗口';
    }
    final hours = mins ~/ 60;
    if (hours < 24) {
      return '$hours 小时 ${mins % 60} 分后重置窗口';
    }
    return '${hours ~/ 24} 天后重置周期';
  }
}

/// 工作区 Git 变更、Diff、目录浏览、技能管理、Worktree 与后台 PTY 终端流仓储。
class GrpcWorkspaceRepository {
  /// 使用统一 gRPC 通道构造工作区仓储。
  GrpcWorkspaceRepository(grpc_api.ClientChannel channel)
    : _ws = wsv1.WorkspaceServiceClient(channel),
      _bg = bgv1.BackgroundServiceClient(channel);

  final wsv1.WorkspaceServiceClient _ws;
  final bgv1.BackgroundServiceClient _bg;

  /// 获取工作区 Git 变更文件列表。
  Future<wsv1.GetGitStatusResponse> getGitStatus(String workspaceRoot) {
    return _ws.getGitStatus(
      wsv1.GetGitStatusRequest(workspaceRoot: workspaceRoot),
    );
  }

  /// 列举指定工作区仓库的全部活跃 Worktree。
  Future<List<wsv1.WorktreeInfo>> listWorktrees(String workspaceRoot) async {
    final resp = await _ws.listWorktrees(
      wsv1.ListWorktreesRequest(workspaceRoot: workspaceRoot),
    );
    return resp.worktrees;
  }

  /// 列举工作区或会话可见技能列表。
  Future<List<wsv1.SkillInfo>> listSkills({
    String workspaceRoot = '',
    String sessionId = '',
  }) async {
    final resp = await _ws.listSkills(
      wsv1.ListSkillsRequest(
        workspaceRoot: workspaceRoot,
        sessionId: sessionId,
      ),
    );
    return resp.skills;
  }

  /// 更新指定会话启用的动态技能清单。
  Future<void> updateSessionSkills({
    required String sessionId,
    required List<String> enabledSkillNames,
    List<String> disabledSkillNames = const <String>[],
  }) async {
    await _ws.updateSessionSkills(
      wsv1.UpdateSessionSkillsRequest(
        sessionId: sessionId,
        enabledSkillNames: enabledSkillNames,
        disabledSkillNames: disabledSkillNames,
      ),
    );
  }

  /// 获取单文件 Unified Diff 并解析为移动端单栏 [DiffFileModel]。
  Future<DiffFileModel> getFileDiff({
    required String workspaceRoot,
    required String relativePath,
  }) async {
    final resp = await _ws.getFileDiff(
      wsv1.GetFileDiffRequest(
        workspaceRoot: workspaceRoot,
        relativePath: relativePath,
      ),
    );
    return parseUnifiedDiff(
      relativePath: relativePath,
      rawPatch: resp.unifiedDiff,
    );
  }

  /// 列举远端工作区指定目录下的文件和子目录。
  Future<List<wsv1.DirectoryEntry>> listDirectory({
    required String workspaceRoot,
    String relativeDir = '',
  }) async {
    final resp = await _ws.listDirectory(
      wsv1.ListDirectoryRequest(
        workspaceRoot: workspaceRoot,
        relativeDir: relativeDir,
      ),
    );
    return resp.entries;
  }

  /// 读取远端工作区文本文件片段（上限 64 KB）。
  Future<wsv1.ReadWorkspaceFileResponse> readWorkspaceFile({
    required String workspaceRoot,
    required String relativePath,
  }) {
    return _ws.readWorkspaceFile(
      wsv1.ReadWorkspaceFileRequest(
        workspaceRoot: workspaceRoot,
        relativePath: relativePath,
        maxBytes: 64 * 1024,
      ),
    );
  }

  /// 列举远端后台任务与用户交互终端。
  Future<List<bgv1.BackgroundTaskSummary>> listBackgroundTasks({
    String sessionId = '',
    String workspaceRoot = '',
  }) async {
    final resp = await _bg.listBackgroundTasks(
      bgv1.ListBackgroundTasksRequest(
        sessionId: sessionId,
        workspaceRoot: workspaceRoot,
      ),
    );
    return resp.tasks;
  }

  /// 在远端工作区新建用户交互终端 PTY。
  Future<bgv1.BackgroundTaskSummary> createUserTerminal({
    required String workspaceRoot,
    String title = '移动端远程终端',
  }) async {
    final resp = await _bg.createUserTerminal(
      bgv1.CreateUserTerminalRequest(
        workspaceRoot: workspaceRoot,
        cols: 100,
        rows: 32,
        title: title,
      ),
    );
    return resp.task;
  }

  /// 向远端后台终端写入原始标准输入字节（支持 `\x03`、`Tab`、方向键与普通命令行）。
  Future<void> writePtyInput({
    required String taskId,
    required String input,
  }) async {
    await _bg.controlBackground(
      bgv1.ControlBackgroundRequest(
        taskId: taskId,
        writePtyInput: bgv1.WritePtyInputAction(data: utf8.encode(input)),
      ),
    );
  }

  /// 订阅后台任务或终端 PTY 原始 UTF-8 输出流（不按行切割以保护 ANSI 转义序列）。
  Stream<String> watchBackgroundOutput(String taskId) async* {
    final stream = _bg.watchBackground(
      bgv1.WatchBackgroundRequest(taskId: taskId),
    );
    await for (final frame in stream) {
      if (frame.hasPtyOutput()) {
        yield utf8.decode(frame.ptyOutput.data, allowMalformed: true);
      }
    }
  }

  /// 将标准 Unified Diff 文本解析为移动端单栏 [DiffFileModel]。
  static DiffFileModel parseUnifiedDiff({
    required String relativePath,
    required String rawPatch,
  }) {
    final shortName = relativePath.contains('/')
        ? relativePath.split('/').last
        : relativePath;
    final lines = <DiffLineModel>[];
    var additions = 0;
    var deletions = 0;
    var currentLine = 1;

    for (final raw in const LineSplitter().convert(rawPatch)) {
      if (raw.startsWith('---') || raw.startsWith('+++')) {
        continue;
      }
      if (raw.startsWith('@@')) {
        final match = RegExp(r'\+(\d+)').firstMatch(raw);
        if (match != null) {
          currentLine = int.tryParse(match.group(1) ?? '1') ?? currentLine;
        }
        continue;
      }
      if (raw.startsWith('+')) {
        additions++;
        lines.add(
          DiffLineModel(
            lineNumber: currentLine++,
            kind: DiffLineKind.added,
            content: raw.substring(1),
          ),
        );
      } else if (raw.startsWith('-')) {
        deletions++;
        lines.add(
          DiffLineModel(
            lineNumber: currentLine,
            kind: DiffLineKind.removed,
            content: raw.substring(1),
          ),
        );
      } else if (raw.startsWith(' ')) {
        lines.add(
          DiffLineModel(
            lineNumber: currentLine++,
            kind: DiffLineKind.context,
            content: raw.substring(1),
          ),
        );
      }
    }

    return DiffFileModel(
      fileName: shortName,
      relativePath: relativePath,
      additions: additions,
      deletions: deletions,
      lines: lines,
    );
  }
}
