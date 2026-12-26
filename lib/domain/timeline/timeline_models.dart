/// 对话时间线领域模型与单调 `seq` 归并器（纯 Dart，严禁导入 Flutter）。
///
/// 依据 `design/0018`：所有流式事件去重、乱序重排与折叠过程归并
/// 均收口于零 Flutter 依赖的领域层，确保毫秒级单测回归。
library;

import 'package:verdor_mobile/core/utils/fingerprint_format.dart';

/// 对话时间线节点密封基类。
sealed class TimelineItem {
  /// 构造带全局单调序号的节点。
  const TimelineItem({required this.seq, required this.id});

  /// 服务端单调递增事件序号。
  final int seq;

  /// 节点稳定唯一标识。
  final String id;
}

/// 用户发出的自然语言消息。
final class UserMessageItem extends TimelineItem {
  /// 构造用户消息节点。
  const UserMessageItem({
    required super.seq,
    required super.id,
    required this.text,
    this.turnId = '',
    this.timestampLabel = '',
  });

  /// 消息正文。
  final String text;

  /// 对应的服务端回合标识（用于定位检查点与消息级回退）。
  final String turnId;

  /// 可选时间短标签（如 `14:36`）。
  final String timestampLabel;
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

    return List<TimelineItem>.unmodifiable(
      entries.map((e) => e.item),
    );
  }

  static int _subOrder(TimelineItem item) {
    return switch (item) {
      UserMessageItem() => 0,
      ProcessTraceGroupItem() => 1,
      AssistantMarkdownItem() => 2,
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
}

class _IndexedTimelineItem {
  const _IndexedTimelineItem({required this.item, required this.order});

  final TimelineItem item;
  final int order;
}
