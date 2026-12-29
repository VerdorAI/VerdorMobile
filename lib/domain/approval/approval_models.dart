/// 跨端权限审批领域模型与 `First-Decision-Wins` 收敛状态机（纯 Dart）。
///
/// 依据 `design/0018`、`design/0093`、`design/0096` 与 `DESIGN_PHILOSOPHY.md`：
/// - 同一审批请求可能同时展示在电脑端与手机端；任意一端率先裁决后，其余终端收到同步事件时须自动撤卡并展示回执；
/// - 完整保留服务端 `PendingApproval` 的原始 `interaction_kind`、`options`、`input_json`、
///   子代理/派生子会话来源上下文与 ACP `CreateElicitation` 表单/外链元数据，避免信息丢失。
library;

import 'package:verdor_mobile/domain/approval/ask_question_models.dart';
import 'package:verdor_mobile/domain/timeline/native_tool_models.dart';

export 'package:verdor_mobile/domain/approval/ask_question_models.dart';

/// 权限审批当前状态。
enum ApprovalDecisionState {
  /// 等待用户拍板。
  pending,

  /// 已在本机允许执行。
  allowed,

  /// 已在本机拒绝。
  denied,

  /// 已在其他已登录设备完成裁决并同步撤卡。
  resolvedElsewhere,
}

/// 单条待决或已决权限审批与阻塞式交互提问记录。
class PendingApproval {
  /// 构造审批记录（所有扩展协议字段均带安全默认值，100% 兼容既有调用点）。
  const PendingApproval({
    required this.approvalId,
    required this.sessionId,
    this.daemonId = '',
    required this.deviceName,
    required this.projectName,
    required this.title,
    required this.commandPreview,
    this.requiresBiometric = false,
    this.disallowAllowAlways = false,
    this.nativeDomain,
    this.state = ApprovalDecisionState.pending,
    this.resolvedByDevice,
    this.turnId = '',
    this.toolCallId = '',
    this.toolName = '',
    this.inputJson = '',
    this.reason = '',
    this.supportsRewrite = false,
    this.createdUnixMs = 0,
    this.originSessionId = '',
    this.syncProjectIds = const <String>[],
    this.expandsParentScope = false,
    this.interactionKind = '',
    this.options = const <String>[],
    this.placeholder = '',
    this.prefill = '',
    this.subagentId = '',
    this.subagentTitle = '',
    this.elicitationId = '',
    this.elicitationUrl = '',
    this.originHarnessKind = '',
    this.originModelId = '',
    this.originTitle = '',
    this.decisionContext = '',
    this.kind = MobileApprovalKind.permission,
    this.questionPayload,
    this.elicitationForm,
    this.isLightweightNotice = false,
  });

  /// 审批唯一标识。
  final String approvalId;

  /// 所属会话标识。
  final String sessionId;

  /// 所属远端设备唯一标识（用于落地页跨机直达目标机器路由）。
  final String daemonId;

  /// 触发操作的设备名称（如「MacBook Pro」）。
  final String deviceName;

  /// 所属项目名称（如「幽篁后端」）。
  final String projectName;

  /// 面向用户的清晰操作标题。
  final String title;

  /// 单行等宽命令或动作摘要。
  final String commandPreview;

  /// 高危操作是否需要系统生物识别二次确认。
  final bool requiresBiometric;

  /// 是否因高危域策略禁止展示或提交「始终允许」（`design/0093`）。
  final bool disallowAllowAlways;

  /// 若源自原生内置工具或受管扩展，记录其所属能力域。
  final NativeToolDomainKind? nativeDomain;

  /// 当前审批态。
  final ApprovalDecisionState state;

  /// 若为他端抢先裁决，记录执行裁决的设备名称。
  final String? resolvedByDevice;

  /// 触发审批的对话回合 ID。
  final String turnId;

  /// 触发审批的工具调用 ID。
  final String toolCallId;

  /// 原始工具名。
  final String toolName;

  /// 原始工具参数 JSON（承载多题 `questions[]` 或 ACP 表单 Schema）。
  final String inputJson;

  /// 服务端下发的原始原因说明。
  final String reason;

  /// 底层引擎是否支持在批准时通过 `updated_input_json` 改写工具入参。
  final bool supportsRewrite;

  /// 审批创建时间戳（Unix 毫秒）。
  final int createdUnixMs;

  /// 发起审批的源会话 ID（如派生 `SubSession` 委托主会话代批时非空）。
  final String originSessionId;

  /// 批准后将同步扩权的虚拟项目 ID 清单。
  final List<String> syncProjectIds;

  /// 本次批准是否会将越界挂载仓库同步扩展至父会话作用域（`design/0020`）。
  final bool expandsParentScope;

  /// 服务端原始 `interaction_kind` 字符串（如 `'select'`、`'elicitation_form'`）。
  final String interactionKind;

  /// 服务端原始预设选项字符串列表。
  final List<String> options;

  /// 输入型提示的占位符文案。
  final String placeholder;

  /// 输入/编辑器型提示的预填内容。
  final String prefill;

  /// 发起该审批的子代理 ID（主线触发时为空）。
  final String subagentId;

  /// 发起该审批的子代理可读角色/标题。
  final String subagentTitle;

  /// ACP `CreateElicitation` 唯一标识。
  final String elicitationId;

  /// ACP `elicitation_url` 外部授权链接。
  final String elicitationUrl;

  /// 来源会话引擎类型标识（如 `'claude'`、`'codex'`、`'pi'`）。
  final String originHarnessKind;

  /// 来源会话模型 ID。
  final String originModelId;

  /// 来源会话标题（区分同项目下不同子会话发起的审批）。
  final String originTitle;

  /// 额外风险与上下文说明。
  final String decisionContext;

  /// 移动端派生的 UI 交互分类。
  final MobileApprovalKind kind;

  /// 当 [kind] 为 [MobileApprovalKind.askUserQuestion] 时预解析的多题问卷载荷。
  final AskQuestionPayload? questionPayload;

  /// 当 [kind] 为 [MobileApprovalKind.elicitationForm] 时预解析的表单规格。
  final ElicitationFormSpec? elicitationForm;

  /// 是否源自 `NoticeFrame.approvalPending` 轻量跨会话通知骨架（缺完整 `input_json` / `tool_meta`，收到完整帧或快照后须原位升级，且在补全载荷前禁止盲目放行）。
  final bool isLightweightNotice;

  /// 是否属于需要结构化表单/选项/输入交互的非二元问询卡片。
  bool get isInteractivePrompt =>
      kind != MobileApprovalKind.permission &&
      kind != MobileApprovalKind.confirm;

  /// 返回更新状态后的新实例。
  PendingApproval copyWith({
    String? daemonId,
    ApprovalDecisionState? state,
    String? resolvedByDevice,
    bool? isLightweightNotice,
  }) {
    return PendingApproval(
      approvalId: approvalId,
      sessionId: sessionId,
      daemonId: daemonId ?? this.daemonId,
      deviceName: deviceName,
      projectName: projectName,
      title: title,
      commandPreview: commandPreview,
      requiresBiometric: requiresBiometric,
      disallowAllowAlways: disallowAllowAlways,
      nativeDomain: nativeDomain,
      state: state ?? this.state,
      resolvedByDevice: resolvedByDevice ?? this.resolvedByDevice,
      turnId: turnId,
      toolCallId: toolCallId,
      toolName: toolName,
      inputJson: inputJson,
      reason: reason,
      supportsRewrite: supportsRewrite,
      createdUnixMs: createdUnixMs,
      originSessionId: originSessionId,
      syncProjectIds: syncProjectIds,
      expandsParentScope: expandsParentScope,
      interactionKind: interactionKind,
      options: options,
      placeholder: placeholder,
      prefill: prefill,
      subagentId: subagentId,
      subagentTitle: subagentTitle,
      elicitationId: elicitationId,
      elicitationUrl: elicitationUrl,
      originHarnessKind: originHarnessKind,
      originModelId: originModelId,
      originTitle: originTitle,
      decisionContext: decisionContext,
      kind: kind,
      questionPayload: questionPayload,
      elicitationForm: elicitationForm,
      isLightweightNotice: isLightweightNotice ?? this.isLightweightNotice,
    );
  }
}

/// 跨端审批队列状态协调器（遵循 `First-Decision-Wins` 冲突收敛）。
class ApprovalCoordinator {
  /// 本机提交本地裁决；若条目已非 `pending` 状态则保持原状防止二次覆盖。
  static List<PendingApproval> applyLocalDecision(
    List<PendingApproval> list, {
    required String approvalId,
    required bool allow,
  }) {
    return list
        .map((item) {
          if (item.approvalId != approvalId ||
              item.state != ApprovalDecisionState.pending) {
            return item;
          }
          return item.copyWith(
            state: allow
                ? ApprovalDecisionState.allowed
                : ApprovalDecisionState.denied,
          );
        })
        .toList(growable: false);
  }

  /// 应用来自其他终端的同步裁决通知，自动收敛仍待决的本地审批卡。
  static List<PendingApproval> applyRemoteResolution(
    List<PendingApproval> list, {
    required String approvalId,
    required String resolvedByDevice,
  }) {
    return list
        .map((item) {
          if (item.approvalId != approvalId ||
              item.state != ApprovalDecisionState.pending) {
            return item;
          }
          return item.copyWith(
            state: ApprovalDecisionState.resolvedElsewhere,
            resolvedByDevice: resolvedByDevice,
          );
        })
        .toList(growable: false);
  }

  /// 统计当前仍待用户拍板的审批条数（用于落地页「跨机需处理」与侧栏/顶栏提醒微点）。
  static int countPending(List<PendingApproval> list) {
    return list.where((e) => e.state == ApprovalDecisionState.pending).length;
  }

  /// 幂等插入或原位富化单条审批项（`First-Decision-Wins` + 完整载荷自动升级轻量 `Notice` 骨架）。
  ///
  /// - 若同 `approvalId` 尚未存在，插入队首；
  /// - 若已有项已处于非 `pending` 终态，保留终态防倒退；
  /// - 若已有项仍为 `pending`，则完整审批帧始终原位替换轻量 `Notice` 骨架，且晚到的轻量 `Notice` 绝不降级已水合的完整卡片。
  static List<PendingApproval> upsertIncoming(
    List<PendingApproval> current,
    PendingApproval incoming,
  ) {
    final idx = current.indexWhere((a) => a.approvalId == incoming.approvalId);
    if (idx < 0) {
      return List<PendingApproval>.unmodifiable(<PendingApproval>[
        incoming,
        ...current,
      ]);
    }
    final existing = current[idx];
    if (existing.state != ApprovalDecisionState.pending) {
      return current;
    }
    if (incoming.isLightweightNotice && !existing.isLightweightNotice) {
      return current;
    }
    final next = List<PendingApproval>.from(current);
    next[idx] = incoming;
    return List<PendingApproval>.unmodifiable(next);
  }

  /// 合并会话权威快照或 `WatchAttached` 下发的完整待审批清单（按 `sessionId` 与 `approvalId` 双重去重升级，消除父子会话代批重复项）。
  static List<PendingApproval> mergeSessionSnapshot(
    List<PendingApproval> current, {
    required String sessionId,
    required List<PendingApproval> incoming,
  }) {
    final incomingById = <String, PendingApproval>{
      for (final item in incoming) item.approvalId: item,
    };
    final merged = <PendingApproval>[];
    for (final inc in incoming) {
      final prev = current
          .where((a) => a.approvalId == inc.approvalId)
          .firstOrNull;
      if (prev != null && prev.state != ApprovalDecisionState.pending) {
        merged.add(
          inc.copyWith(
            state: prev.state,
            resolvedByDevice: prev.resolvedByDevice,
          ),
        );
      } else {
        merged.add(inc);
      }
    }
    for (final old in current) {
      if (incomingById.containsKey(old.approvalId)) {
        continue;
      }
      if (old.sessionId == sessionId) {
        // 当前会话在服务端已不存在该待决项：仅保留非 pending 的本地历史回执。
        if (old.state != ApprovalDecisionState.pending) {
          merged.add(old);
        }
        continue;
      }
      // 派生子会话委托当前父会话代批但已在服务端解除时（originSessionId/sessionId 归属），避免轻量骨架滞留。
      merged.add(old);
    }
    return List<PendingApproval>.unmodifiable(merged);
  }
}
