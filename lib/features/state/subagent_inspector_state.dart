/// 外部子代理独立轨迹抽屉与 `SubSession` 托管接管/归还 Riverpod 状态切片。
///
/// 依据 `design/0038`、`design/0044`、`design/0096` 与 `spec/0007`：
/// - 单向订阅 [MobileWorkspaceNotifier] 的快照流、会话帧流与通知帧流，避免双向 `ref.read` 循环；
/// - 对 `GetSessionSnapshot`（含 `recent_events` 子代理帧）与 `WatchAttachedEvent` 执行对称水合，
///   实时归集非空 `subagent_id` 的文本/思考/工具增量、`SubagentUpdatedEvent` 及 `SubagentMessageEvent`；
/// - 统一融合 `SessionSummary.control_mode`、`WatchAttachedEvent.control_mode`、
///   `SessionServerFrame.control_changed` 与 `SubSessionChangedNotice.control_mode`，
///   驱动 `AI_MANAGED ⇄ USER_TAKEN_OVER` 显式接管与交还指令。
library;

import 'dart:async';

import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:grpc/grpc.dart' as grpc;
import 'package:verdor_mobile/core/errors/verdor_error.dart';
import 'package:verdor_mobile/core/gen/verdor/core/v1/common.pbenum.dart'
    as commonv1;
import 'package:verdor_mobile/core/gen/verdor/core/v1/notice.pb.dart'
    as noticev1;
import 'package:verdor_mobile/core/gen/verdor/core/v1/session.pb.dart'
    as sessionv1;
import 'package:verdor_mobile/data/grpc_mobile_repositories.dart';
import 'package:verdor_mobile/data/native_tool_mapper.dart';
import 'package:verdor_mobile/domain/session/delivery_queue_models.dart';
import 'package:verdor_mobile/domain/session/subagent_models.dart';
import 'package:verdor_mobile/domain/timeline/native_tool_models.dart';
import 'package:verdor_mobile/features/state/session_delivery_state.dart';
import 'package:verdor_mobile/features/workspace_state.dart';

/// 子代理轨迹检视与 `SubSession` 控制权不可变状态。
class SubagentInspectorState {
  /// 构造子代理与子会话控制状态。
  const SubagentInspectorState({
    this.activeSessionId = '',
    this.threadsBySession =
        const <String, Map<String, SubagentThreadSnapshot>>{},
    this.controlBySession = const <String, SessionControlBannerState>{},
    this.inspectedSubagentId,
    this.isCancellingSubagent = false,
    this.isControlMutating = false,
    this.errorMessage,
  });

  /// 当前活跃会话 ID。
  final String activeSessionId;

  /// 按 `sessionId -> subagentId` 索引的子代理轨迹快照表。
  final Map<String, Map<String, SubagentThreadSnapshot>> threadsBySession;

  /// 按 `sessionId` 索引的 `SubSession` 控制权横幅状态表。
  final Map<String, SessionControlBannerState> controlBySession;

  /// 当前在半屏/全屏只读抽屉中打开检视的 `subagentId`（为空表示未展开抽屉）。
  final String? inspectedSubagentId;

  /// 是否正在请求停止指定子代理。
  final bool isCancellingSubagent;

  /// 是否正在提交接管或归还控制权指令。
  final bool isControlMutating;

  /// 可选可读中文错误反馈。
  final String? errorMessage;

  /// 当前活跃会话下的全部子代理列表（按更新时间降序）。
  List<SubagentThreadSnapshot> get activeSessionSubagents {
    final map = threadsBySession[activeSessionId];
    if (map == null || map.isEmpty) {
      return const <SubagentThreadSnapshot>[];
    }
    final list = map.values.toList()
      ..sort((a, b) => b.updatedUnixMs.compareTo(a.updatedUnixMs));
    return List<SubagentThreadSnapshot>.unmodifiable(list);
  }

  /// 当前正打开检视的子代理快照（未打开或不存在时为 `null`）。
  SubagentThreadSnapshot? get inspectedThread {
    final id = inspectedSubagentId;
    if (id == null || id.isEmpty) {
      return null;
    }
    return threadsBySession[activeSessionId]?[id];
  }

  /// 当前活跃会话的 `SubSession` 控制权横幅状态。
  SessionControlBannerState get activeControlBanner =>
      controlBySession[activeSessionId] ?? const SessionControlBannerState();

  /// 生成局部更新后的状态副本。
  SubagentInspectorState copyWith({
    String? activeSessionId,
    Map<String, Map<String, SubagentThreadSnapshot>>? threadsBySession,
    Map<String, SessionControlBannerState>? controlBySession,
    String? inspectedSubagentId,
    bool clearInspectedSubagent = false,
    bool? isCancellingSubagent,
    bool? isControlMutating,
    String? errorMessage,
    bool clearErrorMessage = false,
  }) {
    return SubagentInspectorState(
      activeSessionId: activeSessionId ?? this.activeSessionId,
      threadsBySession: threadsBySession ?? this.threadsBySession,
      controlBySession: controlBySession ?? this.controlBySession,
      inspectedSubagentId: clearInspectedSubagent
          ? null
          : (inspectedSubagentId ?? this.inspectedSubagentId),
      isCancellingSubagent: isCancellingSubagent ?? this.isCancellingSubagent,
      isControlMutating: isControlMutating ?? this.isControlMutating,
      errorMessage: clearErrorMessage
          ? null
          : (errorMessage ?? this.errorMessage),
    );
  }
}

/// 子代理独立轨迹与 `SubSession` 托管接管 Riverpod `Notifier` 控制器。
class SubagentInspectorController extends Notifier<SubagentInspectorState> {
  final Map<String, int> _lastSnapshotSeqBySession = <String, int>{};

  @override
  SubagentInspectorState build() {
    final notifier = ref.read(mobileWorkspaceProvider.notifier);
    final snapSub = notifier.sessionSnapshotsHydrated.listen((event) {
      _applyHydratedSnapshot(event.sessionId, event.snapshot);
    });
    final frameSub = notifier.sessionFrames.listen((event) {
      _applySessionFrame(event.sessionId, event.frame);
    });
    final noticeSub = notifier.noticeFrames.listen(_applyNoticeFrame);

    ref.onDispose(() {
      unawaited(snapSub.cancel());
      unawaited(frameSub.cancel());
      unawaited(noticeSub.cancel());
    });

    ref.listen<String>(
      mobileWorkspaceProvider.select((s) => s.activeSessionId),
      (prev, next) {
        if (prev != next) {
          final seed = next.isEmpty
              ? null
              : notifier.latestHydratedSnapshotFor(next);
          if (seed != null) {
            _applyHydratedSnapshot(next, seed, closeSheet: true);
          } else {
            state = state.copyWith(
              activeSessionId: next,
              clearInspectedSubagent: true,
              clearErrorMessage: true,
            );
          }
        }
      },
    );

    final initialSid = ref.read(mobileWorkspaceProvider).activeSessionId;
    final initialSeed = initialSid.isEmpty
        ? null
        : notifier.latestHydratedSnapshotFor(initialSid);
    if (initialSeed != null) {
      _lastSnapshotSeqBySession[initialSid] = initialSeed.latestSeq;
      return SubagentInspectorState(
        activeSessionId: initialSid,
        threadsBySession: <String, Map<String, SubagentThreadSnapshot>>{
          initialSid: initialSeed.subagentThreads,
        },
        controlBySession: <String, SessionControlBannerState>{
          initialSid: initialSeed.controlBanner,
        },
      );
    }
    return SubagentInspectorState(activeSessionId: initialSid);
  }

  // ==============================
  // 公开子代理检视抽屉与 SubSession 接管/归还动作
  // ==============================

  /// 打开指定 [subagentId] 的只读轨迹抽屉。
  void openSubagentInspector(String subagentId) {
    final trimmed = subagentId.trim();
    if (trimmed.isEmpty) {
      return;
    }
    state = state.copyWith(
      inspectedSubagentId: trimmed,
      clearErrorMessage: true,
    );
  }

  /// 关闭当前打开的子代理只读轨迹抽屉。
  void closeSubagentInspector() {
    state = state.copyWith(clearInspectedSubagent: true);
  }

  /// 发送 `CancelSubagentCommand` 请求停止指定运行中的外部子代理。
  Future<void> cancelSubagent(String subagentId) async {
    final repo = ref.read(sessionRepositoryFactoryProvider)(ref);
    final wsState = ref.read(mobileWorkspaceProvider);
    final wsNotifier = ref.read(mobileWorkspaceProvider.notifier);
    final sid = wsState.activeSessionId;
    final trimmed = subagentId.trim();
    if (repo == null || sid.isEmpty || trimmed.isEmpty) {
      return;
    }
    final expectedSeg = wsState.activeSegmentId > 0
        ? wsState.activeSegmentId
        : wsNotifier.resolveExpectedSegmentId(sid);
    state = state.copyWith(
      isCancellingSubagent: true,
      clearErrorMessage: true,
    );
    try {
      final resp = await repo.cancelSubagent(
        sessionId: sid,
        clientCmdId: 'csub-${DateTime.now().microsecondsSinceEpoch}',
        subagentId: trimmed,
        expectedSegmentId: expectedSeg,
      );
      if (!ref.mounted) {
        return;
      }
      if (resp.status ==
          commonv1.CommandAckStatus.COMMAND_ACK_STATUS_REJECTED) {
        state = state.copyWith(
          isCancellingSubagent: false,
          errorMessage: _formatRejectedAck('停止子代理', resp.message),
        );
        return;
      }
      final currentThreads =
          state.threadsBySession[sid] ??
          const <String, SubagentThreadSnapshot>{};
      final updatedThreads = SubagentThreadReducer.upsertMetadata(
        currentThreads,
        subagentId: trimmed,
        state: 'cancelled',
        canCancel: false,
      );
      state = state.copyWith(
        isCancellingSubagent: false,
        threadsBySession: <String, Map<String, SubagentThreadSnapshot>>{
          ...state.threadsBySession,
          sid: updatedThreads,
        },
      );
    } catch (e) {
      if (ref.mounted) {
        state = state.copyWith(
          isCancellingSubagent: false,
          errorMessage: _formatCaughtError('停止子代理', e),
        );
      }
    }
  }

  /// 临时人工接管当前 AI 托管的 `SubSession`（显式传入 [interruptActiveTurn] 与 [reason]）。
  Future<void> takeoverActiveSession({
    bool interruptActiveTurn = false,
    String reason = '',
  }) async {
    final repo = ref.read(sessionRepositoryFactoryProvider)(ref);
    final wsState = ref.read(mobileWorkspaceProvider);
    final wsNotifier = ref.read(mobileWorkspaceProvider.notifier);
    final sid = wsState.activeSessionId;
    if (repo == null || sid.isEmpty) {
      return;
    }
    final expectedSeg = wsState.activeSegmentId > 0
        ? wsState.activeSegmentId
        : wsNotifier.resolveExpectedSegmentId(sid);
    state = state.copyWith(isControlMutating: true, clearErrorMessage: true);
    try {
      final resp = await repo.takeoverSession(
        sessionId: sid,
        clientCmdId: 'take-${DateTime.now().microsecondsSinceEpoch}',
        interruptActiveTurn: interruptActiveTurn,
        reason: reason,
        expectedSegmentId: expectedSeg,
      );
      if (!ref.mounted) {
        return;
      }
      if (resp.status ==
          commonv1.CommandAckStatus.COMMAND_ACK_STATUS_REJECTED) {
        state = state.copyWith(
          isControlMutating: false,
          errorMessage: _formatRejectedAck('接管子对话', resp.message),
        );
        return;
      }
      final prevBanner =
          state.controlBySession[sid] ?? const SessionControlBannerState();
      state = state.copyWith(
        isControlMutating: false,
        controlBySession: <String, SessionControlBannerState>{
          ...state.controlBySession,
          sid: prevBanner.copyWith(
            mode: MobileSessionControlMode.userTakenOver,
          ),
        },
      );
    } catch (e) {
      if (ref.mounted) {
        state = state.copyWith(
          isControlMutating: false,
          errorMessage: _formatCaughtError('接管子对话', e),
        );
      }
    }
  }

  /// 将人工临时接管的 `SubSession` 控制权交还父会话 AI 继续托管。
  Future<void> releaseActiveSessionControl({
    bool interruptIfRunning = false,
    String handbackNote = '',
  }) async {
    final repo = ref.read(sessionRepositoryFactoryProvider)(ref);
    final wsState = ref.read(mobileWorkspaceProvider);
    final wsNotifier = ref.read(mobileWorkspaceProvider.notifier);
    final sid = wsState.activeSessionId;
    if (repo == null || sid.isEmpty) {
      return;
    }
    final expectedSeg = wsState.activeSegmentId > 0
        ? wsState.activeSegmentId
        : wsNotifier.resolveExpectedSegmentId(sid);
    state = state.copyWith(isControlMutating: true, clearErrorMessage: true);
    try {
      final resp = await repo.releaseSessionControl(
        sessionId: sid,
        clientCmdId: 'rel-${DateTime.now().microsecondsSinceEpoch}',
        interruptIfRunning: interruptIfRunning,
        handbackNote: handbackNote,
        expectedSegmentId: expectedSeg,
      );
      if (!ref.mounted) {
        return;
      }
      if (resp.status ==
          commonv1.CommandAckStatus.COMMAND_ACK_STATUS_REJECTED) {
        state = state.copyWith(
          isControlMutating: false,
          errorMessage: _formatRejectedAck('交还子对话控制权', resp.message),
        );
        return;
      }
      final prevBanner =
          state.controlBySession[sid] ?? const SessionControlBannerState();
      state = state.copyWith(
        isControlMutating: false,
        controlBySession: <String, SessionControlBannerState>{
          ...state.controlBySession,
          sid: prevBanner.copyWith(
            mode: MobileSessionControlMode.aiManaged,
            handbackSummary: handbackNote,
          ),
        },
      );
    } catch (e) {
      if (ref.mounted) {
        state = state.copyWith(
          isControlMutating: false,
          errorMessage: _formatCaughtError('交还子对话控制权', e),
        );
      }
    }
  }

  // ==============================
  // 私有快照水合、会话增量帧与全局通知归约
  // ==============================

  void _applyHydratedSnapshot(
    String sessionId,
    HydratedSessionSnapshot snapshot, {
    bool closeSheet = false,
  }) {
    if (!ref.mounted) {
      return;
    }
    final prevSnapSeq = _lastSnapshotSeqBySession[sessionId] ?? 0;
    _lastSnapshotSeqBySession[sessionId] = snapshot.latestSeq;
    final rolledBack = prevSnapSeq > 0 && snapshot.latestSeq < prevSnapSeq;

    final wsState = ref.read(mobileWorkspaceProvider);
    final sessionSummary = wsState.sessions
        .where((s) => s.sessionId == sessionId)
        .firstOrNull;
    final isSessionRunning = sessionId == wsState.activeSessionId
        ? (wsState.activeTurnRunning ||
              (sessionSummary?.isRunning ?? false) ||
              (sessionSummary?.isWaitingAsync ?? false))
        : ((sessionSummary?.isRunning ?? false) ||
              (sessionSummary?.isWaitingAsync ?? false));

    final prevThreads =
        state.threadsBySession[sessionId] ??
        const <String, SubagentThreadSnapshot>{};

    Map<String, SubagentThreadSnapshot> merged;
    if (rolledBack) {
      // 会话发生回退（latestSeq 回落）：直接以权威快照为准清理已回退轮次的幽灵子代理。
      merged = Map<String, SubagentThreadSnapshot>.from(
        snapshot.subagentThreads,
      );
    } else {
      merged = <String, SubagentThreadSnapshot>{
        for (final prev in prevThreads.entries)
          if (snapshot.subagentThreads.containsKey(prev.key) ||
              isSessionRunning)
            prev.key: prev.value,
      };
      for (final entry in snapshot.subagentThreads.entries) {
        final snap = entry.value;
        merged = Map<String, SubagentThreadSnapshot>.from(
          SubagentThreadReducer.upsertMetadata(
            merged,
            subagentId: snap.subagentId,
            parentSubagentId: snap.parentSubagentId,
            parentToolCallId: snap.parentToolCallId,
            title: snap.title,
            description: snap.description,
            state: snap.state,
            canCancel: snap.canCancel,
            modelLabel: snap.modelLabel,
            updatedUnixMs: snap.updatedUnixMs,
            seq: snap.lastAppliedSeq,
          ),
        );
        final existing = merged[snap.subagentId]!;
        merged[snap.subagentId] = existing.copyWith(
          thinkingPreview: snap.thinkingPreview.isNotEmpty
              ? snap.thinkingPreview
              : existing.thinkingPreview,
          items: snap.items.length >= existing.items.length
              ? snap.items
              : existing.items,
          messages: snap.messages.length >= existing.messages.length
              ? snap.messages
              : existing.messages,
        );
      }
    }

    final currentInspected = state.inspectedSubagentId;
    final shouldCloseSheet =
        closeSheet ||
        (currentInspected != null && !merged.containsKey(currentInspected));

    state = state.copyWith(
      activeSessionId: sessionId,
      clearInspectedSubagent: shouldCloseSheet,
      threadsBySession: <String, Map<String, SubagentThreadSnapshot>>{
        ...state.threadsBySession,
        sessionId: Map<String, SubagentThreadSnapshot>.unmodifiable(merged),
      },
      controlBySession: <String, SessionControlBannerState>{
        ...state.controlBySession,
        sessionId: snapshot.controlBanner,
      },
    );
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

  void _applySessionFrame(
    String sessionId,
    sessionv1.SessionServerFrame frame,
  ) {
    if (!ref.mounted || sessionId.isEmpty) {
      return;
    }
    final seq = frame.seq.toInt();
    var threads =
        state.threadsBySession[sessionId] ??
        const <String, SubagentThreadSnapshot>{};

    switch (frame.whichEvent()) {
      case sessionv1.SessionServerFrame_Event.watchAttached:
        final att = frame.watchAttached;
        for (final ext in att.externalSubagents) {
          threads = SubagentThreadReducer.upsertMetadata(
            threads,
            subagentId: ext.subagentId,
            parentSubagentId: ext.parentSubagentId,
            parentToolCallId: ext.parentToolCallId,
            title: ext.title,
            description: ext.description,
            state: ext.state,
            canCancel: ext.canCancel,
            modelLabel: ext.modelId,
            updatedUnixMs: ext.updatedUnixMs.toInt(),
            seq: seq,
          );
        }
        final prevBanner =
            state.controlBySession[sessionId] ??
            const SessionControlBannerState();
        final activeSummary = ref.read(mobileWorkspaceProvider).activeSession;
        final nextBanner = prevBanner.copyWith(
          mode: GrpcSessionRepository.mapControlMode(att.controlMode),
          parentSessionId: activeSummary?.parentSessionId,
          spawnPurpose: activeSummary?.spawnPurpose,
        );
        state = state.copyWith(
          activeSessionId: sessionId,
          threadsBySession: <String, Map<String, SubagentThreadSnapshot>>{
            ...state.threadsBySession,
            sessionId: threads,
          },
          controlBySession: <String, SessionControlBannerState>{
            ...state.controlBySession,
            sessionId: nextBanner,
          },
        );
      case sessionv1.SessionServerFrame_Event.textDelta:
        final td = frame.textDelta;
        if (td.subagentId.trim().isEmpty) {
          return;
        }
        threads = SubagentThreadReducer.appendTextDelta(
          threads,
          subagentId: td.subagentId,
          seq: seq,
          itemId: td.itemId,
          delta: td.delta,
        );
        _writeThreads(sessionId, threads);
      case sessionv1.SessionServerFrame_Event.thinkingDelta:
        final th = frame.thinkingDelta;
        if (th.subagentId.trim().isEmpty) {
          return;
        }
        threads = SubagentThreadReducer.appendThinkingDelta(
          threads,
          subagentId: th.subagentId,
          seq: seq,
          delta: th.delta,
        );
        _writeThreads(sessionId, threads);
      case sessionv1.SessionServerFrame_Event.toolCallStarted:
        final tc = frame.toolCallStarted;
        if (tc.linkedSubagentId.trim().isNotEmpty) {
          threads = SubagentThreadReducer.upsertMetadata(
            threads,
            subagentId: tc.linkedSubagentId,
            parentToolCallId: tc.toolCallId,
            seq: seq,
          );
        }
        if (tc.subagentId.trim().isNotEmpty) {
          final card = tc.hasToolMeta()
              ? NativeToolMapper.fromProto(
                  tc.toolMeta,
                  toolCallId: tc.toolCallId,
                  fallbackPhase: NativeToolPhase.running,
                )
              : null;
          threads = SubagentThreadReducer.applyToolStep(
            threads,
            subagentId: tc.subagentId,
            seq: seq,
            turnId: frame.turnId,
            stepDescription: '执行 ${tc.toolName}',
            nativeCard: card,
          );
        }
        if (!identical(threads, state.threadsBySession[sessionId])) {
          _writeThreads(sessionId, threads);
        }
      case sessionv1.SessionServerFrame_Event.toolCallCompleted:
        final tc = frame.toolCallCompleted;
        if (tc.subagentId.trim().isEmpty) {
          return;
        }
        final card = tc.hasToolMeta()
            ? NativeToolMapper.fromProto(
                tc.toolMeta,
                toolCallId: tc.toolCallId,
                fallbackPhase: tc.isError
                    ? NativeToolPhase.failed
                    : NativeToolPhase.succeeded,
              )
            : null;
        threads = SubagentThreadReducer.applyToolStep(
          threads,
          subagentId: tc.subagentId,
          seq: seq,
          turnId: frame.turnId,
          stepDescription: '${tc.isError ? '失败' : '完成'} ${tc.toolName}',
          nativeCard: card,
        );
        _writeThreads(sessionId, threads);
      case sessionv1.SessionServerFrame_Event.nativeToolUpdated:
        final nt = frame.nativeToolUpdated;
        if (nt.subagentId.trim().isEmpty || !nt.hasToolMeta()) {
          return;
        }
        final card = NativeToolMapper.fromProto(
          nt.toolMeta,
          toolCallId: nt.toolCallId,
          executionId: nt.nativeExecutionId,
          fallbackPhase: NativeToolPhase.running,
        );
        if (card == null) {
          return;
        }
        threads = SubagentThreadReducer.applyToolStep(
          threads,
          subagentId: nt.subagentId,
          seq: seq,
          turnId: frame.turnId,
          nativeCard: card,
        );
        _writeThreads(sessionId, threads);
      case sessionv1.SessionServerFrame_Event.subagentUpdated:
        if (!frame.subagentUpdated.hasSubagent()) {
          return;
        }
        final ext = frame.subagentUpdated.subagent;
        threads = SubagentThreadReducer.upsertMetadata(
          threads,
          subagentId: ext.subagentId,
          parentSubagentId: ext.parentSubagentId,
          parentToolCallId: ext.parentToolCallId,
          title: ext.title,
          description: ext.description,
          state: ext.state,
          canCancel: ext.canCancel,
          modelLabel: ext.modelId,
          updatedUnixMs: ext.updatedUnixMs.toInt(),
          seq: seq,
        );
        _writeThreads(sessionId, threads);
      case sessionv1.SessionServerFrame_Event.subagentMessage:
        final sm = frame.subagentMessage;
        threads = SubagentThreadReducer.applySubagentMessage(
          threads,
          seq: seq,
          messageId: sm.messageId,
          senderSubagentId: sm.senderSubagentId,
          recipientSubagentId: sm.recipientSubagentId,
          content: sm.content,
          isChunk: sm.isChunk,
        );
        _writeThreads(sessionId, threads);
      case sessionv1.SessionServerFrame_Event.controlChanged:
        final cc = frame.controlChanged;
        final prevBanner =
            state.controlBySession[sessionId] ??
            const SessionControlBannerState();
        state = state.copyWith(
          controlBySession: <String, SessionControlBannerState>{
            ...state.controlBySession,
            sessionId: prevBanner.copyWith(
              mode: GrpcSessionRepository.mapControlMode(cc.currentMode),
              handbackSummary: cc.handbackSummary,
            ),
          },
        );
      default:
        break;
    }
  }

  void _applyNoticeFrame(noticev1.NoticeFrame frame) {
    if (!ref.mounted ||
        frame.whichPayload() !=
            noticev1.NoticeFrame_Payload.subSessionChanged) {
      return;
    }
    final ssc = frame.subSessionChanged;
    final sid = ssc.sessionId.trim();
    if (sid.isEmpty) {
      return;
    }
    final prevBanner =
        state.controlBySession[sid] ?? const SessionControlBannerState();
    state = state.copyWith(
      controlBySession: <String, SessionControlBannerState>{
        ...state.controlBySession,
        sid: prevBanner.copyWith(
          mode: GrpcSessionRepository.mapControlMode(ssc.controlMode),
          parentSessionId: ssc.parentSessionId.isNotEmpty
              ? ssc.parentSessionId
              : prevBanner.parentSessionId,
        ),
      },
    );
  }

  void _writeThreads(
    String sessionId,
    Map<String, SubagentThreadSnapshot> updated,
  ) {
    state = state.copyWith(
      threadsBySession: <String, Map<String, SubagentThreadSnapshot>>{
        ...state.threadsBySession,
        sessionId: updated,
      },
    );
  }
}

/// 子代理独立轨迹抽屉与 `SubSession` 控制权状态切片 Provider。
final NotifierProvider<SubagentInspectorController, SubagentInspectorState>
subagentInspectorProvider =
    NotifierProvider<SubagentInspectorController, SubagentInspectorState>(
      SubagentInspectorController.new,
    );
