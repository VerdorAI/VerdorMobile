/// 对话时间线领域模型与单调 `seq` 归并器（纯 Dart，严禁导入 Flutter）。
///
/// 依据 `design/0018` 与 `design/0093`：所有流式事件去重、乱序重排、原生内置工具微卡合并
/// 与折叠过程归并均收口于零 Flutter 依赖的领域层，确保毫秒级单测回归。
library;

import 'package:verdor_mobile/core/utils/fingerprint_format.dart';
import 'package:verdor_mobile/domain/session/delivery_queue_models.dart';
import 'package:verdor_mobile/domain/timeline/native_tool_models.dart';
import 'package:verdor_mobile/domain/timeline/quick_shell_models.dart';

export 'package:verdor_mobile/domain/session/delivery_queue_models.dart'
    show MobileAttachmentKind, TimelineAttachmentDescriptor;
export 'package:verdor_mobile/domain/timeline/native_tool_models.dart';
export 'package:verdor_mobile/domain/timeline/quick_shell_models.dart';

/// 对话时间线节点密封基类。
sealed class TimelineItem {
  /// 构造带全局单调序号的节点。
  const TimelineItem({required this.seq, required this.id});

  /// 服务端单调递增事件序号。
  final int seq;

  /// 节点稳定唯一标识。
  final String id;
}

/// 用户发出的自然语言消息（可选携带多模态附件描述符与引用文件列表）。
final class UserMessageItem extends TimelineItem {
  /// 构造用户消息节点。
  const UserMessageItem({
    required super.seq,
    required super.id,
    required this.text,
    this.turnId = '',
    this.timestampLabel = '',
    this.mentions = const <String>[],
    this.attachments = const <TimelineAttachmentDescriptor>[],
  });

  /// 消息正文。
  final String text;

  /// 对应的服务端回合标识（用于定位检查点与消息级回退）。
  final String turnId;

  /// 可选时间短标签（如 `14:36`）。
  final String timestampLabel;

  /// 本条消息引用的工作区文件路径列表。
  final List<String> mentions;

  /// 本条消息携带的只读附件列表（`design/0086`、`design/0096`）。
  final List<TimelineAttachmentDescriptor> attachments;
}

/// 助手流式输出的无气泡 Markdown 正文块。
final class AssistantMarkdownItem extends TimelineItem {
  /// 构造助手正文节点。
  const AssistantMarkdownItem({
    required super.seq,
    required super.id,
    required this.markdown,
    this.codeTitle,
    this.codeSnippet,
  });

  /// 正文内容。
  final String markdown;

  /// 可选附带代码片段标题（如文件名）。
  final String? codeTitle;

  /// 可选附带代码块正文。
  final String? codeSnippet;
}

/// 默认折叠为单行静默轨的过程检索/工具调用摘要组。
final class ProcessTraceGroupItem extends TimelineItem {
  /// 构造过程轨节点。
  const ProcessTraceGroupItem({
    required super.seq,
    required super.id,
    required this.summary,
    required this.steps,
    this.checkpointLabel,
    this.checkpointHash,
    this.diffAdditions = 0,
    this.diffDeletions = 0,
    this.linkedSubagentIds = const <String>[],
  });

  /// 折叠态单行摘要（如「过程步骤 · 3 项」）。
  final String summary;

  /// 展开后的步骤明细列表。
  final List<String> steps;

  /// 可选检查点提交摘要（如 `已提交 · fix(payment)`）。
  final String? checkpointLabel;

  /// 可选检查点短哈希（如 `8f3c21a`）。
  final String? checkpointHash;

  /// 本组改动新增行数。
  final int diffAdditions;

  /// 本组改动删除行数。
  final int diffDeletions;

  /// 本组工具关联派生的外部子代理 ID 列表（供点击展开只读子代理轨迹抽屉）。
  final List<String> linkedSubagentIds;
}

/// 斜杠指令执行输出回显节点（映射 `SlashCommandOutputEvent`）。
final class SlashOutputTimelineItem extends TimelineItem {
  /// 构造斜杠指令输出节点。
  const SlashOutputTimelineItem({
    required super.seq,
    required super.id,
    required this.command,
    required this.output,
    this.isError = false,
    this.undoCount = 0,
  });

  /// 触发的斜杠指令名。
  final String command;

  /// 服务端返回的指令输出文本。
  final String output;

  /// 指令执行是否报错。
  final bool isError;

  /// 执行后最新的可回退步数计数。
  final int undoCount;
}

/// 高信号原生内置工具强类型微卡节点（`design/0093`）。
///
/// 固定以 `native-tool-$toolCallId`（当 `toolCallId` 为空时回退 `native-tool-$executionId`）
/// 作为唯一标识，在 [TimelineReducer] 中与 [ProcessTraceGroupItem] 同级（`subOrder = 1`），
/// 严格排在同 `seq` 的 [AssistantMarkdownItem]（`subOrder = 2`）之前，绝不伪造 `seq + 1`。
final class NativeToolCardItem extends TimelineItem {
  /// 构造原生内置工具微卡节点，自动派生稳定的 `native-tool-*` 节点标识。
  NativeToolCardItem({required super.seq, required this.card, String? id})
    : super(id: (id != null && id.isNotEmpty) ? id : resolveItemId(card));

  /// 使用已确定的节点标识构造常量微卡节点。
  const NativeToolCardItem.withId({
    required super.seq,
    required super.id,
    required this.card,
  });

  /// 依据 [card] 派生稳定节点 ID（优先 `toolCallId`，空时回退 `executionId`）。
  static String resolveItemId(NativeToolCardModel card) => card.timelineItemId;

  /// 纯 Dart 强类型原生工具微卡载荷。
  final NativeToolCardModel card;
}

/// 对话内快捷终端直跑独立屏障节点（`design/0104`）。
///
/// 映射 `verdor.core.v1.QuickShellContentBlock` 与 `QuickShellUpdatedEvent`：
/// - 承载单命令 PTY 的实时状态、退出码、清洗输出摘录、截断元信息与助手接续状态；
/// - 在 [TimelineReducer] 中与 [UserMessageItem] 同级（`subOrder = 0`），按 `id` 或 `taskId`
///   原位更新并保持初始落位 `seq` 不跳动，绝不打断流式助手正文输出。
final class QuickShellTimelineItem extends TimelineItem {
  /// 构造快捷终端时间线节点。
  const QuickShellTimelineItem({
    required super.seq,
    required super.id,
    required this.taskId,
    required this.command,
    this.workingDir = '',
    this.shellHint = '',
    this.status = QuickShellStatus.running,
    this.exitCode = 0,
    this.hasExitCode = false,
    this.durationMs = 0,
    this.outputPreview = '',
    this.outputTruncated = false,
    this.totalLines = 0,
    this.totalBytes = 0,
    this.rawLogRolled = false,
    this.binaryOmitted = false,
    this.transcriptAvailable = false,
    this.detectedLocalUrl = '',
    this.detachedToBackground = false,
    this.continuationState = QuickShellContinuationPhase.none,
    this.continuationTurnId = '',
    this.userNote = '',
    this.timestampLabel = '',
  });

  /// 关联后台单命令 PTY 任务唯一 ID。
  final String taskId;

  /// 经脱敏存储的展示命令文本。
  final String command;

  /// 执行工作目录路径。
  final String workingDir;

  /// 可选围栏语言或 Shell 提示（如 `bash` / `zsh`）。
  final String shellHint;

  /// 当前任务执行状态。
  final QuickShellStatus status;

  /// 命令退出码（仅在 [hasExitCode] 为 `true` 时有效）。
  final int exitCode;

  /// 服务端是否已落定明确退出码。
  final bool hasExitCode;

  /// 执行耗时（毫秒）。
  final int durationMs;

  /// 清洗并头尾截断后的输出预览文本。
  final String outputPreview;

  /// 输出是否超过摘录预算被头尾截断。
  final bool outputTruncated;

  /// 清洗后完整输出总行数。
  final int totalLines;

  /// 清洗后完整输出总字节数。
  final int totalBytes;

  /// 原始 ANSI 日志是否发生过滚存。
  final bool rawLogRolled;

  /// 是否检测到二进制内容而省略预览。
  final bool binaryOmitted;

  /// 远端是否保留可按需查阅的清洗纯文本日志。
  final bool transcriptAvailable;

  /// 侦测到的本地监听地址（如 `http://127.0.0.1:3000`）。
  final String detectedLocalUrl;

  /// 是否已由用户一键转入后台继续运行。
  final bool detachedToBackground;

  /// 助手接续生命周期阶段。
  final QuickShellContinuationPhase continuationState;

  /// 若已触发助手接续，记录绑定的真实回合 ID。
  final String continuationTurnId;

  /// 可选附带给助手的追问说明。
  final String userNote;

  /// 可选时间短标签（如 `14:36`）。
  final String timestampLabel;

  /// 当前命令是否仍在运行中。
  bool get isRunning => status.isRunning;

  /// 当前命令是否已进入终态。
  bool get isTerminal => status.isTerminal;

  /// 当前命令是否成功退出（退出码为 0）。
  bool get isSucceeded =>
      status == QuickShellStatus.exited && (!hasExitCode || exitCode == 0);

  /// 将新到达的同任务更新 [incoming] 原位合并，保持原始落位 `seq` 与已有非空元信息不丢失。
  QuickShellTimelineItem mergeWith(QuickShellTimelineItem incoming) {
    final resolvedSeq = seq > 0 ? seq : incoming.seq;
    final resolvedId = _preferQuickShellId(id, incoming.id);
    final resolvedTaskId = incoming.taskId.isNotEmpty
        ? incoming.taskId
        : taskId;
    return QuickShellTimelineItem(
      seq: resolvedSeq,
      id: resolvedId,
      taskId: resolvedTaskId,
      command: incoming.command.isNotEmpty ? incoming.command : command,
      workingDir: incoming.workingDir.isNotEmpty
          ? incoming.workingDir
          : workingDir,
      shellHint: incoming.shellHint.isNotEmpty ? incoming.shellHint : shellHint,
      status: incoming.status,
      exitCode: incoming.hasExitCode ? incoming.exitCode : exitCode,
      hasExitCode: incoming.hasExitCode || hasExitCode,
      durationMs: incoming.durationMs > 0 ? incoming.durationMs : durationMs,
      outputPreview: incoming.outputPreview.isNotEmpty || incoming.isTerminal
          ? incoming.outputPreview
          : outputPreview,
      outputTruncated: incoming.outputTruncated || outputTruncated,
      totalLines: incoming.totalLines > 0 ? incoming.totalLines : totalLines,
      totalBytes: incoming.totalBytes > 0 ? incoming.totalBytes : totalBytes,
      rawLogRolled: incoming.rawLogRolled || rawLogRolled,
      binaryOmitted: incoming.binaryOmitted || binaryOmitted,
      transcriptAvailable: incoming.transcriptAvailable || transcriptAvailable,
      detectedLocalUrl: incoming.detectedLocalUrl.isNotEmpty
          ? incoming.detectedLocalUrl
          : detectedLocalUrl,
      detachedToBackground:
          incoming.detachedToBackground || detachedToBackground,
      continuationState: incoming.continuationState,
      continuationTurnId: incoming.continuationTurnId.isNotEmpty
          ? incoming.continuationTurnId
          : continuationTurnId,
      userNote: incoming.userNote.isNotEmpty ? incoming.userNote : userNote,
      timestampLabel: incoming.timestampLabel.isNotEmpty
          ? incoming.timestampLabel
          : timestampLabel,
    );
  }

  static String _preferQuickShellId(String currentId, String incomingId) {
    final cur = currentId.trim();
    final inc = incomingId.trim();
    if (cur.isEmpty) {
      return inc;
    }
    if (inc.isEmpty) {
      return cur;
    }
    // 当本地先用临时 `qs-<taskId>` 占位、后续收到服务端真实 `messageId` 时平滑升级 ID。
    if (cur.startsWith('qs-') && !inc.startsWith('qs-')) {
      return inc;
    }
    return cur;
  }
}

/// 按唯一 `id` 幂等去重并按 `(seq, subOrder)` 稳定排序的时间线归并器。
class TimelineReducer {
  /// 将新增事件 [incoming] 合并至现有列表 [current]，按唯一 `item.id` 去重（保留同 `id` 最新项），
  /// 并按 `(item.seq, subOrder)` 稳定升序排列。
  ///
  /// 同一条助手消息拆分出的 [ProcessTraceGroupItem]（`subOrder = 1`）恒排在对应
  /// [AssistantMarkdownItem]（`subOrder = 2`）之前，无需伪造 `seq + 1`，从而绝不挤占或吞掉下一条消息。
  static List<TimelineItem> merge(
    List<TimelineItem> current,
    Iterable<TimelineItem> incoming,
  ) {
    final byKey = <String, _IndexedTimelineItem>{};
    final quickShellKeyByTaskId = <String, String>{};
    var orderCounter = 0;

    void put(TimelineItem item) {
      var key = item.id.isNotEmpty
          ? item.id
          : '${item.runtimeType}@${item.seq}#$orderCounter';
      if (item is QuickShellTimelineItem && item.taskId.isNotEmpty) {
        final existingTaskKey = quickShellKeyByTaskId[item.taskId];
        if (existingTaskKey != null && byKey.containsKey(existingTaskKey)) {
          key = existingTaskKey;
        }
      }
      final prev = byKey[key];
      if (prev != null &&
          prev.item is NativeToolCardItem &&
          item is NativeToolCardItem) {
        final prevNative = prev.item as NativeToolCardItem;
        final mergedCard = prevNative.card.mergeWith(item.card);
        byKey[key] = _IndexedTimelineItem(
          item: NativeToolCardItem.withId(
            seq: item.seq > prevNative.seq ? item.seq : prevNative.seq,
            id: prevNative.id,
            card: mergedCard,
          ),
          order: prev.order,
        );
        return;
      }
      if (prev != null &&
          prev.item is QuickShellTimelineItem &&
          item is QuickShellTimelineItem) {
        final prevQs = prev.item as QuickShellTimelineItem;
        final mergedQs = prevQs.mergeWith(item);
        byKey[key] = _IndexedTimelineItem(item: mergedQs, order: prev.order);
        if (mergedQs.taskId.isNotEmpty) {
          quickShellKeyByTaskId[mergedQs.taskId] = key;
        }
        return;
      }
      byKey[key] = _IndexedTimelineItem(
        item: item,
        order: prev?.order ?? orderCounter++,
      );
      if (item is QuickShellTimelineItem && item.taskId.isNotEmpty) {
        quickShellKeyByTaskId[item.taskId] = key;
      }
    }

    for (final item in current) {
      put(item);
    }
    for (final item in incoming) {
      put(item);
    }

    final entries = byKey.values.toList()
      ..sort((a, b) {
        final seqCmp = compareSeq(a.item.seq, b.item.seq);
        if (seqCmp != 0) {
          return seqCmp;
        }
        final subCmp = _subOrder(a.item).compareTo(_subOrder(b.item));
        if (subCmp != 0) {
          return subCmp;
        }
        return a.order.compareTo(b.order);
      });

    return List<TimelineItem>.unmodifiable(entries.map((e) => e.item));
  }

  static int _subOrder(TimelineItem item) {
    return switch (item) {
      UserMessageItem() => 0,
      QuickShellTimelineItem() => 0,
      ProcessTraceGroupItem() => 1,
      NativeToolCardItem() => 1,
      AssistantMarkdownItem() => 2,
      SlashOutputTimelineItem() => 2,
    };
  }

  /// 返回当前已落盘的最大 `seq`；空时间线返回 `0`。
  static int latestSeq(List<TimelineItem> items) {
    if (items.isEmpty) {
      return 0;
    }
    return items.fold<int>(0, (max, item) => item.seq > max ? item.seq : max);
  }

  /// 流式增量追加助手正文（若同 [itemId] 已存在则原地拼接文本，避免闪烁重建）。
  static List<TimelineItem> appendAssistantDelta(
    List<TimelineItem> current, {
    required int seq,
    required String itemId,
    required String delta,
  }) {
    if (delta.isEmpty) {
      return current;
    }
    final existingIdx = current.indexWhere(
      (item) => item is AssistantMarkdownItem && item.id == itemId,
    );
    if (existingIdx >= 0) {
      final prev = current[existingIdx] as AssistantMarkdownItem;
      final updated = AssistantMarkdownItem(
        seq: seq > prev.seq ? seq : prev.seq,
        id: prev.id,
        markdown: '${prev.markdown}$delta',
        codeTitle: prev.codeTitle,
        codeSnippet: prev.codeSnippet,
      );
      final list = List<TimelineItem>.from(current);
      list[existingIdx] = updated;
      return List<TimelineItem>.unmodifiable(list);
    }
    return merge(current, <TimelineItem>[
      AssistantMarkdownItem(seq: seq, id: itemId, markdown: delta),
    ]);
  }

  /// 流式记录或更新工具调用过程轨。
  static List<TimelineItem> upsertProcessStep(
    List<TimelineItem> current, {
    required int seq,
    required String groupId,
    required String stepDescription,
  }) {
    final existingIdx = current.indexWhere(
      (item) => item is ProcessTraceGroupItem && item.id == groupId,
    );
    if (existingIdx >= 0) {
      final prev = current[existingIdx] as ProcessTraceGroupItem;
      final steps = prev.steps.contains(stepDescription)
          ? prev.steps
          : <String>[...prev.steps, stepDescription];
      final updated = ProcessTraceGroupItem(
        seq: seq > prev.seq ? seq : prev.seq,
        id: prev.id,
        summary: '已执行 ${steps.length} 步工具操作',
        steps: steps,
      );
      final list = List<TimelineItem>.from(current);
      list[existingIdx] = updated;
      return List<TimelineItem>.unmodifiable(list);
    }
    return merge(current, <TimelineItem>[
      ProcessTraceGroupItem(
        seq: seq,
        id: groupId,
        summary: '正在执行 1 步工具操作',
        steps: <String>[stepDescription],
      ),
    ]);
  }

  /// 流式创建或原位合并高信号原生内置工具微卡（`design/0093`）。
  ///
  /// - 优先按稳定节点 ID（`native-tool-$toolCallId` / `native-tool-$executionId`）查找已有条目，
  ///   同时兼容早期仅含 `executionId` 后补齐 `toolCallId` 的归并升级，避免重复渲染双卡；
  /// - 合并时通过 [NativeToolCardModel.mergeWith] 施加终态单调守卫，确保已终态微卡
  ///   不被迟到的非终态帧倒退覆写。
  static List<TimelineItem> upsertNativeToolCard(
    List<TimelineItem> current, {
    required int seq,
    required NativeToolCardModel card,
  }) {
    final targetId = NativeToolCardItem.resolveItemId(card);
    final trimmedToolCallId = card.toolCallId.trim();
    final trimmedExecId = card.executionId.trim();
    final execFallbackId = trimmedExecId.isNotEmpty
        ? 'native-tool-$trimmedExecId'
        : '';

    var existingIdx = current.indexWhere(
      (item) => item is NativeToolCardItem && item.id == targetId,
    );
    if (existingIdx < 0 && execFallbackId.isNotEmpty) {
      existingIdx = current.indexWhere(
        (item) =>
            item is NativeToolCardItem &&
            (item.id == execFallbackId ||
                (item.card.executionId.isNotEmpty &&
                    item.card.executionId == trimmedExecId)),
      );
    }
    if (existingIdx < 0 && trimmedToolCallId.isNotEmpty) {
      existingIdx = current.indexWhere(
        (item) =>
            item is NativeToolCardItem &&
            item.card.toolCallId == trimmedToolCallId,
      );
    }

    if (existingIdx >= 0) {
      final prev = current[existingIdx] as NativeToolCardItem;
      final mergedCard = prev.card.mergeWith(card);
      final updated = NativeToolCardItem.withId(
        seq: seq > prev.seq ? seq : prev.seq,
        id: mergedCard.timelineItemId,
        card: mergedCard,
      );
      final list = List<TimelineItem>.from(current);
      list[existingIdx] = updated;
      return List<TimelineItem>.unmodifiable(list);
    }

    return merge(current, <TimelineItem>[
      NativeToolCardItem.withId(seq: seq, id: targetId, card: card),
    ]);
  }

  /// 按 `id` 或 `taskId` 原位更新或插入 [QuickShellTimelineItem]（`design/0104`）。
  ///
  /// - 命中已有条目时严格原位替换并保留原始落位 `seq`，绝不扰动正在流式追加的
  ///   [AssistantMarkdownItem] 或导致卡片跳序；
  /// - 未命中时按 `(seq, subOrder)` 稳定归并插入。
  static List<TimelineItem> upsertQuickShell(
    List<TimelineItem> current,
    QuickShellTimelineItem item,
  ) {
    final trimmedId = item.id.trim();
    final trimmedTaskId = item.taskId.trim();
    var existingIdx = trimmedId.isNotEmpty
        ? current.indexWhere(
            (e) => e is QuickShellTimelineItem && e.id == trimmedId,
          )
        : -1;
    if (existingIdx < 0 && trimmedTaskId.isNotEmpty) {
      existingIdx = current.indexWhere(
        (e) => e is QuickShellTimelineItem && e.taskId == trimmedTaskId,
      );
    }
    if (existingIdx >= 0) {
      final prev = current[existingIdx] as QuickShellTimelineItem;
      final merged = prev.mergeWith(item);
      final list = List<TimelineItem>.from(current);
      list[existingIdx] = merged;
      return List<TimelineItem>.unmodifiable(list);
    }
    return merge(current, <TimelineItem>[item]);
  }
}

// ==============================
// 私有稳定排序索引封装
// ==============================

class _IndexedTimelineItem {
  const _IndexedTimelineItem({required this.item, required this.order});

  final TimelineItem item; // 待稳定重排的时间线节点。
  final int order; // 同 seq 节点的原始入站顺序下标。
}
