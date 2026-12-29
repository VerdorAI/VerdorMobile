/// 对话时间线领域模型与单调 `seq` 归并器（纯 Dart，严禁导入 Flutter）。
///
/// 依据 `design/0018` 与 `design/0093`：所有流式事件去重、乱序重排、原生内置工具微卡合并
/// 与折叠过程归并均收口于零 Flutter 依赖的领域层，确保毫秒级单测回归。
library;

import 'package:verdor_mobile/core/utils/fingerprint_format.dart';
import 'package:verdor_mobile/domain/session/delivery_queue_models.dart';
import 'package:verdor_mobile/domain/timeline/native_tool_models.dart';

export 'package:verdor_mobile/domain/session/delivery_queue_models.dart'
    show MobileAttachmentKind, TimelineAttachmentDescriptor;
export 'package:verdor_mobile/domain/timeline/native_tool_models.dart';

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
    var orderCounter = 0;

    void put(TimelineItem item) {
      final key = item.id.isNotEmpty
          ? item.id
          : '${item.runtimeType}@${item.seq}#$orderCounter';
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
      byKey[key] = _IndexedTimelineItem(
        item: item,
        order: prev?.order ?? orderCounter++,
      );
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
}

// ==============================
// 私有稳定排序索引封装
// ==============================

class _IndexedTimelineItem {
  const _IndexedTimelineItem({required this.item, required this.order});

  final TimelineItem item; // 待稳定重排的时间线节点。
  final int order; // 同 seq 节点的原始入站顺序下标。
}
