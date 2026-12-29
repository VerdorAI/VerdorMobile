/// 外部子代理独立轨迹归约器与 `SubSession` 托管接管领域模型（纯 Dart，零 Flutter 依赖）。
///
/// 依据 `design/0038`、`design/0044`、`design/0096` 与 `spec/0007`：
/// - 将携带非空 `subagent_id` 的历史 `recent_events` 帧与实时流增量隔离归集至各子代理独立线程，
///   既不污染父对话主时间线，又能在点按子代理胶囊时展示其执行进度并支持停止子代理；
/// - 统一融合 `SessionSummary.control_mode`、`WatchAttachedEvent.control_mode`、
///   `SessionServerFrame.control_changed` 与 `SubSessionChangedNotice.control_mode` 四处控制权真源。
library;

import 'package:verdor_mobile/domain/timeline/timeline_models.dart';

/// 会话控制权归属三态（对齐 `common.proto` `SessionControlMode`）。
enum MobileSessionControlMode {
  /// 用户常规主导对话。
  userStandard,

  /// 由父会话 AI 编排托管的派生子对话（默认只读观察，需显式接管后方可人工发言）。
  aiManaged,

  /// 用户已临时接管 AI 托管子对话（完成后可一键交还 AI 继续托管）。
  userTakenOver,
}

/// `SubSession` 顶部托管观察与接管/交还横幅状态模型。
final class SessionControlBannerState {
  /// 构造子会话控制权横幅状态。
  const SessionControlBannerState({
    this.mode = MobileSessionControlMode.userStandard,
    this.parentSessionId = '',
    this.spawnPurpose = '',
    this.handbackSummary = '',
  });

  /// 当前控制权模式。
  final MobileSessionControlMode mode;

  /// 父会话 ID（顶层普通会话为空）。
  final String parentSessionId;

  /// 派生目的说明（如「审查支付模块契约」）。
  final String spawnPurpose;

  /// 最近一次控制权交接附言。
  final String handbackSummary;

  /// 当前是否处于 AI 自动托管只读态。
  bool get isAiManaged => mode == MobileSessionControlMode.aiManaged;

  /// 当前是否处于人工临时接管态。
  bool get isUserTakenOver => mode == MobileSessionControlMode.userTakenOver;

  /// 是否需要在对话舞台顶部展示托管控制横幅。
  bool get shouldShowBanner =>
      isAiManaged || isUserTakenOver || parentSessionId.trim().isNotEmpty;

  /// 生成局部更新后的横幅状态副本。
  SessionControlBannerState copyWith({
    MobileSessionControlMode? mode,
    String? parentSessionId,
    String? spawnPurpose,
    String? handbackSummary,
  }) {
    return SessionControlBannerState(
      mode: mode ?? this.mode,
      parentSessionId: parentSessionId ?? this.parentSessionId,
      spawnPurpose: spawnPurpose ?? this.spawnPurpose,
      handbackSummary: handbackSummary ?? this.handbackSummary,
    );
  }
}

/// 子代理间点对点通信消息记录（映射 `SubagentMessageEvent`）。
final class SubagentMessageRecord {
  /// 构造子代理通信消息。
  const SubagentMessageRecord({
    required this.messageId,
    required this.senderSubagentId,
    required this.recipientSubagentId,
    required this.content,
    this.seq = 0,
  });

  /// 消息唯一 ID。
  final String messageId;

  /// 发送方子代理 ID（主代理为空或 `'main'`）。
  final String senderSubagentId;

  /// 接收方子代理 ID。
  final String recipientSubagentId;

  /// 汇总后的消息文本。
  final String content;

  /// 关联服务端事件序号（用于重连去重）。
  final int seq;
}

/// 单个外部子代理的独立轨迹快照（对齐 `ExternalSubagentSnapshot` 与实时子代理增量帧）。
final class SubagentThreadSnapshot {
  /// 构造单个子代理线程快照。
  const SubagentThreadSnapshot({
    required this.subagentId,
    this.parentSubagentId = '',
    this.parentToolCallId = '',
    this.title = '',
    this.description = '',
    this.state = 'running',
    this.canCancel = false,
    this.modelLabel = '',
    this.updatedUnixMs = 0,
    this.lastAppliedSeq = 0,
    this.thinkingPreview = '',
    this.items = const <TimelineItem>[],
    this.messages = const <SubagentMessageRecord>[],
  });

  /// 子代理唯一标识。
  final String subagentId;

  /// 父级子代理标识（一级子代理为空）。
  final String parentSubagentId;

  /// 派生该子代理的父工具调用 ID。
  final String parentToolCallId;

  /// 子代理角色或短标题。
  final String title;

  /// 子代理任务摘要说明。
  final String description;

  /// 运行状态字符串（`running` / `completed` / `failed` / `cancelled`）。
  final String state;

  /// 服务端标记当前是否允许发送 `CancelSubagentCommand`。
  final bool canCancel;

  /// 所用模型展示标签。
  final String modelLabel;

  /// 最近更新时间戳（Unix 毫秒）。
  final int updatedUnixMs;

  /// 已归约的最大事件 `seq`（防止断线重连后重复拼接同一 Delta 帧）。
  final int lastAppliedSeq;

  /// 最新思考摘要片段。
  final String thinkingPreview;

  /// 协议可恢复范围内的子代理内部工具与输出时间线。
  final List<TimelineItem> items;

  /// 与该子代理相关的收发消息列表。
  final List<SubagentMessageRecord> messages;

  /// 面向用户展示的标题（无标题时回退「子代理协作」）。
  String get displayTitle =>
      title.trim().isNotEmpty ? title.trim() : '子代理协作';

  /// 遵循 `spec/0007` 的自然中文状态文案。
  String get statusLabel {
    return switch (state.trim().toLowerCase()) {
      'running' || 'in_progress' || 'active' => '执行中',
      'completed' || 'succeeded' || 'done' => '已完成',
      'failed' || 'error' => '执行失败',
      'cancelled' || 'canceled' || 'aborted' => '已停止',
      _ => '协作中',
    };
  }

  /// 当前是否处于活跃运行中。
  bool get isRunning {
    final s = state.trim().toLowerCase();
    return s == 'running' || s == 'in_progress' || s == 'active';
  }

  /// 生成局部更新后的子代理快照副本。
  SubagentThreadSnapshot copyWith({
    String? parentSubagentId,
    String? parentToolCallId,
    String? title,
    String? description,
    String? state,
    bool? canCancel,
    String? modelLabel,
    int? updatedUnixMs,
    int? lastAppliedSeq,
    String? thinkingPreview,
    List<TimelineItem>? items,
    List<SubagentMessageRecord>? messages,
  }) {
    return SubagentThreadSnapshot(
      subagentId: subagentId,
      parentSubagentId: parentSubagentId ?? this.parentSubagentId,
      parentToolCallId: parentToolCallId ?? this.parentToolCallId,
      title: title ?? this.title,
      description: description ?? this.description,
      state: state ?? this.state,
      canCancel: canCancel ?? this.canCancel,
      modelLabel: modelLabel ?? this.modelLabel,
      updatedUnixMs: updatedUnixMs ?? this.updatedUnixMs,
      lastAppliedSeq: lastAppliedSeq ?? this.lastAppliedSeq,
      thinkingPreview: thinkingPreview ?? this.thinkingPreview,
      items: items ?? this.items,
      messages: messages ?? this.messages,
    );
  }
}

/// 多子代理轨迹纯函数归约器。
abstract final class SubagentThreadReducer {
  /// 合并或新增子代理元数据快照（保留本地已累积的 `items` 与 `messages`）。
  static Map<String, SubagentThreadSnapshot> upsertMetadata(
    Map<String, SubagentThreadSnapshot> current, {
    required String subagentId,
    String parentSubagentId = '',
    String parentToolCallId = '',
    String title = '',
    String description = '',
    String state = 'running',
    bool canCancel = false,
    String modelLabel = '',
    int updatedUnixMs = 0,
    int seq = 0,
  }) {
    final id = subagentId.trim();
    if (id.isEmpty) {
      return current;
    }
    final prev = current[id];
    final next = (prev ?? SubagentThreadSnapshot(subagentId: id)).copyWith(
      parentSubagentId: parentSubagentId.isNotEmpty
          ? parentSubagentId
          : prev?.parentSubagentId,
      parentToolCallId: parentToolCallId.isNotEmpty
          ? parentToolCallId
          : prev?.parentToolCallId,
      title: title.isNotEmpty ? title : prev?.title,
      description: description.isNotEmpty ? description : prev?.description,
      state: state.isNotEmpty ? state : prev?.state,
      canCancel: canCancel,
      modelLabel: modelLabel.isNotEmpty ? modelLabel : prev?.modelLabel,
      updatedUnixMs: updatedUnixMs > 0 ? updatedUnixMs : prev?.updatedUnixMs,
      lastAppliedSeq: seq > (prev?.lastAppliedSeq ?? 0)
          ? seq
          : prev?.lastAppliedSeq,
    );
    return Map<String, SubagentThreadSnapshot>.unmodifiable(
      <String, SubagentThreadSnapshot>{...current, id: next},
    );
  }

  /// 向指定 [subagentId] 追加正文流式增量（按 `seq > lastAppliedSeq` 防重连重复拼接）。
  static Map<String, SubagentThreadSnapshot> appendTextDelta(
    Map<String, SubagentThreadSnapshot> current, {
    required String subagentId,
    required int seq,
    required String itemId,
    required String delta,
  }) {
    final id = subagentId.trim();
    if (id.isEmpty || delta.isEmpty) {
      return current;
    }
    final prev = current[id] ?? SubagentThreadSnapshot(subagentId: id);
    if (seq > 0 && seq <= prev.lastAppliedSeq) {
      return current;
    }
    final resolvedItemId = itemId.trim().isNotEmpty
        ? itemId.trim()
        : 'sub-msg-$id';
    final nextItems = TimelineReducer.appendAssistantDelta(
      prev.items,
      seq: seq,
      itemId: resolvedItemId,
      delta: delta,
    );
    return Map<String, SubagentThreadSnapshot>.unmodifiable(
      <String, SubagentThreadSnapshot>{
        ...current,
        id: prev.copyWith(
          items: nextItems,
          lastAppliedSeq: seq > prev.lastAppliedSeq ? seq : prev.lastAppliedSeq,
        ),
      },
    );
  }

  /// 向指定 [subagentId] 更新思考片段（按 `seq` 去重）。
  static Map<String, SubagentThreadSnapshot> appendThinkingDelta(
    Map<String, SubagentThreadSnapshot> current, {
    required String subagentId,
    required int seq,
    required String delta,
  }) {
    final id = subagentId.trim();
    if (id.isEmpty || delta.isEmpty) {
      return current;
    }
    final prev = current[id] ?? SubagentThreadSnapshot(subagentId: id);
    if (seq > 0 && seq <= prev.lastAppliedSeq) {
      return current;
    }
    final combined = '${prev.thinkingPreview}$delta';
    final clipped = combined.length > 360
        ? '…${combined.substring(combined.length - 360)}'
        : combined;
    return Map<String, SubagentThreadSnapshot>.unmodifiable(
      <String, SubagentThreadSnapshot>{
        ...current,
        id: prev.copyWith(
          thinkingPreview: clipped,
          lastAppliedSeq: seq > prev.lastAppliedSeq ? seq : prev.lastAppliedSeq,
        ),
      },
    );
  }

  /// 向指定 [subagentId] 归约工具步骤或原生工具微卡。
  static Map<String, SubagentThreadSnapshot> applyToolStep(
    Map<String, SubagentThreadSnapshot> current, {
    required String subagentId,
    required int seq,
    required String turnId,
    String stepDescription = '',
    NativeToolCardModel? nativeCard,
  }) {
    final id = subagentId.trim();
    if (id.isEmpty) {
      return current;
    }
    final prev = current[id] ?? SubagentThreadSnapshot(subagentId: id);
    if (seq > 0 && seq <= prev.lastAppliedSeq) {
      return current;
    }
    final groupId = turnId.isNotEmpty
        ? 'sub-trace-$id-$turnId'
        : 'sub-trace-$id';
    var nextItems = prev.items;
    if (nativeCard != null) {
      nextItems = TimelineReducer.upsertNativeToolCard(
        nextItems,
        seq: seq,
        card: nativeCard,
      );
    } else if (stepDescription.isNotEmpty) {
      nextItems = TimelineReducer.upsertProcessStep(
        nextItems,
        seq: seq,
        groupId: groupId,
        stepDescription: stepDescription,
      );
    }
    return Map<String, SubagentThreadSnapshot>.unmodifiable(
      <String, SubagentThreadSnapshot>{
        ...current,
        id: prev.copyWith(
          items: nextItems,
          lastAppliedSeq: seq > prev.lastAppliedSeq ? seq : prev.lastAppliedSeq,
        ),
      },
    );
  }

  /// 路由 `SubagentMessageEvent`：同时按 `senderSubagentId` 与 `recipientSubagentId` 归档至对应子代理线程。
  static Map<String, SubagentThreadSnapshot> applySubagentMessage(
    Map<String, SubagentThreadSnapshot> current, {
    required int seq,
    required String messageId,
    required String senderSubagentId,
    required String recipientSubagentId,
    required String content,
    required bool isChunk,
  }) {
    if (content.isEmpty) {
      return current;
    }
    final sender = senderSubagentId.trim();
    final recipient = recipientSubagentId.trim();
    final targets = <String>{
      if (sender.isNotEmpty && sender != 'main' && sender != 'parent') sender,
      if (recipient.isNotEmpty && recipient != 'main' && recipient != 'parent')
        recipient,
    };
    if (targets.isEmpty) {
      return current;
    }

    final nextMap = Map<String, SubagentThreadSnapshot>.from(current);
    final resolvedMsgId = messageId.trim().isNotEmpty
        ? messageId.trim()
        : 'sub-comm-$seq';

    for (final targetId in targets) {
      final prev =
          nextMap[targetId] ?? SubagentThreadSnapshot(subagentId: targetId);
      if (isChunk && seq > 0 && seq <= prev.lastAppliedSeq) {
        continue;
      }
      final existingIdx = prev.messages.indexWhere(
        (m) => m.messageId == resolvedMsgId,
      );
      final List<SubagentMessageRecord> nextMsgs;
      if (existingIdx >= 0) {
        final old = prev.messages[existingIdx];
        final updatedText = isChunk ? '${old.content}$content' : content;
        nextMsgs = List<SubagentMessageRecord>.from(prev.messages);
        nextMsgs[existingIdx] = SubagentMessageRecord(
          messageId: resolvedMsgId,
          senderSubagentId: sender,
          recipientSubagentId: recipient,
          content: updatedText,
          seq: seq,
        );
      } else {
        nextMsgs = <SubagentMessageRecord>[
          ...prev.messages,
          SubagentMessageRecord(
            messageId: resolvedMsgId,
            senderSubagentId: sender,
            recipientSubagentId: recipient,
            content: content,
            seq: seq,
          ),
        ];
      }
      nextMap[targetId] = prev.copyWith(
        messages: List<SubagentMessageRecord>.unmodifiable(nextMsgs),
        lastAppliedSeq: seq > prev.lastAppliedSeq ? seq : prev.lastAppliedSeq,
      );
    }
    return Map<String, SubagentThreadSnapshot>.unmodifiable(nextMap);
  }
}
