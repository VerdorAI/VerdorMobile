/// 纯 Dart 对话执行计划领域模型、权威槽位归约器与上下文窗口快照（严禁导入 Flutter）。
///
/// 依据 `design/0018`、`design/0075` 与 `design/0095`：
/// - 优先消费远端 Daemon 经 `verdor.core.v1` 下发的一等权威执行计划（[SessionPlanModel]），
///   按 `(subagentId, planId)` 隔离槽位并基于单调 `revision` 去重；
/// - 仅在连接未声明 `session_plans.v1` 且未收到服务端计划帧的旧版 Daemon 时，
///   平滑降级至 [extractSessionPlanEntries] 只读兜底并严格遵守 M06 空数组 `[]` 清空语义；
/// - 同步承载 [ContextWindowSnapshot] 及其六大分类构成 [ContextCompositionSnapshot]，
///   向后兼容旧版未携带分类构成字段的服务端。
library;

import 'dart:convert';

import 'package:verdor_mobile/domain/timeline/context_composition.dart';

export 'package:verdor_mobile/domain/timeline/context_composition.dart';

/// 远端 Daemon 握手能力位：声明支持 `design/0075` 权威执行计划协议。
const String kCapabilitySessionPlansV1 = 'session_plans.v1';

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

/// 单条计划步骤条目（向后兼容旧构造参数并支持 `design/0075` 扩展元信息）。
class PlanStepModel {
  /// 构造单条计划步骤。
  const PlanStepModel({
    this.id = '',
    required this.title,
    required this.status,
    this.activeLabel = '',
    this.description = '',
    this.priority = '',
    this.blockedBy = const <String>[],
    this.owner = '',
  });

  /// 可选步骤唯一标识（供 [blockedBy] 前置依赖引用）。
  final String id;

  /// 步骤简短描述（展开清单主正文）。
  final String title;

  /// 步骤当前状态。
  final PlanStepStatus status;

  /// 可选进行中动名词文案（如 Claude Code `activeForm`），收起态优先展示。
  final String activeLabel;

  /// 可选步骤详细说明。
  final String description;

  /// 可选优先级标注（如 `high` / `medium` / `low`）。
  final String priority;

  /// 可选前置依赖步骤 ID 列表。
  final List<String> blockedBy;

  /// 可选执行归属标识（如子代理名称）。
  final String owner;

  /// 返回收起态优先展示的标签（进行中且存在 [activeLabel] 时优先展示动名词）。
  String get displayActiveLabel {
    final active = activeLabel.trim();
    if (status == PlanStepStatus.inProgress && active.isNotEmpty) {
      return active;
    }
    return title;
  }
}

/// 某个 `(subagentId, planId)` 槽位的服务端权威执行计划快照（`design/0075`）。
class SessionPlanModel {
  /// 构造服务端权威执行计划快照。
  const SessionPlanModel({
    this.planId = 'default',
    this.subagentId = '',
    this.isChecklist = true,
    this.title = '',
    this.explanation = '',
    this.entries = const <PlanStepModel>[],
    this.revision = 0,
    this.updatedUnixMs = 0,
  });

  /// 计划槽位标识（主会话常规步骤清单默认为 `default`）。
  final String planId;

  /// 所属外部子代理标识（主会话为空字符串）。
  final String subagentId;

  /// 是否为结构化步骤清单（`PLAN_KIND_CHECKLIST`）；`false` 表示 `markdown` 方案文档等非清单形态。
  final bool isChecklist;

  /// 可选计划标题。
  final String title;

  /// 可选计划级说明文案（如 Codex `turn/plan/updated` 的 `explanation`）。
  final String explanation;

  /// 有序执行步骤列表。
  final List<PlanStepModel> entries;

  /// 服务端全局单调递增权威修订号（对应事务事件序号 `nextSeq`）。
  final int revision;

  /// 计划最近更新时间戳（Unix 毫秒）。
  final int updatedUnixMs;

  /// 唯一槽位键（按 `(subagentId, planId)` 隔离主会话与子代理计划）。
  String get slotKey =>
      SessionPlanReducer.slotKey(subagentId: subagentId, planId: planId);
}

/// 纯 Dart 服务端权威执行计划槽位归约与主会话选取工具（`design/0075`）。
abstract final class SessionPlanReducer {
  /// 计算 `(subagentId, planId)` 规范槽位键；空 `planId` 自动归一为 `default`。
  static String slotKey({required String subagentId, required String planId}) {
    final normalizedSub = subagentId.trim();
    final normalizedPlan = planId.trim().isEmpty ? 'default' : planId.trim();
    return '$normalizedSub\u0000$normalizedPlan';
  }

  /// 对全量快照列表按 `(subagentId, planId)` 去重并按 `updatedUnixMs DESC, revision DESC` 稳定排序。
  ///
  /// 同槽位重复条目保留较高 [SessionPlanModel.revision]（相等时保留较新 [SessionPlanModel.updatedUnixMs]）。
  static List<SessionPlanModel> normalizeSnapshots(
    Iterable<SessionPlanModel> snapshots,
  ) {
    final bySlot = <String, SessionPlanModel>{};
    for (final raw in snapshots) {
      final normalized = _normalizePlan(raw);
      final key = normalized.slotKey;
      final existing = bySlot[key];
      if (existing == null || _shouldReplaceSnapshot(existing, normalized)) {
        bySlot[key] = normalized;
      }
    }
    final sorted = bySlot.values.toList(growable: false)..sort(_comparePlans);
    return List<SessionPlanModel>.unmodifiable(sorted);
  }

  /// 将单条增量更新或移除事件归约至当前槽位列表 [current]。
  ///
  /// - 按 `(subagentId, planId)` 定位槽位；
  /// - 若传入 [highWaterRevisions]，会记录已见最大 `revision`（含已删除槽位的墓碑水位），
  ///   防止删除后迟到的旧帧复活已清空计划；
  /// - 严格执行 `revision` 单调去重：忽略更旧修订号（`incoming.revision < lastRev`）及重复非移除帧。
  static List<SessionPlanModel> applyPlanUpdate({
    required List<SessionPlanModel> current,
    required SessionPlanModel plan,
    bool removed = false,
    Map<String, int>? highWaterRevisions,
  }) {
    final normalized = _normalizePlan(plan);
    final key = normalized.slotKey;
    final existingIdx = current.indexWhere((item) => item.slotKey == key);
    final existing = existingIdx >= 0 ? current[existingIdx] : null;

    var lastRev = existing?.revision ?? 0;
    final recordedRev = highWaterRevisions?[key] ?? 0;
    if (recordedRev > lastRev) {
      lastRev = recordedRev;
    }

    if (normalized.revision > 0 && lastRev > 0) {
      if (normalized.revision < lastRev) {
        return current;
      }
      if (!removed && existing != null && normalized.revision == lastRev) {
        return current;
      }
      if (removed && existing == null && normalized.revision <= lastRev) {
        return current;
      }
    }

    if (highWaterRevisions != null && normalized.revision > lastRev) {
      highWaterRevisions[key] = normalized.revision;
    }

    if (removed) {
      if (existing == null) {
        return current;
      }
      final next = <SessionPlanModel>[
        for (var i = 0; i < current.length; i++)
          if (i != existingIdx) current[i],
      ];
      return List<SessionPlanModel>.unmodifiable(next);
    }

    final next = <SessionPlanModel>[
      for (var i = 0; i < current.length; i++)
        if (i != existingIdx) current[i],
      normalized,
    ]..sort(_comparePlans);
    return List<SessionPlanModel>.unmodifiable(next);
  }

  /// 从权威槽位集合 [plans] 中筛选主会话清单（`subagentId.isEmpty && isChecklist`），
  /// 并按 `updatedUnixMs DESC, revision DESC` 返回最新一条。
  ///
  /// 外部子代理计划（`subagentId.isNotEmpty`）与 `markdown` 方案文档（`!isChecklist`）
  /// 严格隔离，绝不抢占主输入舱顶沿进度托盘。
  static SessionPlanModel? selectPrimaryChecklist(
    Iterable<SessionPlanModel> plans,
  ) {
    SessionPlanModel? best;
    for (final plan in plans) {
      if (plan.subagentId.trim().isNotEmpty || !plan.isChecklist) {
        continue;
      }
      if (best == null || _comparePlans(plan, best) < 0) {
        best = plan;
      }
    }
    return best;
  }

  /// 按 `design/0075` 权威判据解析当前应展示的主会话执行计划。
  ///
  /// - 当 [daemonSupportsServerPlans] 或 [hasServerPlans] 为真时，严格使用 [serverPlans] 中的主会话
  ///   `checklist` 计划（即使清空为 `[]` 也不回退扫描 [fallbackToolEvents]）；
  /// - 仅当连接旧版 Daemon（两者均为 `false`）时，平滑降级至 [extractSessionPlanEntries]。
  static SessionPlanModel? resolveActivePlan({
    required List<SessionPlanModel> serverPlans,
    required bool daemonSupportsServerPlans,
    required bool hasServerPlans,
    List<PlanToolEvent> fallbackToolEvents = const <PlanToolEvent>[],
  }) {
    if (daemonSupportsServerPlans || hasServerPlans) {
      return selectPrimaryChecklist(serverPlans);
    }
    final legacySteps = extractSessionPlanEntries(fallbackToolEvents);
    if (legacySteps.isEmpty) {
      return null;
    }
    return SessionPlanModel(entries: legacySteps);
  }

  static SessionPlanModel _normalizePlan(SessionPlanModel raw) {
    final normalizedPlanId = raw.planId.trim().isEmpty
        ? 'default'
        : raw.planId.trim();
    final normalizedSub = raw.subagentId.trim();
    return SessionPlanModel(
      planId: normalizedPlanId,
      subagentId: normalizedSub,
      isChecklist: raw.isChecklist,
      title: raw.title.trim(),
      explanation: raw.explanation.trim(),
      entries: List<PlanStepModel>.unmodifiable(raw.entries),
      revision: raw.revision,
      updatedUnixMs: raw.updatedUnixMs,
    );
  }

  static bool _shouldReplaceSnapshot(
    SessionPlanModel existing,
    SessionPlanModel incoming,
  ) {
    if (incoming.revision != existing.revision) {
      return incoming.revision > existing.revision;
    }
    return incoming.updatedUnixMs >= existing.updatedUnixMs;
  }

  static int _comparePlans(SessionPlanModel a, SessionPlanModel b) {
    final byUpdated = b.updatedUnixMs.compareTo(a.updatedUnixMs);
    if (byUpdated != 0) {
      return byUpdated;
    }
    final byRevision = b.revision.compareTo(a.revision);
    if (byRevision != 0) {
      return byRevision;
    }
    return a.planId.compareTo(b.planId);
  }
}

/// 用于提取计划步骤的工具调用原始载荷摘要（仅用于旧版 Daemon 兼容兜底）。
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

/// 会话上下文窗口占用快照（供对话底栏进度环与分类构成浮层展示，对齐 `design/0095`）。
class ContextWindowSnapshot {
  /// 构造上下文窗口快照（未传入 [composition] 等扩展字段时完全向后兼容旧版调用方）。
  const ContextWindowSnapshot({
    required this.usedTokens,
    required this.contextWindowTokens,
    this.inputTokens = 0,
    this.outputTokens = 0,
    this.thoughtTokens = 0,
    this.cacheReadTokens = 0,
    this.cacheWriteTokens = 0,
    this.compacted = false,
    this.composition,
  });

  /// 当前已消耗上下文 Token 数。
  final int usedTokens;

  /// 模型有效上下文总窗口大小（`<= 0` 表示未知，禁止捏造 `200k` 假分母）。
  final int contextWindowTokens;

  /// 最近一次上下文快照中的非缓存输入 Token 数。
  final int inputTokens;

  /// 最近一次上下文快照中的输出 Token 数。
  final int outputTokens;

  /// 最近一次上下文快照中的思考 Token 数。
  final int thoughtTokens;

  /// 最近一次上下文快照中的缓存命中 Token 数。
  final int cacheReadTokens;

  /// 最近一次上下文快照中的缓存写入 Token 数。
  final int cacheWriteTokens;

  /// 最近一轮是否已触发过上下文压缩。
  final bool compacted;

  /// 可选六大分类上下文构成快照（连接旧版 Daemon 时为 `null`）。
  final ContextCompositionSnapshot? composition;

  /// 是否拥有合法可信的窗口总容量。
  bool get hasKnownWindow => contextWindowTokens > 0;

  /// 是否携带可展示的分类构成明细。
  bool get hasComposition =>
      composition != null && composition!.hasVisibleBreakdown;

  /// 面向界面展示的有效占用 Token 数。
  ///
  /// 优先采用上游实测 [usedTokens]；当处于零轮次静态预估态（`estimatedOnly`）且
  /// [usedTokens] 为 `0` 时，平滑回落至 [ContextCompositionSnapshot.effectiveTotalTokens]。
  int get effectiveUsedTokens {
    if (usedTokens > 0) {
      return usedTokens;
    }
    final comp = composition;
    if (comp != null && comp.isEstimatedOnly && comp.effectiveTotalTokens > 0) {
      return comp.effectiveTotalTokens;
    }
    return 0;
  }

  /// 是否存在可供用户查看的上下文水位或分类构成信息。
  bool get hasVisibleContext =>
      hasKnownWindow || effectiveUsedTokens > 0 || hasComposition;

  /// 返回裁剪至 `[0.0, 1.0]` 的占用比例；未知窗口时返回 `null`。
  double? get ratio {
    if (!hasKnownWindow) {
      return null;
    }
    return (effectiveUsedTokens / contextWindowTokens).clamp(0.0, 1.0);
  }

  /// 返回可读百分比整数（`0`–`100`）；未知窗口时返回 `null`。
  int? get percent => ratio == null ? null : (ratio! * 100).round();

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      other is ContextWindowSnapshot &&
          usedTokens == other.usedTokens &&
          contextWindowTokens == other.contextWindowTokens &&
          inputTokens == other.inputTokens &&
          outputTokens == other.outputTokens &&
          thoughtTokens == other.thoughtTokens &&
          cacheReadTokens == other.cacheReadTokens &&
          cacheWriteTokens == other.cacheWriteTokens &&
          compacted == other.compacted &&
          composition == other.composition;

  @override
  int get hashCode => Object.hash(
    usedTokens,
    contextWindowTokens,
    inputTokens,
    outputTokens,
    thoughtTokens,
    cacheReadTokens,
    cacheWriteTokens,
    compacted,
    composition,
  );
}

/// 从按时间升序排列的工具载荷序列 [events] 中倒序提取最新计划步骤（旧版 Daemon 只读兜底）。
///
/// 识别与桌面端一致的计划工具名；若最近一次有效计划调用传入空数组 `[]`，
/// 返回空列表表示清空当前计划托盘（M06 清空语义）。
List<PlanStepModel> extractSessionPlanEntries(List<PlanToolEvent> events) {
  for (var i = events.length - 1; i >= 0; i--) {
    final ev = events[i];
    if (!_isPlanToolName(ev.toolName)) {
      continue;
    }
    final parsed =
        _parseStepsPayload(ev.inputJson) ?? _parseStepsPayload(ev.output);
    if (parsed != null) {
      return List<PlanStepModel>.unmodifiable(parsed);
    }
  }
  return const <PlanStepModel>[];
}

// ==============================
// 私有工具名匹配与 JSON 解析逻辑
// ==============================

const Set<String> _planToolNames = <String>{
  'plan',
  'update_plan',
  'plan_update',
  'update_steps',
  'set_steps',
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
  if (trimmed.isEmpty ||
      (!trimmed.startsWith('{') && !trimmed.startsWith('['))) {
    return null;
  }
  try {
    final decoded = jsonDecode(trimmed);
    dynamic listCandidate;
    if (decoded is List) {
      listCandidate = decoded;
    } else if (decoded is Map<String, dynamic>) {
      listCandidate =
          decoded['steps'] ??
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
        steps.add(
          PlanStepModel(title: entry.trim(), status: PlanStepStatus.pending),
        );
        continue;
      }
      if (entry is Map) {
        final title =
            (entry['title'] ??
                    entry['content'] ??
                    entry['subject'] ??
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
        final id = (entry['id'] ?? '').toString().trim();
        final activeLabel =
            (entry['active_label'] ??
                    entry['activeLabel'] ??
                    entry['activeForm'] ??
                    '')
                .toString()
                .trim();
        final description = (entry['description'] ?? '').toString().trim();
        final priority = (entry['priority'] ?? '').toString().trim();
        final owner = (entry['owner'] ?? '').toString().trim();
        final blockedBy = _parseBlockedBy(
          entry['blocked_by'] ?? entry['blockedBy'],
        );
        steps.add(
          PlanStepModel(
            id: id,
            title: title,
            status: _parseStepStatus(statusRaw),
            activeLabel: activeLabel,
            description: description,
            priority: priority,
            blockedBy: blockedBy,
            owner: owner,
          ),
        );
      }
    }
    return steps.isEmpty ? null : steps;
  } catch (_) {
    return null;
  }
}

List<String> _parseBlockedBy(Object? raw) {
  if (raw is! List) {
    return const <String>[];
  }
  final out = <String>[];
  for (final item in raw) {
    final value = item?.toString().trim() ?? '';
    if (value.isNotEmpty) {
      out.add(value);
    }
  }
  return out.isEmpty ? const <String>[] : List<String>.unmodifiable(out);
}

PlanStepStatus _parseStepStatus(String raw) {
  return switch (raw.trim().toLowerCase()) {
    'done' ||
    'completed' ||
    'complete' ||
    'finished' ||
    'success' => PlanStepStatus.completed,
    'in_progress' ||
    'in-progress' ||
    'inprogress' ||
    'running' ||
    'active' => PlanStepStatus.inProgress,
    'failed' || 'fail' || 'error' || 'errored' => PlanStepStatus.failed,
    'skipped' ||
    'skip' ||
    'omitted' ||
    'cancelled' ||
    'canceled' => PlanStepStatus.skipped,
    _ => PlanStepStatus.pending,
  };
}
