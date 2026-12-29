/// 移动端会话输入舱多模态草稿、`@`/`/` 候选浮层、双车道队列与命令幂等对账 Riverpod 状态切片。
///
/// 依据 `design/0022`、`design/0054`、`design/0086`、`design/0096` 与 `spec/0007`：
/// - 单向订阅 [MobileWorkspaceNotifier] 的快照水合流与增量帧流，与主控制器保持零循环依赖；
/// - 统一管理输入舱多模态附件栈（严格执行 `16 项 / 图 10M / 文 4M / 总 20M / 禁压缩包`）、
///   `@` 文件搜索（`CompleteMention(workspace_root)`）与 `/` 斜杠命令列表（`ListCommands`）；
/// - 对称消费 `GetSessionSnapshot.delivery_queue`、`WatchAttachedEvent.delivery_queue`、
///   `RuntimeStateChangedEvent` 与 `QueueUpdatedEvent`，管理双车道队列与 `expected_queue_revision` CAS；
/// - 在网络中断导致 Unary 响应未知时保留 `InFlightCommandRecord` 与原 `client_cmd_id`，
///   重连后调用 `GetSessionCommandResult` 精确核验 `found` 与 `operation_state`。
library;

import 'dart:async';

import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:grpc/grpc.dart' as grpc;
import 'package:verdor_mobile/core/errors/verdor_error.dart';
import 'package:verdor_mobile/core/gen/verdor/core/v1/common.pbenum.dart'
    as commonv1;
import 'package:verdor_mobile/core/gen/verdor/core/v1/session.pb.dart'
    as sessionv1;
import 'package:verdor_mobile/data/grpc_mobile_repositories.dart';
import 'package:verdor_mobile/domain/session/delivery_queue_models.dart';
import 'package:verdor_mobile/features/workspace_state.dart';
import 'package:verdor_mobile/platform/platform_ports.dart';

/// 输入舱、待发队列与流式建会不可变视图状态。
class SessionDeliveryState {
  /// 构造输入舱与队列切片状态。
  const SessionDeliveryState({
    this.activeSessionId = '',
    this.attachments = const <ComposerAttachmentDraft>[],
    this.mentionedPaths = const <String>[],
    this.runningIntent = MobileDeliveryIntent.enqueue,
    this.deliveryQueue = const DeliveryQueueSnapshot(),
    this.activeTrigger,
    this.mentionCandidates = const <ComposerFileMention>[],
    this.availableSlashCommands = const <SlashCommandCandidate>[],
    this.filteredSlashCandidates = const <SlashCommandCandidate>[],
    this.isLoadingCandidates = false,
    this.isSubmitting = false,
    this.isQueueMutating = false,
    this.inFlightCommands = const <String, InFlightCommandRecord>{},
    this.bootstrapSteps = const <MobileBootstrapStep>[],
    this.bootstrapAuthPrompt,
    this.isBootstrappingSession = false,
    this.feedbackMessage,
  });

  /// 当前绑定的会话 ID。
  final String activeSessionId;

  /// 输入舱右侧待发多模态附件草稿栈。
  final List<ComposerAttachmentDraft> attachments;

  /// 本轮通过 `@` 浮层显式选入的工作区文件路径集合。
  final List<String> mentionedPaths;

  /// 当会话处于运行态时用户选定的投递意图（`enqueue` / `insert` / `sendNow`）。
  final MobileDeliveryIntent runningIntent;

  /// 当前会话权威双车道待发队列快照。
  final DeliveryQueueSnapshot deliveryQueue;

  /// 当前输入框光标处激活的 `@` 或 `/` 触发区间（为空时隐藏候选浮层）。
  final ActiveComposerTrigger? activeTrigger;

  /// `@` 搜索返回的工作区文件候选清单。
  final List<ComposerFileMention> mentionCandidates;

  /// 当前会话引擎支持的全量斜杠指令清单。
  final List<SlashCommandCandidate> availableSlashCommands;

  /// 按当前 `/query` 过滤后的斜杠指令候选清单。
  final List<SlashCommandCandidate> filteredSlashCandidates;

  /// 是否正在异步检索 `@` 文件候选。
  final bool isLoadingCandidates;

  /// 是否正在提交消息或斜杠指令。
  final bool isSubmitting;

  /// 是否正在执行队列管理动作（暂停/撤回/提权/清空）。
  final bool isQueueMutating;

  /// 按 `clientCmdId` 跟踪的在途或断线待对账指令表。
  final Map<String, InFlightCommandRecord> inFlightCommands;

  /// `CreateSessionStream` 冷启动步骤进度列表。
  final List<MobileBootstrapStep> bootstrapSteps;

  /// `CreateSessionStream` 返回未登录引擎时的引导信息。
  final MobileBootstrapAuthPrompt? bootstrapAuthPrompt;

  /// 是否正在通过 `CreateSessionStream` 准备新会话。
  final bool isBootstrappingSession;

  /// 面向用户的校验提示或操作反馈文案。
  final String? feedbackMessage;

  /// 是否应展示 `@` 或 `/` 无头候选浮层。
  bool get shouldShowTriggerPopover {
    final trig = activeTrigger;
    if (trig == null) {
      return false;
    }
    if (trig.kind == ComposerTriggerKind.mention) {
      return isLoadingCandidates || mentionCandidates.isNotEmpty;
    }
    return filteredSlashCandidates.isNotEmpty;
  }

  /// 生成局部更新后的状态副本。
  SessionDeliveryState copyWith({
    String? activeSessionId,
    List<ComposerAttachmentDraft>? attachments,
    List<String>? mentionedPaths,
    MobileDeliveryIntent? runningIntent,
    DeliveryQueueSnapshot? deliveryQueue,
    ActiveComposerTrigger? activeTrigger,
    bool clearActiveTrigger = false,
    List<ComposerFileMention>? mentionCandidates,
    List<SlashCommandCandidate>? availableSlashCommands,
    List<SlashCommandCandidate>? filteredSlashCandidates,
    bool? isLoadingCandidates,
    bool? isSubmitting,
    bool? isQueueMutating,
    Map<String, InFlightCommandRecord>? inFlightCommands,
    List<MobileBootstrapStep>? bootstrapSteps,
    MobileBootstrapAuthPrompt? bootstrapAuthPrompt,
    bool clearBootstrapAuthPrompt = false,
    bool? isBootstrappingSession,
    String? feedbackMessage,
    bool clearFeedbackMessage = false,
  }) {
    return SessionDeliveryState(
      activeSessionId: activeSessionId ?? this.activeSessionId,
      attachments: attachments ?? this.attachments,
      mentionedPaths: mentionedPaths ?? this.mentionedPaths,
      runningIntent: runningIntent ?? this.runningIntent,
      deliveryQueue: deliveryQueue ?? this.deliveryQueue,
      activeTrigger: clearActiveTrigger
          ? null
          : (activeTrigger ?? this.activeTrigger),
      mentionCandidates: mentionCandidates ?? this.mentionCandidates,
      availableSlashCommands:
          availableSlashCommands ?? this.availableSlashCommands,
      filteredSlashCandidates:
          filteredSlashCandidates ?? this.filteredSlashCandidates,
      isLoadingCandidates: isLoadingCandidates ?? this.isLoadingCandidates,
      isSubmitting: isSubmitting ?? this.isSubmitting,
      isQueueMutating: isQueueMutating ?? this.isQueueMutating,
      inFlightCommands: inFlightCommands ?? this.inFlightCommands,
      bootstrapSteps: bootstrapSteps ?? this.bootstrapSteps,
      bootstrapAuthPrompt: clearBootstrapAuthPrompt
          ? null
          : (bootstrapAuthPrompt ?? this.bootstrapAuthPrompt),
      isBootstrappingSession:
          isBootstrappingSession ?? this.isBootstrappingSession,
      feedbackMessage: clearFeedbackMessage
          ? null
          : (feedbackMessage ?? this.feedbackMessage),
    );
  }
}

/// 会话输入舱与双车道队列 Riverpod `Notifier` 控制器。
class SessionDeliveryController extends Notifier<SessionDeliveryState> {
  final Map<String, List<ComposerAttachmentDraft>>
  _localAttachmentsByDeliveryId = <String, List<ComposerAttachmentDraft>>{};
  Timer? _mentionDebounce;
  int _mentionQueryGen = 0;

  @override
  SessionDeliveryState build() {
    final notifier = ref.read(mobileWorkspaceProvider.notifier);
    final snapSub = notifier.sessionSnapshotsHydrated.listen((event) {
      _applyHydratedSnapshot(event.sessionId, event.snapshot);
    });
    final frameSub = notifier.sessionFrames.listen((event) {
      _applySessionFrame(event.sessionId, event.frame);
    });
    ref.onDispose(() {
      _mentionDebounce?.cancel();
      unawaited(snapSub.cancel());
      unawaited(frameSub.cancel());
    });

    ref.listen<(String, DeviceConnectionStatus)>(
      mobileWorkspaceProvider.select(
        (s) => (s.activeSessionId, s.connectionStatus),
      ),
      (prev, next) {
        final (sid, connStatus) = next;
        final prevSid = prev?.$1 ?? state.activeSessionId;
        if (prev != null && prevSid != sid) {
          _mentionDebounce?.cancel();
          final preserveWelcomeDraft = prevSid.isEmpty && sid.isNotEmpty;
          final keptAttachments = preserveWelcomeDraft
              ? state.attachments
              : const <ComposerAttachmentDraft>[];
          final keptMentions = preserveWelcomeDraft
              ? state.mentionedPaths
              : const <String>[];
          final seed = sid.isEmpty
              ? null
              : notifier.latestHydratedSnapshotFor(sid);
          if (seed != null) {
            state = SessionDeliveryState(
              activeSessionId: sid,
              attachments: keptAttachments,
              mentionedPaths: keptMentions,
              deliveryQueue: seed.deliveryQueue,
              availableSlashCommands: seed.availableCommands,
              inFlightCommands: state.inFlightCommands,
              bootstrapSteps: state.bootstrapSteps,
              bootstrapAuthPrompt: state.bootstrapAuthPrompt,
              isBootstrappingSession: state.isBootstrappingSession,
            );
          } else {
            state = SessionDeliveryState(
              activeSessionId: sid,
              attachments: keptAttachments,
              mentionedPaths: keptMentions,
              inFlightCommands: state.inFlightCommands,
              bootstrapSteps: state.bootstrapSteps,
              bootstrapAuthPrompt: state.bootstrapAuthPrompt,
              isBootstrappingSession: state.isBootstrappingSession,
            );
          }
          if (sid.isNotEmpty) {
            unawaited(refreshSlashCommands());
          }
        }
        if (connStatus == DeviceConnectionStatus.connected &&
            prev?.$2 != DeviceConnectionStatus.connected) {
          unawaited(reconcileUncertainCommands());
        }
      },
    );

    final initialSid = ref.read(mobileWorkspaceProvider).activeSessionId;
    final initialSeed = initialSid.isEmpty
        ? null
        : notifier.latestHydratedSnapshotFor(initialSid);
    if (initialSeed != null) {
      return SessionDeliveryState(
        activeSessionId: initialSid,
        deliveryQueue: initialSeed.deliveryQueue,
        availableSlashCommands: initialSeed.availableCommands,
      );
    }
    return SessionDeliveryState(activeSessionId: initialSid);
  }

  // ==============================
  // 公开多模态附件采集、触发补全与运行中投递控制
  // ==============================

  /// 切换运行态下的消息投递意图（排队 / 插队 / 中断重发）。
  void setRunningIntent(MobileDeliveryIntent intent) {
    if (intent == MobileDeliveryIntent.enqueue ||
        intent == MobileDeliveryIntent.insert ||
        intent == MobileDeliveryIntent.sendNow) {
      state = state.copyWith(runningIntent: intent);
    }
  }

  /// 关闭反馈提示条。
  void clearFeedback() {
    state = state.copyWith(clearFeedbackMessage: true);
  }

  /// 调用三端原生 [MediaPickerPort] 采集相机、相册或文档附件并执行配额校验。
  Future<void> pickAttachments(MobileMediaSource source) async {
    final remainingSlots =
        AttachmentQuotaValidator.maxTurnAttachments - state.attachments.length;
    if (remainingSlots <= 0) {
      state = state.copyWith(
        feedbackMessage:
            '单次发送最多添加 ${AttachmentQuotaValidator.maxTurnAttachments} 个附件。',
      );
      return;
    }
    final perItemMax = source == MobileMediaSource.document
        ? AttachmentQuotaValidator.maxInlineFileBytes
        : AttachmentQuotaValidator.maxInlineImageBytes;
    try {
      final picker = ref.read(mediaPickerPortProvider);
      final picked = await picker.pickMedia(
        source: source,
        maxItems: remainingSlots.clamp(1, 6),
        maxBytesPerItem: perItemMax,
      );
      if (!ref.mounted || picked.isEmpty) {
        return;
      }
      addPickedPayloads(picked);
    } on VerdorError catch (e) {
      if (ref.mounted) {
        state = state.copyWith(feedbackMessage: e.userMessage);
      }
    } catch (e) {
      if (ref.mounted) {
        state = state.copyWith(
          feedbackMessage: _formatCaughtError('读取附件', e),
        );
      }
    }
  }

  /// 将已采集的原始载荷列表经 [AttachmentQuotaValidator] 校验后追加至草稿栈。
  void addPickedPayloads(List<PickedMediaPayload> payloads) {
    final current = List<ComposerAttachmentDraft>.from(state.attachments);
    String? firstRejection;
    var seq = DateTime.now().microsecondsSinceEpoch;
    for (final p in payloads) {
      final kind = AttachmentQuotaValidator.inferKind(
        fileName: p.fileName,
        mimeType: p.mimeType,
      );
      final rejection = AttachmentQuotaValidator.validateAddition(
        existing: current,
        fileName: p.fileName,
        kind: kind,
        byteLength: p.bytes.length,
      );
      if (rejection != null) {
        firstRejection ??= rejection;
        continue;
      }
      current.add(
        ComposerAttachmentDraft(
          id: 'att-${seq++}',
          name: p.fileName,
          mimeType: p.mimeType,
          kind: kind,
          bytes: p.bytes,
          thumbnailBytes: p.thumbnailBytes,
          width: p.width,
          height: p.height,
        ),
      );
    }
    state = state.copyWith(
      attachments: List<ComposerAttachmentDraft>.unmodifiable(current),
      feedbackMessage: firstRejection,
      clearFeedbackMessage: firstRejection == null,
    );
  }

  /// 从输入舱草稿栈移除单个附件。
  void removeAttachment(String attachmentId) {
    state = state.copyWith(
      attachments: state.attachments
          .where((a) => a.id != attachmentId)
          .toList(growable: false),
    );
  }

  /// 清空输入舱草稿附件与引用记录。
  void clearDraftExtras() {
    state = state.copyWith(
      attachments: const <ComposerAttachmentDraft>[],
      mentionedPaths: const <String>[],
      clearActiveTrigger: true,
    );
  }

  /// 将撤回队列返还的附件合并回输入舱草稿栈。
  void restoreAttachments(List<ComposerAttachmentDraft> restored) {
    if (restored.isEmpty) {
      return;
    }
    final existingIds = state.attachments.map((e) => e.id).toSet();
    final merged = <ComposerAttachmentDraft>[
      ...state.attachments,
      ...restored.where((r) => !existingIds.contains(r.id)),
    ];
    state = state.copyWith(
      attachments: List<ComposerAttachmentDraft>.unmodifiable(
        merged.take(AttachmentQuotaValidator.maxTurnAttachments),
      ),
    );
  }

  /// 响应输入框文本与光标变化，自动检测 `@` 工作区文件引用或 `/` 斜杠指令候选。
  ///
  /// 欢迎舞台预选项目时可通过可选 [workspaceRootOverride] 覆盖查询根目录。
  void onComposerTextChanged(
    String text,
    int cursorOffset, {
    String? workspaceRootOverride,
  }) {
    final trigger = ComposerTriggerDetector.detect(text, cursorOffset);
    if (trigger == null) {
      _mentionDebounce?.cancel();
      if (state.activeTrigger != null) {
        state = state.copyWith(
          clearActiveTrigger: true,
          isLoadingCandidates: false,
        );
      }
      return;
    }

    if (trigger.kind == ComposerTriggerKind.slash) {
      _mentionDebounce?.cancel();
      final q = trigger.query.trim().toLowerCase();
      if (state.availableSlashCommands.isEmpty) {
        unawaited(refreshSlashCommands());
      }
      final filtered = state.availableSlashCommands
          .where(
            (c) =>
                q.isEmpty ||
                c.cleanName.toLowerCase().contains(q) ||
                c.description.toLowerCase().contains(q),
          )
          .take(12)
          .toList(growable: false);
      state = state.copyWith(
        activeTrigger: trigger,
        filteredSlashCandidates: filtered,
        isLoadingCandidates: false,
      );
      return;
    }

    // `@` 工作区文件模糊补全（120ms 防抖，优先采用 workspaceRootOverride）。
    state = state.copyWith(
      activeTrigger: trigger,
      isLoadingCandidates: true,
    );
    _mentionDebounce?.cancel();
    final queryGen = ++_mentionQueryGen;
    _mentionDebounce = Timer(const Duration(milliseconds: 120), () {
      unawaited(
        _queryWorkspaceMentions(
          trigger.query,
          queryGen,
          workspaceRootOverride: workspaceRootOverride,
        ),
      );
    });
  }

  /// 主动收起 `@` / `/` 候选浮层。
  void dismissTriggerPopover() {
    _mentionDebounce?.cancel();
    state = state.copyWith(
      clearActiveTrigger: true,
      isLoadingCandidates: false,
    );
  }

  /// 记录选中的 `@` 文件路径并返回替换后的输入框文本与新光标下标。
  ({String text, int cursorOffset}) selectFileMention({
    required String currentText,
    required ComposerFileMention candidate,
  }) {
    final trig = state.activeTrigger;
    final nextPaths = state.mentionedPaths.contains(candidate.path)
        ? state.mentionedPaths
        : List<String>.unmodifiable(<String>[
            ...state.mentionedPaths,
            candidate.path,
          ]);
    state = state.copyWith(
      mentionedPaths: nextPaths,
      clearActiveTrigger: true,
      isLoadingCandidates: false,
    );
    if (trig == null) {
      final appended = '$currentText ${candidate.effectiveToken} ';
      return (text: appended, cursorOffset: appended.length);
    }
    return ComposerTriggerDetector.applyReplacement(
      text: currentText,
      trigger: trig,
      replacementToken: candidate.effectiveToken,
    );
  }

  /// 选中 `/` 斜杠指令候选并返回替换后的输入框文本与新光标下标。
  ({String text, int cursorOffset}) selectSlashCandidate({
    required String currentText,
    required SlashCommandCandidate candidate,
  }) {
    final trig = state.activeTrigger;
    state = state.copyWith(
      clearActiveTrigger: true,
      isLoadingCandidates: false,
    );
    if (trig == null) {
      final replaced = '${candidate.displaySlashName} ';
      return (text: replaced, cursorOffset: replaced.length);
    }
    return ComposerTriggerDetector.applyReplacement(
      text: currentText,
      trigger: trig,
      replacementToken: candidate.displaySlashName,
    );
  }

  /// 主动刷新当前会话支持的斜杠命令目录。
  Future<void> refreshSlashCommands() async {
    final wsRepo = _resolveWorkspaceRepo();
    final sid = ref.read(mobileWorkspaceProvider).activeSessionId;
    if (wsRepo == null || sid.isEmpty) {
      return;
    }
    try {
      final cmds = await wsRepo.listCommands(sessionId: sid);
      if (!ref.mounted) {
        return;
      }
      final activeTrig = state.activeTrigger;
      final filtered =
          (activeTrig != null && activeTrig.kind == ComposerTriggerKind.slash)
          ? cmds
                .where(
                  (c) =>
                      activeTrig.query.isEmpty ||
                      c.cleanName.toLowerCase().contains(
                        activeTrig.query.toLowerCase(),
                      ),
                )
                .take(12)
                .toList(growable: false)
          : state.filteredSlashCandidates;
      state = state.copyWith(
        availableSlashCommands: cmds,
        filteredSlashCandidates: filtered,
      );
    } catch (_) {}
  }

  /// 提交输入舱当前文本与多模态附件（自动识别斜杠命令、运行态意图与断线幂等跟踪）。
  ///
  /// 返回 `true` 表示请求已被受理（或已入队），输入舱可清空文本；返回 `false` 表示发送失败需保留输入文本。
  Future<bool> submitComposerTurn(String rawText) async {
    final trimmed = rawText.trim();
    final draftAttachments = state.attachments;
    if (trimmed.isEmpty && draftAttachments.isEmpty) {
      return false;
    }

    final wsNotifier = ref.read(mobileWorkspaceProvider.notifier);
    var wsState = ref.read(mobileWorkspaceProvider);
    var repo = _resolveSessionRepo();
    if (repo == null) {
      state = state.copyWith(feedbackMessage: '尚未连接远端电脑，无法发送消息。');
      return false;
    }

    var targetSessionId = wsState.activeSessionId;
    if (targetSessionId.isEmpty || targetSessionId == 'new') {
      final createdId = await wsNotifier.createNewSession();
      if (!ref.mounted || createdId == null) {
        return false;
      }
      targetSessionId = createdId;
      wsState = ref.read(mobileWorkspaceProvider);
      repo = _resolveSessionRepo();
      if (repo == null) {
        return false;
      }
    }

    // 1. 纯文本行首 `/redo` 快捷触发服务端 RedoSession，其余匹配已知斜杠命令走 `SlashCommand`。
    if (draftAttachments.isEmpty && trimmed.startsWith('/')) {
      final parts = trimmed
          .substring(1)
          .split(RegExp(r'\s+'))
          .where((s) => s.isNotEmpty)
          .toList(growable: false);
      if (parts.isNotEmpty) {
        final cmdName = parts.first.toLowerCase();
        if (cmdName == 'redo') {
          await wsNotifier.redoLastRollback();
          return true;
        }
        final matchedSlash = state.availableSlashCommands
            .where((c) => c.cleanName.toLowerCase() == cmdName)
            .firstOrNull;
        if (matchedSlash != null) {
          if (!matchedSlash.available) {
            state = state.copyWith(
              feedbackMessage: matchedSlash.unavailableReason.isNotEmpty
                  ? matchedSlash.unavailableReason
                  : '当前状态下暂不可执行 /${matchedSlash.cleanName}。',
            );
            return false;
          }
          state = state.copyWith(
            isSubmitting: true,
            clearActiveTrigger: true,
            clearFeedbackMessage: true,
          );
          try {
            final resp = await repo.sendSlashCommand(
              sessionId: targetSessionId,
              clientCmdId: 'slash-${DateTime.now().microsecondsSinceEpoch}',
              name: matchedSlash.cleanName,
              args: parts.skip(1).toList(growable: false),
              rawInput: trimmed,
              expectedSegmentId: wsNotifier.resolveExpectedSegmentId(
                targetSessionId,
              ),
            );
            if (!ref.mounted) {
              return false;
            }
            if (resp.status ==
                commonv1.CommandAckStatus.COMMAND_ACK_STATUS_REJECTED) {
              state = state.copyWith(
                isSubmitting: false,
                feedbackMessage: _formatRejectedAck('执行指令', resp.message),
              );
              return false;
            }
            state = state.copyWith(isSubmitting: false);
            return true;
          } catch (e) {
            if (ref.mounted) {
              state = state.copyWith(
                isSubmitting: false,
                feedbackMessage: _formatCaughtError('执行指令', e),
              );
            }
            return false;
          }
        }
      }
    }

    // 2. 提取正文中实际仍保留的 `@path` 引用并结合草稿附件组装 `DeliverTurnCommand`。
    final activeMentions = <String>{
      for (final m in state.mentionedPaths)
        if (trimmed.contains('@$m')) m,
      for (final match in RegExp(r'(?:^|\s)@([^\s@]+)').allMatches(trimmed))
        if ((match.group(1) ?? '').isNotEmpty) match.group(1)!,
    }.toList(growable: false);

    final effectiveIntent = wsState.activeTurnRunning
        ? state.runningIntent
        : MobileDeliveryIntent.auto;
    final expectedSegId = wsState.activeSegmentId > 0
        ? wsState.activeSegmentId
        : wsNotifier.resolveExpectedSegmentId(targetSessionId);
    final cmdId = 'mob-${DateTime.now().microsecondsSinceEpoch}';
    final record = InFlightCommandRecord(
      clientCmdId: cmdId,
      sessionId: targetSessionId,
      prompt: trimmed,
      mentions: activeMentions,
      attachments: draftAttachments,
      intent: effectiveIntent,
      expectedSegmentId: expectedSegId,
    );

    state = state.copyWith(
      isSubmitting: true,
      attachments: const <ComposerAttachmentDraft>[],
      mentionedPaths: const <String>[],
      clearActiveTrigger: true,
      clearFeedbackMessage: true,
      inFlightCommands: <String, InFlightCommandRecord>{
        ...state.inFlightCommands,
        cmdId: record,
      },
    );

    try {
      final ack = await repo.deliverTurn(
        sessionId: targetSessionId,
        clientCmdId: cmdId,
        prompt: trimmed,
        intent: effectiveIntent,
        mentions: activeMentions,
        attachments: draftAttachments,
        expectedSegmentId: expectedSegId,
      );
      if (!ref.mounted) {
        return true;
      }
      final nextInFlight = Map<String, InFlightCommandRecord>.from(
        state.inFlightCommands,
      )..remove(cmdId);

      if (ack.status == commonv1.CommandAckStatus.COMMAND_ACK_STATUS_REJECTED ||
          ack.operationState ==
              sessionv1
                  .CommandOperationState
                  .COMMAND_OPERATION_STATE_REJECTED ||
          ack.operationState ==
              sessionv1.CommandOperationState.COMMAND_OPERATION_STATE_FAILED) {
        state = state.copyWith(
          isSubmitting: false,
          attachments: draftAttachments,
          mentionedPaths: activeMentions,
          inFlightCommands: nextInFlight,
          feedbackMessage: _formatRejectedAck('发送消息', ack.message),
        );
        return false;
      }

      if (ack.deliveryId.isNotEmpty && draftAttachments.isNotEmpty) {
        _localAttachmentsByDeliveryId[ack.deliveryId] = draftAttachments;
      }
      state = state.copyWith(
        isSubmitting: false,
        inFlightCommands: nextInFlight,
      );
      return true;
    } on grpc.GrpcError catch (err) {
      if (!ref.mounted) {
        return false;
      }
      final isUncertainTransport =
          err.code == grpc.StatusCode.unavailable ||
          err.code == grpc.StatusCode.deadlineExceeded ||
          err.code == grpc.StatusCode.unknown;
      if (isUncertainTransport) {
        // 弱网结果未知：保留原 `clientCmdId` 待重连后 `GetSessionCommandResult` 幂等核验，不盲删亦不换 ID 盲重发。
        final uncertainMap = <String, InFlightCommandRecord>{
          ...state.inFlightCommands,
          cmdId: record.markUncertain(),
        };
        state = state.copyWith(
          isSubmitting: false,
          inFlightCommands: uncertainMap,
          feedbackMessage: '网络波动，重连后将自动核对本条消息发送结果。',
        );
        return true;
      }
      final nextInFlight = Map<String, InFlightCommandRecord>.from(
        state.inFlightCommands,
      )..remove(cmdId);
      state = state.copyWith(
        isSubmitting: false,
        attachments: draftAttachments,
        mentionedPaths: activeMentions,
        inFlightCommands: nextInFlight,
        feedbackMessage: _formatCaughtError('发送消息', err),
      );
      return false;
    } catch (e) {
      if (!ref.mounted) {
        return false;
      }
      final nextInFlight = Map<String, InFlightCommandRecord>.from(
        state.inFlightCommands,
      )..remove(cmdId);
      state = state.copyWith(
        isSubmitting: false,
        attachments: draftAttachments,
        mentionedPaths: activeMentions,
        inFlightCommands: nextInFlight,
        feedbackMessage: _formatCaughtError('发送消息', e),
      );
      return false;
    }
  }

  /// 重连成功后对所有处于未知状态的 `clientCmdId` 执行 `GetSessionCommandResult` 权威对账。
  Future<void> reconcileUncertainCommands() async {
    final repo = _resolveSessionRepo();
    if (repo == null || state.inFlightCommands.isEmpty) {
      return;
    }
    final wsNotifier = ref.read(mobileWorkspaceProvider.notifier);
    final entriesSnapshot = state.inFlightCommands.entries.toList(
      growable: false,
    );
    final remaining = Map<String, InFlightCommandRecord>.from(
      state.inFlightCommands,
    );
    final restoredPrompts = <String>[];
    var restoredAttachments = <ComposerAttachmentDraft>[];
    String? banner;

    for (final entry in entriesSnapshot) {
      final rec = entry.value;
      if (!rec.uncertainAfterTransportError) {
        continue;
      }
      try {
        final res = await repo.getSessionCommandResult(
          sessionId: rec.sessionId,
          clientCmdId: rec.clientCmdId,
        );
        if (!ref.mounted) {
          return;
        }
        final outcome = DeliveryQueueReducer.evaluateCommandResult(
          found: res.found,
          ackRejected:
              res.status ==
              commonv1.CommandAckStatus.COMMAND_ACK_STATUS_REJECTED,
          operationState: GrpcSessionRepository.mapCommandOpState(
            res.operationState,
          ),
        );
        switch (outcome) {
          case CommandReconcileOutcome.acceptedOrCompleted:
            remaining.remove(rec.clientCmdId);
            if (res.deliveryId.isNotEmpty && rec.attachments.isNotEmpty) {
              _localAttachmentsByDeliveryId[res.deliveryId] = rec.attachments;
            }
          case CommandReconcileOutcome.stillRunning:
            break;
          case CommandReconcileOutcome.failedOrRejected:
            remaining.remove(rec.clientCmdId);
            if (rec.prompt.isNotEmpty) {
              restoredPrompts.add(rec.prompt);
            }
            restoredAttachments = <ComposerAttachmentDraft>[
              ...restoredAttachments,
              ...rec.attachments,
            ];
            final detail = res.message.trim().isNotEmpty
                ? _formatRejectedAck('上次发送消息', res.message)
                : '上次发送执行未完成';
            banner = '$detail，已为您恢复输入草稿。';
          case CommandReconcileOutcome.notFound:
            // 服务端确实未收到，复用同一个 `clientCmdId` 与锁定运行段序号安全补发一次。
            final resolvedSeg = wsNotifier.resolveExpectedSegmentId(
              rec.sessionId,
            );
            final effectiveSeg = resolvedSeg > 0
                ? resolvedSeg
                : rec.expectedSegmentId;
            try {
              final ack = await repo.deliverTurn(
                sessionId: rec.sessionId,
                clientCmdId: rec.clientCmdId,
                prompt: rec.prompt,
                intent: rec.intent,
                mentions: rec.mentions,
                attachments: rec.attachments,
                expectedSegmentId: effectiveSeg,
              );
              if (!ref.mounted) {
                return;
              }
              remaining.remove(rec.clientCmdId);
              final replayRejectedOrFailed =
                  ack.status ==
                      commonv1.CommandAckStatus.COMMAND_ACK_STATUS_REJECTED ||
                  ack.operationState ==
                      sessionv1
                          .CommandOperationState
                          .COMMAND_OPERATION_STATE_REJECTED ||
                  ack.operationState ==
                      sessionv1
                          .CommandOperationState
                          .COMMAND_OPERATION_STATE_FAILED;
              if (replayRejectedOrFailed) {
                if (rec.prompt.isNotEmpty) {
                  restoredPrompts.add(rec.prompt);
                }
                restoredAttachments = <ComposerAttachmentDraft>[
                  ...restoredAttachments,
                  ...rec.attachments,
                ];
                final detail = ack.message.trim().isNotEmpty
                    ? _formatRejectedAck('重连补发消息', ack.message)
                    : '重连后补发未能受理';
                banner = '$detail，已为您恢复草稿。';
              } else if (ack.deliveryId.isNotEmpty &&
                  rec.attachments.isNotEmpty) {
                _localAttachmentsByDeliveryId[ack.deliveryId] = rec.attachments;
              }
            } on grpc.GrpcError catch (err) {
              if (!ref.mounted) {
                return;
              }
              final stillUncertain =
                  err.code == grpc.StatusCode.unavailable ||
                  err.code == grpc.StatusCode.deadlineExceeded ||
                  err.code == grpc.StatusCode.unknown;
              if (!stillUncertain) {
                remaining.remove(rec.clientCmdId);
                if (rec.prompt.isNotEmpty) {
                  restoredPrompts.add(rec.prompt);
                }
                restoredAttachments = <ComposerAttachmentDraft>[
                  ...restoredAttachments,
                  ...rec.attachments,
                ];
                banner = '${_formatCaughtError('重连补发消息', err)}，已为您恢复草稿。';
              }
            } catch (err) {
              if (!ref.mounted) {
                return;
              }
              remaining.remove(rec.clientCmdId);
              if (rec.prompt.isNotEmpty) {
                restoredPrompts.add(rec.prompt);
              }
              restoredAttachments = <ComposerAttachmentDraft>[
                ...restoredAttachments,
                ...rec.attachments,
              ];
              banner = '${_formatCaughtError('重连补发消息', err)}，已为您恢复草稿。';
            }
        }
      } catch (_) {}
    }

    if (!ref.mounted) {
      return;
    }
    final combinedPrompt = restoredPrompts.isEmpty
        ? null
        : restoredPrompts.join('\n');
    if (combinedPrompt != null || restoredAttachments.isNotEmpty) {
      wsNotifier.injectRestoredComposerDraft(
        prompt: combinedPrompt,
        attachments: restoredAttachments,
      );
      restoreAttachments(restoredAttachments);
    }
    state = state.copyWith(
      inFlightCommands: remaining,
      feedbackMessage: banner ?? state.feedbackMessage,
    );
  }

  // ==============================
  // 双车道队列管理（携带 expectedQueueRevision CAS 保护）
  // ==============================

  /// 切换全队列暂停派发 / 恢复派发。
  Future<void> toggleQueuePaused() async {
    final nextPause = !state.deliveryQueue.paused;
    await _runQueueMutation(
      (repo, sid, rev, seg) => repo.manageDelivery(
        sessionId: sid,
        clientCmdId: 'qpause-${DateTime.now().microsecondsSinceEpoch}',
        pauseQueue: nextPause,
        resumeQueue: !nextPause,
        expectedQueueRevision: rev,
        expectedSegmentId: seg,
      ),
    );
  }

  /// 撤回单条宿主托管待发消息，并将文本与 `restored_attachments`（或本地缓存附件）回填至输入舱。
  Future<void> withdrawQueuedDelivery(MobileQueuedDelivery item) async {
    final deliveryId = item.deliveryId;
    if (deliveryId == null || deliveryId.isEmpty) {
      return;
    }
    final localCached =
        _localAttachmentsByDeliveryId[deliveryId] ??
        const <ComposerAttachmentDraft>[];
    final resp = await _runQueueMutation(
      (repo, sid, rev, seg) => repo.manageDelivery(
        sessionId: sid,
        clientCmdId: 'qwd-${DateTime.now().microsecondsSinceEpoch}',
        withdrawDeliveryId: deliveryId,
        expectedQueueRevision: rev,
        expectedSegmentId: seg,
      ),
    );
    if (!ref.mounted || resp == null) {
      return;
    }
    _localAttachmentsByDeliveryId.remove(deliveryId);
    var seq = DateTime.now().microsecondsSinceEpoch;
    final restoredFromWire = resp.restoredAttachments
        .map(
          (a) => GrpcSessionRepository.mapRestoredTurnAttachment(
            a,
            id: 'restored-${seq++}',
          ),
        )
        .toList(growable: false);
    final effectiveAttachments = restoredFromWire.isNotEmpty
        ? restoredFromWire
        : localCached;
    restoreAttachments(effectiveAttachments);
    ref
        .read(mobileWorkspaceProvider.notifier)
        .injectRestoredComposerDraft(
          prompt: item.prompt,
          attachments: effectiveAttachments,
        );
  }

  /// 将排队消息移至跟进队列队首（`promote_delivery_id`）。
  Future<void> promoteQueuedDelivery(String deliveryId) async {
    if (deliveryId.trim().isEmpty) {
      return;
    }
    await _runQueueMutation(
      (repo, sid, rev, seg) => repo.manageDelivery(
        sessionId: sid,
        clientCmdId: 'qprom-${DateTime.now().microsecondsSinceEpoch}',
        promoteDeliveryId: deliveryId,
        expectedQueueRevision: rev,
        expectedSegmentId: seg,
      ),
    );
  }

  /// 将排队消息升级为当前回合立即插队（`insert_now_delivery_id`）。
  Future<void> insertQueuedDeliveryNow(String deliveryId) async {
    if (deliveryId.trim().isEmpty) {
      return;
    }
    await _runQueueMutation(
      (repo, sid, rev, seg) => repo.manageDelivery(
        sessionId: sid,
        clientCmdId: 'qins-${DateTime.now().microsecondsSinceEpoch}',
        insertNowDeliveryId: deliveryId,
        expectedQueueRevision: rev,
        expectedSegmentId: seg,
      ),
    );
  }

  /// 立即调度指定排队消息（`dispatch_now_delivery_id`）。
  Future<void> dispatchQueuedDeliveryNow(String deliveryId) async {
    if (deliveryId.trim().isEmpty) {
      return;
    }
    await _runQueueMutation(
      (repo, sid, rev, seg) => repo.manageDelivery(
        sessionId: sid,
        clientCmdId: 'qdisp-${DateTime.now().microsecondsSinceEpoch}',
        dispatchNowDeliveryId: deliveryId,
        expectedQueueRevision: rev,
        expectedSegmentId: seg,
      ),
    );
  }

  /// 确认已知悉队列投递异常项（`acknowledge_delivery_id`）。
  Future<void> acknowledgeDeliveryIssue(String deliveryId) async {
    if (deliveryId.trim().isEmpty) {
      return;
    }
    await _runQueueMutation(
      (repo, sid, rev, seg) => repo.manageDelivery(
        sessionId: sid,
        clientCmdId: 'qack-${DateTime.now().microsecondsSinceEpoch}',
        acknowledgeDeliveryId: deliveryId,
        expectedQueueRevision: rev,
        expectedSegmentId: seg,
      ),
    );
  }

  /// 一键清空全部待发队列，并将服务端返还的附件与被清空文本合并回输入舱。
  Future<void> clearDeliveryQueue() async {
    final repo = _resolveSessionRepo();
    final wsState = ref.read(mobileWorkspaceProvider);
    final sid = wsState.activeSessionId;
    if (repo == null || sid.isEmpty) {
      return;
    }
    state = state.copyWith(isQueueMutating: true);
    try {
      final wsNotifier = ref.read(mobileWorkspaceProvider.notifier);
      final resp = await repo.clearQueue(
        sessionId: sid,
        clientCmdId: 'qclr-${DateTime.now().microsecondsSinceEpoch}',
        expectedSegmentId: wsNotifier.resolveExpectedSegmentId(sid),
      );
      if (!ref.mounted) {
        return;
      }
      if (resp.status ==
          commonv1.CommandAckStatus.COMMAND_ACK_STATUS_REJECTED) {
        state = state.copyWith(
          isQueueMutating: false,
          feedbackMessage: _formatRejectedAck('清空待发队列', resp.message),
        );
        return;
      }
      _localAttachmentsByDeliveryId.clear();
      var seq = DateTime.now().microsecondsSinceEpoch;
      final restoredAtt = resp.restoredAttachments
          .map(
            (a) => GrpcSessionRepository.mapRestoredTurnAttachment(
              a,
              id: 'restored-${seq++}',
            ),
          )
          .toList(growable: false);
      restoreAttachments(restoredAtt);
      final combinedPrompts = <String>[
        ...resp.clearedSteering,
        ...resp.clearedFollowUp,
      ].where((s) => s.trim().isNotEmpty).join('\n');
      if (combinedPrompts.isNotEmpty) {
        wsNotifier.injectRestoredComposerDraft(
          prompt: combinedPrompts,
          attachments: restoredAtt,
        );
      }
      state = state.copyWith(
        isQueueMutating: false,
        deliveryQueue: const DeliveryQueueSnapshot(),
      );
    } catch (e) {
      if (ref.mounted) {
        state = state.copyWith(
          isQueueMutating: false,
          feedbackMessage: _formatCaughtError('清空待发队列', e),
        );
      }
    }
  }

  // ==============================
  // CreateSessionStream 流式建会与未登录认证引导
  // ==============================

  /// 关闭建会未登录引擎引导提示（保留输入草稿）。
  void dismissBootstrapAuthPrompt() {
    state = state.copyWith(
      clearBootstrapAuthPrompt: true,
      bootstrapSteps: const <MobileBootstrapStep>[],
      isBootstrappingSession: false,
    );
  }

  /// 通过 `SessionService.CreateSessionStream` 流式建立新会话并实时汇报自然中文准备进度。
  ///
  /// 仅当收到 `ready.session` 时才确认建会成功并切换进入；遇到 `auth_required` 时原地保留用户草稿与附件；
  /// 若远端旧版 Daemon 返回 `UNIMPLEMENTED` 则透明回退至 Unary `createNewSession`。
  Future<String?> startStreamCreateSession({
    String? workspaceRoot,
    String title = '',
    commonv1.HarnessKind? harnessKind,
    String providerId = '',
    String modelId = '',
    List<String> repoIds = const <String>[],
    List<String> enabledSkills = const <String>[],
  }) async {
    final repo = _resolveSessionRepo();
    final wsNotifier = ref.read(mobileWorkspaceProvider.notifier);
    final wsState = ref.read(mobileWorkspaceProvider);
    if (repo == null) {
      state = state.copyWith(feedbackMessage: '请先连接一台在线电脑后再新建对话。');
      return null;
    }

    final root = (workspaceRoot ?? wsState.activeWorkspaceRoot).trim();
    if (root.isEmpty && repoIds.isEmpty && wsState.projects.isEmpty) {
      state = state.copyWith(
        feedbackMessage: '远端电脑暂无可用工作区，请先在桌面端登记一个项目目录。',
      );
      return null;
    }

    final req = sessionv1.CreateSessionRequest(
      workspaceRoot: root,
      title: title,
      providerId: providerId,
      modelId: modelId,
      repoIds: repoIds,
    );
    if (harnessKind != null) {
      req.harnessKind = harnessKind;
    }

    state = state.copyWith(
      isBootstrappingSession: true,
      bootstrapSteps: const <MobileBootstrapStep>[],
      clearBootstrapAuthPrompt: true,
      clearFeedbackMessage: true,
    );

    try {
      sessionv1.SessionSummary? readySession;
      await for (final frame in repo.createSessionStream(req)) {
        if (!ref.mounted) {
          return null;
        }
        switch (frame.whichEvent()) {
          case sessionv1.CreateSessionStreamFrame_Event.step:
            final s = frame.step;
            final stepState = switch (s.status) {
              sessionv1.BootstrapStepStatus.BOOTSTRAP_STEP_STATUS_COMPLETED =>
                MobileBootstrapStepState.completed,
              sessionv1.BootstrapStepStatus.BOOTSTRAP_STEP_STATUS_SKIPPED =>
                MobileBootstrapStepState.skipped,
              sessionv1.BootstrapStepStatus.BOOTSTRAP_STEP_STATUS_FAILED =>
                MobileBootstrapStepState.failed,
              sessionv1.BootstrapStepStatus.BOOTSTRAP_STEP_STATUS_RUNNING ||
              sessionv1.BootstrapStepStatus.BOOTSTRAP_STEP_STATUS_UNSPECIFIED ||
              _ => MobileBootstrapStepState.running,
            };
            final mappedStep = MobileBootstrapStep(
              phase: s.phase,
              displayLabel: formatBootstrapPhaseCopy(s.phase),
              state: stepState,
              detail: s.detail,
              durationMs: s.durationMs.toInt(),
              errorMessage: s.errorMessage,
            );
            final nextSteps = List<MobileBootstrapStep>.from(
              state.bootstrapSteps,
            );
            final existingIdx = nextSteps.indexWhere(
              (it) => it.phase == s.phase,
            );
            if (existingIdx >= 0) {
              nextSteps[existingIdx] = mappedStep;
            } else {
              nextSteps.add(mappedStep);
            }
            state = state.copyWith(
              bootstrapSteps: List<MobileBootstrapStep>.unmodifiable(nextSteps),
            );
          case sessionv1.CreateSessionStreamFrame_Event.authRequired:
            final ar = frame.authRequired;
            final methods = ar.authMethods
                .map((m) => m.name.isNotEmpty ? m.name : m.id)
                .where((s) => s.trim().isNotEmpty)
                .toList(growable: false);
            state = state.copyWith(
              isBootstrappingSession: false,
              bootstrapAuthPrompt: MobileBootstrapAuthPrompt(
                providerId: ar.providerId,
                providerName: ar.providerName.isNotEmpty
                    ? ar.providerName
                    : ar.providerId,
                reason: ar.reason.isNotEmpty
                    ? ar.reason
                    : '该智能体引擎尚未完成账号登录，请先完成授权后再试。',
                authUrl: ar.authUrl,
                accountId: ar.accountId,
                accountLabel: ar.accountLabel,
                methodLabels: methods,
              ),
            );
            return null;
          case sessionv1.CreateSessionStreamFrame_Event.ready:
            if (frame.ready.hasSession()) {
              readySession = frame.ready.session;
            }
          case sessionv1.CreateSessionStreamFrame_Event.notSet:
            break;
        }
      }

      if (!ref.mounted) {
        return null;
      }
      if (readySession == null) {
        state = state.copyWith(
          isBootstrappingSession: false,
          feedbackMessage: '未能完成新对话环境初始化，请稍后重试。',
        );
        return null;
      }

      final sid = await wsNotifier.adoptStreamCreatedSession(
        readySession,
        enabledSkills: enabledSkills,
      );
      if (ref.mounted) {
        state = state.copyWith(
          isBootstrappingSession: false,
          bootstrapSteps: const <MobileBootstrapStep>[],
        );
      }
      return sid;
    } on grpc.GrpcError catch (err) {
      if (!ref.mounted) {
        return null;
      }
      if (err.code == grpc.StatusCode.unimplemented) {
        state = state.copyWith(
          isBootstrappingSession: false,
          bootstrapSteps: const <MobileBootstrapStep>[],
        );
        return wsNotifier.createNewSession(
          workspaceRoot: root,
          title: title,
          harnessKind: harnessKind,
          modelId: modelId,
          enabledSkills: enabledSkills,
        );
      }
      state = state.copyWith(
        isBootstrappingSession: false,
        feedbackMessage: _formatCaughtError('新建对话', err),
      );
      return null;
    } catch (e) {
      if (ref.mounted) {
        state = state.copyWith(
          isBootstrappingSession: false,
          feedbackMessage: _formatCaughtError('新建对话', e),
        );
      }
      return null;
    }
  }

  // ==============================
  // 私有流帧同步、防抖查询与 CAS 冲突恢复辅助
  // ==============================

  void _applyHydratedSnapshot(
    String sessionId,
    HydratedSessionSnapshot snapshot,
  ) {
    if (!ref.mounted) {
      return;
    }
    final activeSid = ref.read(mobileWorkspaceProvider).activeSessionId;
    if (activeSid.isNotEmpty && sessionId != activeSid) {
      return;
    }
    final prevSid = state.activeSessionId;
    final switchedFromNonEmpty = prevSid.isNotEmpty && prevSid != sessionId;
    state = state.copyWith(
      activeSessionId: sessionId,
      attachments: switchedFromNonEmpty
          ? const <ComposerAttachmentDraft>[]
          : state.attachments,
      mentionedPaths: switchedFromNonEmpty
          ? const <String>[]
          : state.mentionedPaths,
      clearActiveTrigger: switchedFromNonEmpty,
      deliveryQueue: snapshot.deliveryQueue,
      availableSlashCommands: snapshot.availableCommands,
      inFlightCommands: state.inFlightCommands,
    );
  }

  void _applySessionFrame(
    String sessionId,
    sessionv1.SessionServerFrame frame,
  ) {
    if (!ref.mounted) {
      return;
    }
    switch (frame.whichEvent()) {
      case sessionv1.SessionServerFrame_Event.watchAttached:
        final att = frame.watchAttached;
        final nextQueue = att.hasDeliveryQueue()
            ? GrpcSessionRepository.mapQueueUpdated(
                att.deliveryQueue,
                previousIssues: state.deliveryQueue.issues,
                localAttachmentsByDeliveryId: _localAttachmentsByDeliveryId,
              )
            : (att.hasRuntimeState() && att.runtimeState.hasQueue()
                  ? GrpcSessionRepository.mapQueueUpdated(
                      att.runtimeState.queue,
                      previousIssues: state.deliveryQueue.issues,
                      localAttachmentsByDeliveryId:
                          _localAttachmentsByDeliveryId,
                    )
                  : state.deliveryQueue);
        final cmds = att.availableCommands.isNotEmpty
            ? att.availableCommands
                  .map(GrpcSessionRepository.mapSlashCommandInfo)
                  .toList(growable: false)
            : state.availableSlashCommands;
        state = state.copyWith(
          activeSessionId: sessionId,
          deliveryQueue: nextQueue,
          availableSlashCommands: cmds,
        );
      case sessionv1.SessionServerFrame_Event.queueUpdated:
        state = state.copyWith(
          deliveryQueue: GrpcSessionRepository.mapQueueUpdated(
            frame.queueUpdated,
            previousIssues: state.deliveryQueue.issues,
            localAttachmentsByDeliveryId: _localAttachmentsByDeliveryId,
          ),
        );
      case sessionv1.SessionServerFrame_Event.runtimeStateChanged:
        final rt = frame.runtimeStateChanged.runtimeState;
        if (rt.hasQueue()) {
          state = state.copyWith(
            deliveryQueue: GrpcSessionRepository.mapQueueUpdated(
              rt.queue,
              previousIssues: state.deliveryQueue.issues,
              localAttachmentsByDeliveryId: _localAttachmentsByDeliveryId,
            ),
          );
        }
      case sessionv1.SessionServerFrame_Event.availableCommandsUpdated:
        state = state.copyWith(
          availableSlashCommands: frame.availableCommandsUpdated.commands
              .map(GrpcSessionRepository.mapSlashCommandInfo)
              .toList(growable: false),
        );
      case sessionv1.SessionServerFrame_Event.userTurnCommitted:
        for (final id in frame.userTurnCommitted.sourceDeliveryIds) {
          _localAttachmentsByDeliveryId.remove(id);
        }
        final cmdId = frame.userTurnCommitted.clientCmdId;
        if (cmdId.isNotEmpty && state.inFlightCommands.containsKey(cmdId)) {
          final next = Map<String, InFlightCommandRecord>.from(
            state.inFlightCommands,
          )..remove(cmdId);
          state = state.copyWith(inFlightCommands: next);
        }
      default:
        break;
    }
  }

  Future<void> _queryWorkspaceMentions(
    String query,
    int queryGen, {
    String? workspaceRootOverride,
  }) async {
    final wsRepo = _resolveWorkspaceRepo();
    final overrideRoot = workspaceRootOverride?.trim() ?? '';
    final root = overrideRoot.isNotEmpty
        ? overrideRoot
        : ref.read(mobileWorkspaceProvider).activeWorkspaceRoot.trim();
    if (wsRepo == null || root.isEmpty) {
      if (ref.mounted && queryGen == _mentionQueryGen) {
        state = state.copyWith(
          mentionCandidates: const <ComposerFileMention>[],
          isLoadingCandidates: false,
        );
      }
      return;
    }
    try {
      final list = await wsRepo.completeMention(
        workspaceRoot: root,
        query: query,
        limit: 16,
      );
      if (!ref.mounted || queryGen != _mentionQueryGen) {
        return;
      }
      state = state.copyWith(
        mentionCandidates: list,
        isLoadingCandidates: false,
      );
    } catch (_) {
      if (ref.mounted && queryGen == _mentionQueryGen) {
        state = state.copyWith(
          mentionCandidates: const <ComposerFileMention>[],
          isLoadingCandidates: false,
        );
      }
    }
  }

  Future<sessionv1.SendSessionCommandResponse?> _runQueueMutation(
    Future<sessionv1.SendSessionCommandResponse> Function(
      GrpcSessionRepository repo,
      String sessionId,
      int? expectedRevision,
      int expectedSegmentId,
    )
    action,
  ) async {
    final repo = _resolveSessionRepo();
    final wsState = ref.read(mobileWorkspaceProvider);
    final sid = wsState.activeSessionId;
    if (repo == null || sid.isEmpty) {
      return null;
    }
    final rev = state.deliveryQueue.queueRevision > 0
        ? state.deliveryQueue.queueRevision
        : null;
    final expectedSeg = wsState.activeSegmentId > 0
        ? wsState.activeSegmentId
        : ref
              .read(mobileWorkspaceProvider.notifier)
              .resolveExpectedSegmentId(sid);
    state = state.copyWith(isQueueMutating: true);
    try {
      final resp = await action(repo, sid, rev, expectedSeg);
      if (!ref.mounted) {
        return null;
      }
      if (resp.status ==
          commonv1.CommandAckStatus.COMMAND_ACK_STATUS_REJECTED) {
        state = state.copyWith(
          isQueueMutating: false,
          feedbackMessage: _formatRejectedAck('调整待发队列', resp.message),
        );
        return null;
      }
      state = state.copyWith(isQueueMutating: false);
      return resp;
    } on grpc.GrpcError catch (err) {
      if (!ref.mounted) {
        return null;
      }
      state = state.copyWith(isQueueMutating: false);
      if (err.code == grpc.StatusCode.failedPrecondition) {
        // 另一台设备并发修改了队列触发 CAS 冲突：刷新权威会话快照，不以过期排序强行覆盖。
        state = state.copyWith(
          feedbackMessage: '其他终端刚刚更新了待发队列，正在为您刷新最新顺序。',
        );
        unawaited(ref.read(mobileWorkspaceProvider.notifier).selectSession(sid));
        return null;
      }
      state = state.copyWith(
        feedbackMessage: _formatCaughtError('调整待发队列', err),
      );
      return null;
    } catch (e) {
      if (ref.mounted) {
        state = state.copyWith(
          isQueueMutating: false,
          feedbackMessage: _formatCaughtError('调整待发队列', e),
        );
      }
      return null;
    }
  }

  String _formatRejectedAck(String actionLabel, String rawMessage) {
    final trimmed = rawMessage.trim();
    if (trimmed.isEmpty) {
      return '远端电脑未能受理「$actionLabel」，请稍后重试。';
    }
    if (RegExp(r'[\u4e00-\u9fff]').hasMatch(trimmed) &&
        !trimmed.toLowerCase().startsWith('grpc error')) {
      return trimmed;
    }
    return formatActionFailureForUser(actionLabel, rawMessage: trimmed);
  }

  String _formatCaughtError(String actionLabel, Object error) {
    if (error is VerdorError) {
      return error.userMessage;
    }
    if (error is grpc.GrpcError) {
      return formatActionFailureForUser(
        actionLabel,
        grpcStatusCode: error.code,
        rawMessage: error.message,
      );
    }
    return formatActionFailureForUser(
      actionLabel,
      rawMessage: error.toString(),
    );
  }

  GrpcSessionRepository? _resolveSessionRepo() =>
      ref.read(sessionRepositoryFactoryProvider)(ref);

  GrpcWorkspaceRepository? _resolveWorkspaceRepo() =>
      ref.read(workspaceRepositoryFactoryProvider)(ref);
}

/// 会话仓储工厂 Provider（默认取 `mobileWorkspaceProvider.notifier.activeSessionRepo`，支持测试无耦合覆写）。
final Provider<GrpcSessionRepository? Function(Ref ref)>
sessionRepositoryFactoryProvider =
    Provider<GrpcSessionRepository? Function(Ref ref)>(
      (_) =>
          (ref) => ref.read(mobileWorkspaceProvider.notifier).activeSessionRepo,
    );

/// 工作区仓储工厂 Provider（默认取 `mobileWorkspaceProvider.notifier.activeWorkspaceRepo`，支持测试无耦合覆写）。
final Provider<GrpcWorkspaceRepository? Function(Ref ref)>
workspaceRepositoryFactoryProvider =
    Provider<GrpcWorkspaceRepository? Function(Ref ref)>(
      (_) =>
          (ref) =>
              ref.read(mobileWorkspaceProvider.notifier).activeWorkspaceRepo,
    );

/// 媒体与文档采集端口 Provider（默认读取 `mobileRuntimeServicesProvider.mediaPicker`）。
final Provider<MediaPickerPort> mediaPickerPortProvider =
    Provider<MediaPickerPort>(
      (ref) => ref.watch(mobileRuntimeServicesProvider).mediaPicker,
    );

/// 会话输入舱与双车道队列状态切片 Provider。
final NotifierProvider<SessionDeliveryController, SessionDeliveryState>
sessionDeliveryProvider =
    NotifierProvider<SessionDeliveryController, SessionDeliveryState>(
      SessionDeliveryController.new,
    );
