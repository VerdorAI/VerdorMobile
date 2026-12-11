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
  });

  /// 消息正文。
  final String text;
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
  });

  /// 折叠态单行摘要（如「已查阅 3 个文件」）。
  final String summary;

  /// 展开后的步骤明细列表。
  final List<String> steps;
}

/// 按 `seq` 单调去重并排序的时间线归并器。
class TimelineReducer {
  /// 将新增事件 [incoming] 合并至现有列表 [current]，按 `seq` 升序且幂等去重。
  ///
  /// 当同一 `seq` 重复到达（例如断线重连重放）时，保留最新到达的条目内容。
  static List<TimelineItem> merge(
    List<TimelineItem> current,
    Iterable<TimelineItem> incoming,
  ) {
    final bySeq = <int, TimelineItem>{
      for (final item in current) item.seq: item,
    };
    for (final item in incoming) {
      bySeq[item.seq] = item;
    }
    final result = bySeq.values.toList()
      ..sort((a, b) => compareSeq(a.seq, b.seq));
    return List<TimelineItem>.unmodifiable(result);
  }

  /// 返回当前已落盘的最大 `seq`；空时间线返回 `0`。
  static int latestSeq(List<TimelineItem> items) {
    if (items.isEmpty) {
      return 0;
    }
    return items.fold<int>(0, (max, item) => item.seq > max ? item.seq : max);
  }
}
