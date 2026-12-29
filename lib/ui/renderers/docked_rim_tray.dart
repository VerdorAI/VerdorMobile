/// 输入舱顶沿无缝融合式 `DockedRim` 托盘（纯 `package:flutter/widgets.dart`）。
///
/// 依据 `design/0018`、`design/0019`、`design/0038`、`design/0075`、`design/0083`、
/// `design/0096`、`spec/0007` 与 `spec/0008`：
/// - 直接停靠于输入舱顶沿，支持在「待确认事项（权限审批 / 双轨交互问答 / 扩展写操作确认）」与
///   「执行计划清单」之间平滑切换，多条待决项时顶栏提供 `1 / N` 左右翻页胶囊；
/// - 对常规 `permission` 审批保持高危生物识别二元/三态权限确认与既有测试锚点，
///   对交互式阻塞提问与非阻塞回合提问嵌入 [ElicitationCardRenderer]，
///   对插件宿主写操作审批嵌入 [PluginApprovalCardRenderer]；
/// - 执行计划完整支持五态呈现（完成划除 / 进行中高亮 / 待办空心环 / 已跳过斜体 / 失败警示）、
///   收起态优先 `activeLabel` 动名词与多步并行计数、计划级 `explanation`、未完成 `blockedBy`
///   前置依赖提示，以及全 `skipped` 退化态防误报完成。
library;

import 'package:flutter/widgets.dart';
import 'package:verdor_mobile/domain/approval/approval_models.dart';
import 'package:verdor_mobile/domain/approval/plugin_approval_models.dart';
import 'package:verdor_mobile/domain/timeline/plan_extractor.dart';
import 'package:verdor_mobile/ui/icons/verdor_icons.dart';
import 'package:verdor_mobile/ui/renderers/elicitation_renderer.dart';
import 'package:verdor_mobile/ui/renderers/plugin_approval_card_renderer.dart';
import 'package:verdor_mobile/ui/theme/paper_ink_tokens.dart';

/// 顶沿融合托盘当前展示模式。
enum DockedRimMode {
  /// 权限审批与交互问答卡片模式。
  approval,

  /// 多步骤计划清单模式。
  plan,
}

/// 输入舱顶沿融合式托盘组件（纯 `widgets.dart`，零反向依赖）。
///
/// 内部维护待决项翻页索引、审批/计划模式切换与计划清单折叠状态，在 `didUpdateWidget`
/// 中响应新增待决事项或计划步骤更新并自动收敛展示模式；适用于嵌入输入舱正上方（要求父级提供有限宽度约束）。
class DockedRimTray extends StatefulWidget {
  /// 构造顶沿融合托盘。
  const DockedRimTray({
    super.key,
    required this.tokens,
    this.pendingApproval,
    this.pendingApprovals = const <PendingApproval>[],
    this.pendingTurnQuestion,
    this.pendingPluginApprovals = const <PendingPluginApproval>[],
    this.activePlan,
    this.planSteps = const <PlanStepModel>[],
    this.planTitle = '',
    this.planExplanation = '',
    this.onDecideApproval,
    this.onResolveStructuredApproval,
    this.onOpenExternalUrl,
    this.onReplyTurnQuestion,
    this.onDecidePluginApproval,
  });

  /// 当前主题令牌。
  final PaperInkTokens tokens;

  /// 当前会话优先单条待审批项（当 [pendingApprovals] 为空时作为兼容输入自动退化为单元素列表）。
  final PendingApproval? pendingApproval;

  /// 当前会话待决或近期已决审批与阻塞式交互提问队列。
  final List<PendingApproval> pendingApprovals;

  /// 当前会话尾轮未作答的非阻塞回合提问（轨道 B）。
  final PendingTurnAskQuestion? pendingTurnQuestion;

  /// 当前会话关联的待拍板插件宿主写操作审批列表。
  final List<PendingPluginApproval> pendingPluginApprovals;

  /// 当前生效的主会话执行计划快照（优先提供步骤列表、标题与 `explanation`）。
  final SessionPlanModel? activePlan;

  /// 当前会话实时归约出的计划步骤清单（当 [activePlan] 为空时生效）。
  final List<PlanStepModel> planSteps;

  /// 可选计划标题覆写（为空时回退至 [activePlan] 标题或「任务计划」）。
  final String planTitle;

  /// 可选计划级说明文案覆写（为空时回退至 [activePlan] 的说明文案）。
  final String planExplanation;

  /// 常规权限审批裁决回调（`allow` 是否允许，`allowAlways` 是否始终允许）。
  final void Function(
    String approvalId, {
    required bool allow,
    bool allowAlways,
  })?
  onDecideApproval;

  /// 结构化阻塞问答、表单或外链审批提交回调。
  final void Function(String approvalId, EncodedApprovalResolution resolution)?
  onResolveStructuredApproval;

  /// 打开 ACP 外部浏览器授权链接回调。
  final Future<bool> Function(String url)? onOpenExternalUrl;

  /// 提交非阻塞回合结束型 `ask_question` 回答回调。
  final void Function(
    PendingTurnAskQuestion question,
    AskQuestionSubmission submission,
  )?
  onReplyTurnQuestion;

  /// 批准或拒绝插件宿主写操作审批回调。
  final void Function(
    String approvalId, {
    required bool approve,
    String reason,
  })?
  onDecidePluginApproval;

  @override
  State<DockedRimTray> createState() => _DockedRimTrayState();
}

// ==============================
// 私有顶沿托盘待决项编排、模式切换与计划步骤构建
// ==============================

sealed class _RimDecisionEntry {
  const _RimDecisionEntry();

  bool get isActionable;
}

final class _RimBlockingApprovalEntry extends _RimDecisionEntry {
  const _RimBlockingApprovalEntry(this.approval);

  final PendingApproval approval;

  @override
  bool get isActionable => approval.state == ApprovalDecisionState.pending;
}

final class _RimTurnQuestionEntry extends _RimDecisionEntry {
  const _RimTurnQuestionEntry(this.question);

  final PendingTurnAskQuestion question;

  @override
  bool get isActionable => true;
}

final class _RimPluginApprovalEntry extends _RimDecisionEntry {
  const _RimPluginApprovalEntry(this.approval);

  final PendingPluginApproval approval;

  @override
  bool get isActionable =>
      approval.lifecycle == PluginApprovalLifecycle.pending;
}

class _PlanSummary {
  const _PlanSummary({
    required this.doneCount,
    required this.effectiveTotal,
    required this.inProgressCount,
    required this.allDone,
    required this.allSkipped,
    required this.hasFailed,
    required this.collapsedSummary,
  });

  factory _PlanSummary.fromSteps(List<PlanStepModel> steps) {
    var completed = 0;
    var skipped = 0;
    var failed = 0;
    var pending = 0;
    var inProgress = 0;
    PlanStepModel? firstInProgress;
    PlanStepModel? firstFailed;
    PlanStepModel? firstPending;

    for (final step in steps) {
      switch (step.status) {
        case PlanStepStatus.completed:
          completed++;
        case PlanStepStatus.skipped:
          skipped++;
        case PlanStepStatus.failed:
          failed++;
          firstFailed ??= step;
        case PlanStepStatus.inProgress:
          inProgress++;
          firstInProgress ??= step;
        case PlanStepStatus.pending:
          pending++;
          firstPending ??= step;
      }
    }

    final total = steps.length;
    final effectiveTotal = total - skipped;
    final allSkipped = total > 0 && skipped == total;
    final hasFailed = failed > 0;
    final allDone =
        completed > 0 && failed == 0 && pending == 0 && inProgress == 0;

    final String summary;
    if (firstInProgress != null) {
      final base = firstInProgress.displayActiveLabel;
      summary = inProgress > 1 ? '$base · 等 $inProgress 项进行中' : base;
    } else if (allDone) {
      summary = '已完成全部 $completed 项步骤';
    } else if (allSkipped) {
      summary = '全部步骤已跳过';
    } else if (firstFailed != null) {
      summary = '步骤执行失败 · ${firstFailed.title}';
    } else if (firstPending != null) {
      summary = firstPending.title;
    } else {
      summary = steps.last.title;
    }

    return _PlanSummary(
      doneCount: completed,
      effectiveTotal: effectiveTotal,
      inProgressCount: inProgress,
      allDone: allDone,
      allSkipped: allSkipped,
      hasFailed: hasFailed,
      collapsedSummary: summary,
    );
  }

  final int doneCount;
  final int effectiveTotal;
  final int inProgressCount;
  final bool allDone;
  final bool allSkipped;
  final bool hasFailed;
  final String collapsedSummary;

  String get switchChipLabel =>
      allSkipped ? '计划 已跳过' : '计划 $doneCount/$effectiveTotal';

  String get planStatusChipLabel {
    if (allSkipped) {
      return '已跳过';
    }
    if (hasFailed) {
      return '有失败项 $doneCount/$effectiveTotal';
    }
    if (allDone) {
      return '已完成 $doneCount/$effectiveTotal';
    }
    return '计划 $doneCount/$effectiveTotal';
  }
}

enum _ChipTone { neutral, active, amber, destructive, done }

class _DockedRimTrayState extends State<DockedRimTray> {
  DockedRimMode _mode = DockedRimMode.approval;
  bool _planExpanded = false;
  int _decisionIndex = 0;

  List<PlanStepModel> get _effectiveSteps =>
      widget.activePlan != null ? widget.activePlan!.entries : widget.planSteps;

  String get _effectiveTitle {
    final override = widget.planTitle.trim();
    if (override.isNotEmpty) {
      return override;
    }
    final fromPlan = widget.activePlan?.title.trim() ?? '';
    return fromPlan.isNotEmpty ? fromPlan : '任务计划';
  }

  String get _effectiveExplanation {
    final override = widget.planExplanation.trim();
    if (override.isNotEmpty) {
      return override;
    }
    return widget.activePlan?.explanation.trim() ?? '';
  }

  static List<_RimDecisionEntry> _collectDecisionEntries(DockedRimTray w) {
    final rawApprovals = w.pendingApprovals.isNotEmpty
        ? w.pendingApprovals
        : (w.pendingApproval != null
              ? <PendingApproval>[w.pendingApproval!]
              : const <PendingApproval>[]);

    final actionable = <_RimDecisionEntry>[
      for (final a in rawApprovals)
        if (a.state == ApprovalDecisionState.pending)
          _RimBlockingApprovalEntry(a),
      if (w.pendingTurnQuestion != null)
        _RimTurnQuestionEntry(w.pendingTurnQuestion!),
      for (final p in w.pendingPluginApprovals)
        if (p.lifecycle == PluginApprovalLifecycle.pending)
          _RimPluginApprovalEntry(p),
    ];
    if (actionable.isNotEmpty) {
      return actionable;
    }

    // 无待拍板项时保留最新单行已决回执，与既有单审批回执体验一致。
    if (w.pendingApproval != null) {
      return <_RimDecisionEntry>[_RimBlockingApprovalEntry(w.pendingApproval!)];
    }
    if (rawApprovals.isNotEmpty) {
      return <_RimDecisionEntry>[_RimBlockingApprovalEntry(rawApprovals.first)];
    }
    if (w.pendingPluginApprovals.isNotEmpty) {
      return <_RimDecisionEntry>[
        _RimPluginApprovalEntry(w.pendingPluginApprovals.first),
      ];
    }
    return const <_RimDecisionEntry>[];
  }

  static int _countActionable(List<_RimDecisionEntry> entries) {
    var count = 0;
    for (final e in entries) {
      if (e.isActionable) {
        count++;
      }
    }
    return count;
  }

  @override
  void didUpdateWidget(covariant DockedRimTray oldWidget) {
    super.didUpdateWidget(oldWidget);
    final oldEntries = _collectDecisionEntries(oldWidget);
    final nextEntries = _collectDecisionEntries(widget);
    final oldActionable = _countActionable(oldEntries);
    final nextActionable = _countActionable(nextEntries);
    final steps = _effectiveSteps;

    if (nextEntries.isEmpty && steps.isNotEmpty) {
      _mode = DockedRimMode.plan;
    } else if (nextActionable > oldActionable ||
        (oldEntries.isEmpty && nextEntries.isNotEmpty)) {
      _mode = DockedRimMode.approval;
    }

    if (nextEntries.isEmpty) {
      _decisionIndex = 0;
    } else {
      _decisionIndex = _decisionIndex.clamp(0, nextEntries.length - 1);
    }

    if (steps.isEmpty && _planExpanded) {
      _planExpanded = false;
    }
  }

  @override
  Widget build(BuildContext context) {
    final entries = _collectDecisionEntries(widget);
    final plans = _effectiveSteps;
    if (entries.isEmpty && plans.isEmpty) {
      return const SizedBox.shrink();
    }

    final safeIdx = entries.isEmpty
        ? 0
        : _decisionIndex.clamp(0, entries.length - 1);
    final showApproval =
        entries.isNotEmpty &&
        (_mode == DockedRimMode.approval || plans.isEmpty);
    final t = widget.tokens;
    final summary = plans.isEmpty ? null : _PlanSummary.fromSteps(plans);
    final actionableCount = _countActionable(entries);

    return Container(
      margin: const EdgeInsets.symmetric(horizontal: 10),
      padding: const EdgeInsets.fromLTRB(13, 10, 13, 10),
      decoration: BoxDecoration(
        color: t.sidebar,
        borderRadius: const BorderRadius.vertical(
          top: Radius.circular(MobileRadii.card),
        ),
        border: Border(
          top: BorderSide(color: t.border),
          left: BorderSide(color: t.border),
          right: BorderSide(color: t.border),
        ),
      ),
      child: showApproval
          ? _buildDecisionBody(
              t,
              entry: entries[safeIdx],
              currentIndex: safeIdx,
              totalEntries: entries.length,
              plans: plans,
              summary: summary,
            )
          : _buildPlanBody(
              t,
              actionableCount: actionableCount,
              plans: plans,
              summary: summary!,
            ),
    );
  }

  Widget _buildDecisionBody(
    PaperInkTokens t, {
    required _RimDecisionEntry entry,
    required int currentIndex,
    required int totalEntries,
    required List<PlanStepModel> plans,
    required _PlanSummary? summary,
  }) {
    return switch (entry) {
      _RimBlockingApprovalEntry(:final approval) => _buildBlockingApprovalBody(
        t,
        approval: approval,
        currentIndex: currentIndex,
        totalEntries: totalEntries,
        plans: plans,
        summary: summary,
      ),
      _RimTurnQuestionEntry(:final question) => _buildTurnQuestionBody(
        t,
        question: question,
        currentIndex: currentIndex,
        totalEntries: totalEntries,
        plans: plans,
        summary: summary,
      ),
      _RimPluginApprovalEntry(:final approval) => _buildPluginApprovalBody(
        t,
        approval: approval,
        currentIndex: currentIndex,
        totalEntries: totalEntries,
        plans: plans,
        summary: summary,
      ),
    };
  }

  Widget _buildBlockingApprovalBody(
    PaperInkTokens t, {
    required PendingApproval approval,
    required int currentIndex,
    required int totalEntries,
    required List<PlanStepModel> plans,
    required _PlanSummary? summary,
  }) {
    final isPending = approval.state == ApprovalDecisionState.pending;
    if (!isPending) {
      final receiptText = switch (approval.state) {
        ApprovalDecisionState.allowed => '已通过验证并放行 · 正在继续执行',
        ApprovalDecisionState.denied => '已拒绝该操作',
        ApprovalDecisionState.resolvedElsewhere =>
          '已在 ${approval.resolvedByDevice ?? '其他设备'} 处理',
        ApprovalDecisionState.pending => '',
      };
      return Row(
        children: <Widget>[
          VerdorIcon(
            approval.state == ApprovalDecisionState.denied
                ? VerdorIconKind.close
                : VerdorIconKind.check,
            size: 14,
            color: approval.state == ApprovalDecisionState.denied
                ? t.destructive
                : t.done,
          ),
          const SizedBox(width: 6),
          Expanded(
            child: Text(
              receiptText,
              style: TextStyle(
                fontSize: 12,
                fontWeight: FontWeight.w600,
                color: approval.state == ApprovalDecisionState.denied
                    ? t.destructive
                    : t.done,
              ),
            ),
          ),
          if (plans.isNotEmpty && summary != null)
            _buildSwitchChip(
              t,
              label: summary.switchChipLabel,
              tone: summary.hasFailed
                  ? _ChipTone.destructive
                  : _ChipTone.neutral,
              onTap: () => setState(() {
                _mode = DockedRimMode.plan;
                _planExpanded = true;
              }),
            ),
        ],
      );
    }

    // 轻量跨会话通知骨架门禁：在完整 input_json / tool_meta 水合前严禁展示放行按钮，仅允许拒绝或等待原位升级。
    if (approval.isLightweightNotice) {
      return Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: <Widget>[
          _buildDecisionTopBar(
            t,
            title: approval.title.trim().isNotEmpty
                ? '需要确认 · ${approval.title}'
                : '需要确认',
            currentIndex: currentIndex,
            totalEntries: totalEntries,
            plans: plans,
            summary: summary,
          ),
          if (approval.commandPreview.trim().isNotEmpty) ...<Widget>[
            const SizedBox(height: 8),
            Container(
              width: double.infinity,
              padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 7),
              decoration: BoxDecoration(
                color: t.card,
                borderRadius: BorderRadius.circular(MobileRadii.ctrl - 2),
                border: Border.all(color: t.border),
              ),
              child: SingleChildScrollView(
                scrollDirection: Axis.horizontal,
                child: Text(
                  approval.commandPreview,
                  style: TextStyle(
                    fontSize: 11.5,
                    fontFamily: 'monospace',
                    color: t.foreground,
                  ),
                ),
              ),
            ),
          ],
          const SizedBox(height: 9),
          Row(
            children: <Widget>[
              Expanded(
                child: Container(
                  height: 34,
                  padding: const EdgeInsets.symmetric(horizontal: 10),
                  alignment: Alignment.centerLeft,
                  decoration: BoxDecoration(
                    color: t.card,
                    borderRadius: BorderRadius.circular(MobileRadii.ctrl),
                    border: Border.all(color: t.border),
                  ),
                  child: Text(
                    '正在同步完整确认内容…',
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                    style: TextStyle(fontSize: 12, color: t.mutedForeground),
                  ),
                ),
              ),
              const SizedBox(width: 6),
              GestureDetector(
                key: ValueKey<String>('rim_deny_${approval.approvalId}'),
                onTap: () =>
                    _invokeBinaryApproval(approval.approvalId, allow: false),
                child: Container(
                  height: 34,
                  padding: const EdgeInsets.symmetric(horizontal: 12),
                  alignment: Alignment.center,
                  decoration: BoxDecoration(
                    color: t.destructiveSoft,
                    borderRadius: BorderRadius.circular(MobileRadii.ctrl),
                  ),
                  child: Text(
                    '拒绝',
                    style: TextStyle(
                      fontSize: 12,
                      fontWeight: FontWeight.w600,
                      color: t.destructive,
                    ),
                  ),
                ),
              ),
            ],
          ),
        ],
      );
    }

    // 交互式非二元权限问询（问卷 / 单选 / 输入 / 编辑器 / ACP 表单 / 外链 / 未知安全降级）。
    if (approval.kind != MobileApprovalKind.permission) {
      return Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: <Widget>[
          if (totalEntries > 1 ||
              (plans.isNotEmpty && summary != null)) ...<Widget>[
            _buildDecisionTopBar(
              t,
              title: '待您确认 · ${approval.title}',
              currentIndex: currentIndex,
              totalEntries: totalEntries,
              plans: plans,
              summary: summary,
            ),
            const SizedBox(height: 8),
          ],
          ElicitationCardRenderer.blockingApproval(
            key: ValueKey<String>('rim_elicitation_${approval.approvalId}'),
            tokens: t,
            approval: approval,
            onResolve: (resolution) {
              if (widget.onResolveStructuredApproval != null) {
                widget.onResolveStructuredApproval!(
                  approval.approvalId,
                  resolution,
                );
              } else {
                widget.onDecideApproval?.call(
                  approval.approvalId,
                  allow: resolution.allow,
                  allowAlways: resolution.allowAlways,
                );
              }
            },
            onOpenExternalUrl: widget.onOpenExternalUrl,
          ),
        ],
      );
    }

    // 标准高危生物识别二元/三态权限卡片（100% 保持既有测试锚点与交互布局）。
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: <Widget>[
        _buildDecisionTopBar(
          t,
          title: '需要确认 · ${approval.title}',
          currentIndex: currentIndex,
          totalEntries: totalEntries,
          plans: plans,
          summary: summary,
        ),
        const SizedBox(height: 8),
        Container(
          width: double.infinity,
          padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 7),
          decoration: BoxDecoration(
            color: t.card,
            borderRadius: BorderRadius.circular(MobileRadii.ctrl - 2),
            border: Border.all(color: t.border),
          ),
          child: SingleChildScrollView(
            scrollDirection: Axis.horizontal,
            child: Text(
              approval.commandPreview,
              style: TextStyle(
                fontSize: 11.5,
                fontFamily: 'monospace',
                color: t.foreground,
              ),
            ),
          ),
        ),
        if (approval.requiresBiometric) ...<Widget>[
          const SizedBox(height: 6),
          Text(
            '高风险命令已启用系统生物识别保护。',
            style: TextStyle(fontSize: 11, color: t.mutedForeground),
          ),
        ],
        const SizedBox(height: 9),
        Row(
          children: <Widget>[
            Expanded(
              flex: 5,
              child: GestureDetector(
                key: ValueKey<String>('rim_allow_${approval.approvalId}'),
                onTap: () =>
                    _invokeBinaryApproval(approval.approvalId, allow: true),
                child: Container(
                  height: 34,
                  alignment: Alignment.center,
                  decoration: BoxDecoration(
                    color: t.primary,
                    borderRadius: BorderRadius.circular(MobileRadii.ctrl),
                  ),
                  child: Row(
                    mainAxisSize: MainAxisSize.min,
                    children: <Widget>[
                      if (approval.requiresBiometric) ...<Widget>[
                        VerdorIcon(
                          VerdorIconKind.faceId,
                          size: 14,
                          color: t.primaryForeground,
                        ),
                        const SizedBox(width: 5),
                      ],
                      Text(
                        approval.requiresBiometric ? '验证并允许' : '允许',
                        style: TextStyle(
                          fontSize: 12.5,
                          fontWeight: FontWeight.w600,
                          color: t.primaryForeground,
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            ),
            if (!approval.disallowAllowAlways) ...<Widget>[
              const SizedBox(width: 6),
              Expanded(
                flex: 3,
                child: GestureDetector(
                  onTap: () => _invokeBinaryApproval(
                    approval.approvalId,
                    allow: true,
                    allowAlways: true,
                  ),
                  child: Container(
                    height: 34,
                    alignment: Alignment.center,
                    decoration: BoxDecoration(
                      color: t.secondary,
                      borderRadius: BorderRadius.circular(MobileRadii.ctrl),
                    ),
                    child: Text(
                      '始终允许',
                      style: TextStyle(
                        fontSize: 12,
                        fontWeight: FontWeight.w500,
                        color: t.foreground,
                      ),
                    ),
                  ),
                ),
              ),
            ],
            const SizedBox(width: 6),
            GestureDetector(
              key: ValueKey<String>('rim_deny_${approval.approvalId}'),
              onTap: () =>
                  _invokeBinaryApproval(approval.approvalId, allow: false),
              child: Container(
                height: 34,
                padding: const EdgeInsets.symmetric(horizontal: 12),
                alignment: Alignment.center,
                decoration: BoxDecoration(
                  color: t.destructiveSoft,
                  borderRadius: BorderRadius.circular(MobileRadii.ctrl),
                ),
                child: Text(
                  '拒绝',
                  style: TextStyle(
                    fontSize: 12,
                    fontWeight: FontWeight.w600,
                    color: t.destructive,
                  ),
                ),
              ),
            ),
          ],
        ),
      ],
    );
  }

  void _invokeBinaryApproval(
    String approvalId, {
    required bool allow,
    bool allowAlways = false,
  }) {
    if (widget.onDecideApproval != null) {
      widget.onDecideApproval!(
        approvalId,
        allow: allow,
        allowAlways: allowAlways,
      );
      return;
    }
    widget.onResolveStructuredApproval?.call(
      approvalId,
      EncodedApprovalResolution(allow: allow, allowAlways: allowAlways),
    );
  }

  Widget _buildTurnQuestionBody(
    PaperInkTokens t, {
    required PendingTurnAskQuestion question,
    required int currentIndex,
    required int totalEntries,
    required List<PlanStepModel> plans,
    required _PlanSummary? summary,
  }) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: <Widget>[
        if (totalEntries > 1 ||
            (plans.isNotEmpty && summary != null)) ...<Widget>[
          _buildDecisionTopBar(
            t,
            title: '待您补充决策',
            currentIndex: currentIndex,
            totalEntries: totalEntries,
            plans: plans,
            summary: summary,
          ),
          const SizedBox(height: 8),
        ],
        ElicitationCardRenderer.turnQuestion(
          key: ValueKey<String>('rim_turn_question_${question.toolCallId}'),
          tokens: t,
          turnQuestion: question,
          onReply: (submission) =>
              widget.onReplyTurnQuestion?.call(question, submission),
        ),
      ],
    );
  }

  Widget _buildPluginApprovalBody(
    PaperInkTokens t, {
    required PendingPluginApproval approval,
    required int currentIndex,
    required int totalEntries,
    required List<PlanStepModel> plans,
    required _PlanSummary? summary,
  }) {
    final label = approval.pluginDisplayName.trim().isNotEmpty
        ? '扩展确认 · ${approval.pluginDisplayName.trim()}'
        : '扩展确认 · ${approval.actionKindLabel}';
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: <Widget>[
        if (totalEntries > 1 ||
            (plans.isNotEmpty && summary != null)) ...<Widget>[
          _buildDecisionTopBar(
            t,
            title: label,
            currentIndex: currentIndex,
            totalEntries: totalEntries,
            plans: plans,
            summary: summary,
          ),
          const SizedBox(height: 8),
        ],
        PluginApprovalCardRenderer(
          key: ValueKey<String>('rim_plugin_approval_${approval.approvalId}'),
          tokens: t,
          approval: approval,
          onDecide: widget.onDecidePluginApproval,
        ),
      ],
    );
  }

  Widget _buildDecisionTopBar(
    PaperInkTokens t, {
    required String title,
    required int currentIndex,
    required int totalEntries,
    required List<PlanStepModel> plans,
    required _PlanSummary? summary,
  }) {
    return Row(
      children: <Widget>[
        Container(
          width: 7,
          height: 7,
          decoration: BoxDecoration(color: t.amber, shape: BoxShape.circle),
        ),
        const SizedBox(width: 6),
        Expanded(
          child: Text(
            title,
            overflow: TextOverflow.ellipsis,
            style: TextStyle(
              fontSize: 12.5,
              fontWeight: FontWeight.w600,
              color: t.foreground,
            ),
          ),
        ),
        if (totalEntries > 1) ...<Widget>[
          const SizedBox(width: 6),
          _buildDecisionPagerChip(t, currentIndex, totalEntries),
        ],
        if (plans.isNotEmpty && summary != null) ...<Widget>[
          const SizedBox(width: 6),
          _buildSwitchChip(
            t,
            label: summary.switchChipLabel,
            tone: summary.hasFailed ? _ChipTone.destructive : _ChipTone.neutral,
            onTap: () => setState(() {
              _mode = DockedRimMode.plan;
              _planExpanded = true;
            }),
          ),
        ],
      ],
    );
  }

  Widget _buildDecisionPagerChip(
    PaperInkTokens t,
    int currentIndex,
    int totalEntries,
  ) {
    final canPrev = currentIndex > 0;
    final canNext = currentIndex < totalEntries - 1;
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 6, vertical: 2.5),
      decoration: BoxDecoration(
        color: t.amberSoft,
        borderRadius: BorderRadius.circular(MobileRadii.pill),
        border: Border.all(color: t.amberBorder),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: <Widget>[
          GestureDetector(
            key: const ValueKey<String>('rim_decision_prev'),
            behavior: HitTestBehavior.opaque,
            onTap: canPrev
                ? () => setState(() => _decisionIndex = currentIndex - 1)
                : null,
            child: Padding(
              padding: const EdgeInsets.symmetric(horizontal: 2),
              child: VerdorIcon(
                VerdorIconKind.chevronLeft,
                size: 12,
                color: canPrev ? t.amber : t.mutedForeground,
              ),
            ),
          ),
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 3),
            child: Text(
              '${currentIndex + 1} / $totalEntries',
              style: TextStyle(
                fontSize: 11,
                fontFamily: 'monospace',
                fontWeight: FontWeight.w600,
                color: t.amber,
              ),
            ),
          ),
          GestureDetector(
            key: const ValueKey<String>('rim_decision_next'),
            behavior: HitTestBehavior.opaque,
            onTap: canNext
                ? () => setState(() => _decisionIndex = currentIndex + 1)
                : null,
            child: Padding(
              padding: const EdgeInsets.symmetric(horizontal: 2),
              child: VerdorIcon(
                VerdorIconKind.chevronRight,
                size: 12,
                color: canNext ? t.amber : t.mutedForeground,
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildPlanBody(
    PaperInkTokens t, {
    required int actionableCount,
    required List<PlanStepModel> plans,
    required _PlanSummary summary,
  }) {
    final explanation = _effectiveExplanation;
    final heading = _effectiveTitle;
    final expandedHeading = summary.allDone
        ? '$heading · 全部完成 ${summary.doneCount}/${summary.effectiveTotal}'
        : summary.allSkipped
        ? '$heading · 全部已跳过'
        : summary.hasFailed
        ? '$heading · 有失败项 ${summary.doneCount}/${summary.effectiveTotal}'
        : '$heading · 已完成 ${summary.doneCount}/${summary.effectiveTotal}';

    final chipTone = summary.hasFailed
        ? _ChipTone.destructive
        : summary.allDone
        ? _ChipTone.done
        : _planExpanded
        ? _ChipTone.active
        : _ChipTone.neutral;

    final stepsById = <String, PlanStepModel>{
      for (final step in plans)
        if (step.id.isNotEmpty) step.id: step,
    };

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: <Widget>[
        GestureDetector(
          key: const ValueKey<String>('rim_plan_header'),
          behavior: HitTestBehavior.opaque,
          onTap: () => setState(() => _planExpanded = !_planExpanded),
          child: Row(
            children: <Widget>[
              _buildPlanHeaderLeading(t, summary),
              const SizedBox(width: 6),
              Expanded(
                child: Text(
                  _planExpanded ? expandedHeading : summary.collapsedSummary,
                  overflow: TextOverflow.ellipsis,
                  style: TextStyle(
                    fontSize: 12,
                    fontWeight: FontWeight.w600,
                    color:
                        summary.hasFailed &&
                            summary.inProgressCount == 0 &&
                            !_planExpanded
                        ? t.destructive
                        : summary.allSkipped && !_planExpanded
                        ? t.mutedForeground
                        : t.foreground,
                  ),
                ),
              ),
              if (actionableCount > 0) ...<Widget>[
                const SizedBox(width: 6),
                _buildSwitchChip(
                  t,
                  label: actionableCount > 1
                      ? '查看审批卡 ($actionableCount)'
                      : '查看审批卡',
                  tone: _ChipTone.amber,
                  onTap: () => setState(() => _mode = DockedRimMode.approval),
                ),
              ],
              const SizedBox(width: 6),
              _buildSwitchChip(
                t,
                label: summary.planStatusChipLabel,
                tone: chipTone,
                onTap: () => setState(() => _planExpanded = !_planExpanded),
              ),
            ],
          ),
        ),
        if (_planExpanded) ...<Widget>[
          if (explanation.isNotEmpty) ...<Widget>[
            const SizedBox(height: 6),
            Text(
              explanation,
              style: TextStyle(
                fontSize: 11.5,
                height: 1.45,
                color: t.mutedForeground,
              ),
            ),
          ],
          const SizedBox(height: 8),
          ConstrainedBox(
            constraints: const BoxConstraints(maxHeight: 240),
            child: SingleChildScrollView(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: <Widget>[
                  for (final step in plans)
                    _buildPlanStepRow(t, step, stepsById),
                ],
              ),
            ),
          ),
        ],
      ],
    );
  }

  Widget _buildPlanHeaderLeading(PaperInkTokens t, _PlanSummary summary) {
    if (summary.allDone) {
      return VerdorIcon(VerdorIconKind.check, size: 13.5, color: t.done);
    }
    if (summary.hasFailed && summary.inProgressCount == 0) {
      return _buildFailedBadge(t);
    }
    if (summary.allSkipped) {
      return Container(
        width: 9,
        height: 2,
        margin: const EdgeInsets.symmetric(horizontal: 2),
        color: t.mutedForeground,
      );
    }
    if (summary.inProgressCount > 0) {
      return Container(
        width: 8,
        height: 8,
        margin: const EdgeInsets.symmetric(horizontal: 2.5),
        decoration: BoxDecoration(color: t.primary, shape: BoxShape.circle),
      );
    }
    return VerdorIcon(VerdorIconKind.layers, size: 13.5, color: t.emphasis);
  }

  Widget _buildPlanStepRow(
    PaperInkTokens t,
    PlanStepModel step,
    Map<String, PlanStepModel> stepsById,
  ) {
    final isCompleted = step.status == PlanStepStatus.completed;
    final isInProgress = step.status == PlanStepStatus.inProgress;
    final isSkipped = step.status == PlanStepStatus.skipped;
    final isFailed = step.status == PlanStepStatus.failed;
    final blockedHint = _resolveBlockedHint(step, stepsById);

    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 3.5),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: <Widget>[
          Padding(
            padding: const EdgeInsets.only(top: 2),
            child: _buildStepDot(t, step.status),
          ),
          const SizedBox(width: 8),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: <Widget>[
                Text(
                  step.title,
                  style: TextStyle(
                    fontSize: 12,
                    height: 1.35,
                    color: isCompleted || isSkipped
                        ? t.mutedForeground
                        : isFailed
                        ? t.destructive
                        : t.foreground,
                    fontWeight: isInProgress || isFailed
                        ? FontWeight.w600
                        : FontWeight.w400,
                    fontStyle: isSkipped ? FontStyle.italic : FontStyle.normal,
                    decoration: isCompleted
                        ? TextDecoration.lineThrough
                        : TextDecoration.none,
                    decorationColor: t.mutedForeground,
                  ),
                ),
                if (blockedHint != null) ...<Widget>[
                  const SizedBox(height: 2),
                  Text(
                    blockedHint,
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                    style: TextStyle(fontSize: 10.5, color: t.mutedForeground),
                  ),
                ],
              ],
            ),
          ),
          if (isSkipped) ...<Widget>[
            const SizedBox(width: 6),
            Text(
              '已跳过',
              style: TextStyle(fontSize: 10.5, color: t.mutedForeground),
            ),
          ] else if (isFailed) ...<Widget>[
            const SizedBox(width: 6),
            Text(
              '失败',
              style: TextStyle(
                fontSize: 10.5,
                fontWeight: FontWeight.w600,
                color: t.destructive,
              ),
            ),
          ],
        ],
      ),
    );
  }

  String? _resolveBlockedHint(
    PlanStepModel step,
    Map<String, PlanStepModel> stepsById,
  ) {
    if (step.blockedBy.isEmpty ||
        step.status == PlanStepStatus.completed ||
        step.status == PlanStepStatus.skipped) {
      return null;
    }
    final unresolved = <String>[];
    for (final depId in step.blockedBy) {
      final upstream = stepsById[depId];
      if (upstream != null &&
          (upstream.status == PlanStepStatus.completed ||
              upstream.status == PlanStepStatus.skipped)) {
        continue;
      }
      final label = upstream != null && upstream.title.isNotEmpty
          ? upstream.title
          : depId;
      if (label.isNotEmpty) {
        unresolved.add(label);
      }
    }
    if (unresolved.isEmpty) {
      return null;
    }
    return '等待前置步骤：${unresolved.join('、')}';
  }

  Widget _buildFailedBadge(PaperInkTokens t) {
    return Container(
      width: 14,
      height: 14,
      alignment: Alignment.center,
      decoration: BoxDecoration(
        color: t.destructiveSoft,
        shape: BoxShape.circle,
      ),
      child: VerdorIcon(VerdorIconKind.close, size: 9.5, color: t.destructive),
    );
  }

  Widget _buildStepDot(PaperInkTokens t, PlanStepStatus status) {
    return switch (status) {
      PlanStepStatus.completed => VerdorIcon(
        VerdorIconKind.check,
        size: 13,
        color: t.done,
      ),
      PlanStepStatus.inProgress => Container(
        width: 8,
        height: 8,
        margin: const EdgeInsets.symmetric(horizontal: 2.5),
        decoration: BoxDecoration(color: t.primary, shape: BoxShape.circle),
      ),
      PlanStepStatus.failed => _buildFailedBadge(t),
      PlanStepStatus.skipped => Container(
        width: 8,
        height: 2,
        margin: const EdgeInsets.symmetric(horizontal: 2.5, vertical: 5),
        color: t.mutedForeground,
      ),
      PlanStepStatus.pending => Container(
        width: 8,
        height: 8,
        margin: const EdgeInsets.symmetric(horizontal: 2.5),
        decoration: BoxDecoration(
          shape: BoxShape.circle,
          border: Border.all(color: t.mutedForeground, width: 1.4),
        ),
      ),
    };
  }

  Widget _buildSwitchChip(
    PaperInkTokens t, {
    required String label,
    required VoidCallback onTap,
    _ChipTone tone = _ChipTone.neutral,
  }) {
    final (bg, fg) = switch (tone) {
      _ChipTone.amber => (t.amberSoft, t.amber),
      _ChipTone.active => (t.emphasisSoft, t.emphasis),
      _ChipTone.destructive => (t.destructiveSoft, t.destructive),
      _ChipTone.done => (t.doneSoft, t.done),
      _ChipTone.neutral => (t.secondary, t.mutedForeground),
    };
    return GestureDetector(
      onTap: onTap,
      child: Container(
        padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 3),
        decoration: BoxDecoration(
          color: bg,
          borderRadius: BorderRadius.circular(MobileRadii.pill),
        ),
        child: Text(
          label,
          style: TextStyle(
            fontSize: 11,
            fontWeight: FontWeight.w600,
            color: fg,
          ),
        ),
      ),
    );
  }
}
