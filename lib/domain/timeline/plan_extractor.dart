/// 纯 Dart 对话计划步骤归约器与上下文窗口快照模型（严禁导入 Flutter）。
///
/// 依据 `design/0018` 与 `design/0075`：在服务端一等计划协议尚未落地前，
/// 与桌面端 `FloatingPlanPill` 保持一致，从时间线计划类工具调用的 JSON 载荷
/// 倒序提取最新步骤列表，并严格落实空数组 `[]` 清空语义。
library;

import 'dart:convert';

/// 单个计划步骤的执行状态（五态对齐 `design/0075`）。
enum PlanStepStatus {
  /// 尚未开始。
  pending,

  /// 正在推进。
  inProgress,

  /// 已完成。
  completed,

  /// 执行失败。
  failed,

  /// 已跳过。
  skipped,
}

/// 单条计划步骤条目。
class PlanStepModel {
  /// 构造单条计划步骤。
  const PlanStepModel({
    required this.title,
    required this.status,
  });

  /// 步骤简短描述。
  final String title;

  /// 步骤当前状态。
  final PlanStepStatus status;
}

/// 用于提取计划步骤的工具调用原始载荷摘要。
class PlanToolEvent {
  /// 构造工具调用载荷摘要。
  const PlanToolEvent({
    required this.toolName,
    this.inputJson = '',
    this.output = '',
  });

  /// 工具名称（如 `update_steps`、`todo_write`、`update_plan`）。
  final String toolName;

  /// 工具输入参数 JSON 文本。
  final String inputJson;

  /// 工具返回内容文本。
  final String output;
}

/// 会话上下文窗口占用快照（供对话底栏进度环展示）。
class ContextWindowSnapshot {
  /// 构造上下文窗口快照。
  const ContextWindowSnapshot({
    required this.usedTokens,
    required this.contextWindowTokens,
  });

  /// 当前已消耗上下文 Token 数。
  final int usedTokens;

  /// 模型有效上下文总窗口大小（`<= 0` 表示未知，禁止捏造 `200k` 假分母）。
  final int contextWindowTokens;

  /// 是否拥有合法可信的窗口总容量。
  bool get hasKnownWindow => contextWindowTokens > 0;

  /// 返回裁剪至 `[0.0, 1.0]` 的占用比例；未知窗口时返回 `null`。
  double? get ratio {
    if (!hasKnownWindow) {
      return null;
    }
    return (usedTokens / contextWindowTokens).clamp(0.0, 1.0);
  }

  /// 返回可读百分比整数（`0`–`100`）；未知窗口时返回 `null`。
  int? get percent => ratio == null ? null : (ratio! * 100).round();
}

/// 从按时间升序排列的工具载荷序列 [events] 中倒序提取最新计划步骤。
///
/// 识别与桌面端一致的 8 类计划工具名；若最近一次有效计划调用传入空数组 `[]`，
/// 返回空列表表示清空当前计划托盘。
List<PlanStepModel> extractSessionPlanEntries(List<PlanToolEvent> events) {
  for (var i = events.length - 1; i >= 0; i--) {
    final ev = events[i];
    if (!_isPlanToolName(ev.toolName)) {
      continue;
    }
    final parsed = _parseStepsPayload(ev.inputJson) ?? _parseStepsPayload(ev.output);
    if (parsed != null) {
      return List<PlanStepModel>.unmodifiable(parsed);
    }
  }
  return const <PlanStepModel>[];
}

// ============================================================================
// 私有工具名匹配与 JSON 解析逻辑
// ============================================================================

const Set<String> _planToolNames = <String>{
  'plan',
  'update_plan',
  'plan_update',
  'update_steps',
  'todo_write',
  'write_todos',
  'todowrite',
  'set_plan',
};

bool _isPlanToolName(String rawName) {
  final normalized = rawName.trim().toLowerCase();
  if (normalized.isEmpty) {
    return false;
  }
  final tail = normalized.contains('__')
      ? normalized.split('__').last
      : (normalized.contains('.') ? normalized.split('.').last : normalized);
  return _planToolNames.contains(tail);
}

List<PlanStepModel>? _parseStepsPayload(String rawJson) {
  final trimmed = rawJson.trim();
  if (trimmed.isEmpty || (!trimmed.startsWith('{') && !trimmed.startsWith('['))) {
    return null;
  }
  try {
    final decoded = jsonDecode(trimmed);
    dynamic listCandidate;
    if (decoded is List) {
      listCandidate = decoded;
    } else if (decoded is Map<String, dynamic>) {
      listCandidate = decoded['steps'] ??
          decoded['todos'] ??
          decoded['plan'] ??
          decoded['items'] ??
          decoded['entries'];
    }
    if (listCandidate is! List) {
      return null;
    }
    // 显式空数组表示清空计划（对齐桌面端 M06 终止规则）。
    if (listCandidate.isEmpty) {
      return const <PlanStepModel>[];
    }
    final steps = <PlanStepModel>[];
    for (final entry in listCandidate) {
      if (entry is String && entry.trim().isNotEmpty) {
        steps.add(PlanStepModel(title: entry.trim(), status: PlanStepStatus.pending));
        continue;
      }
      if (entry is Map) {
        final title = (entry['title'] ??
                entry['content'] ??
                entry['step'] ??
                entry['text'] ??
                entry['description'] ??
                '')
            .toString()
            .trim();
        if (title.isEmpty) {
          continue;
        }
        final statusRaw = (entry['status'] ?? entry['state'] ?? '').toString();
        steps.add(
          PlanStepModel(
            title: title,
            status: _parseStepStatus(statusRaw),
          ),
        );
      }
    }
    return steps.isEmpty ? null : steps;
  } catch (_) {
    return null;
  }
}

PlanStepStatus _parseStepStatus(String raw) {
  return switch (raw.trim().toLowerCase()) {
    'done' || 'completed' || 'complete' || 'finished' => PlanStepStatus.completed,
    'in_progress' || 'in-progress' || 'running' || 'active' => PlanStepStatus.inProgress,
    'failed' || 'error' => PlanStepStatus.failed,
    'skipped' || 'cancelled' || 'canceled' => PlanStepStatus.skipped,
    _ => PlanStepStatus.pending,
  };
}
