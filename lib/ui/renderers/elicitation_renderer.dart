/// 双轨交互式提问、Pi 原生提示与 ACP 表单/防钓鱼外链问询卡片渲染器（纯 `widgets.dart`）。
///
/// 依据 `design/0018`、`design/0019`、`design/0038`、`design/0083`、`design/0096`
/// 与 `spec/0007`：
/// - 完整保留既有默认构造函数 [ElicitationCardRenderer.new] 向后兼容；
/// - 通过 [ElicitationCardRenderer.blockingApproval] 统一承载阻塞式 `PendingApproval`
///   （多题结构化问卷 `AskUserQuestion`、Pi `confirm/select/input/editor`、ACP `elicitation_form`
///   与防钓鱼主机名高亮加浏览器打开前置门禁的 `elicitation_url`）；
/// - 通过 [ElicitationCardRenderer.turnQuestion] 承载非阻塞回合结束型 `ask_question`，
///   全界面遵循 `spec/0007` 自然中文文案，仅依赖 `package:flutter/widgets.dart`。
library;

import 'dart:async';

import 'package:flutter/widgets.dart';
import 'package:verdor_mobile/domain/approval/approval_models.dart';
import 'package:verdor_mobile/ui/icons/verdor_icons.dart';
import 'package:verdor_mobile/ui/theme/paper_ink_tokens.dart';

/// 结构化多题问答、受限表单与防钓鱼外链交互卡片组件。
///
/// 内部托管所有 [TextEditingController] 与 [FocusNode] 的创建与销毁（`State.dispose`），
/// 要求父级布局提供有限水平宽度约束。
class ElicitationCardRenderer extends StatefulWidget {
  /// 构造兼容存量调用点的轻量多选提问卡。
  const ElicitationCardRenderer({
    super.key,
    required this.tokens,
    required this.question,
    required this.options,
    this.initialSelected = const <String>[],
    this.onSubmit,
  }) : approval = null,
       onResolve = null,
       onOpenExternalUrl = null,
       turnQuestion = null,
       onReply = null;

  /// 构造有 `approvalId` 的阻塞式交互问询卡（轨道 A，提交编码后的 [EncodedApprovalResolution]）。
  const ElicitationCardRenderer.blockingApproval({
    super.key,
    required this.tokens,
    required PendingApproval this.approval,
    required ValueChanged<EncodedApprovalResolution> this.onResolve,
    this.onOpenExternalUrl,
  }) : question = '',
       options = const <String>[],
       initialSelected = const <String>[],
       onSubmit = null,
       turnQuestion = null,
       onReply = null;

  /// 构造无 `approvalId` 的非阻塞回合等待型提问卡（轨道 B，提交 [AskQuestionSubmission]）。
  const ElicitationCardRenderer.turnQuestion({
    super.key,
    required this.tokens,
    required PendingTurnAskQuestion this.turnQuestion,
    required ValueChanged<AskQuestionSubmission> this.onReply,
  }) : question = '',
       options = const <String>[],
       initialSelected = const <String>[],
       onSubmit = null,
       approval = null,
       onResolve = null,
       onOpenExternalUrl = null;

  /// 当前生效的双配色四态主题令牌。
  final PaperInkTokens tokens;

  /// 轻量兼容模式下的问题正文。
  final String question;

  /// 轻量兼容模式下的可选项清单。
  final List<String> options;

  /// 轻量兼容模式下的默认选中项。
  final List<String> initialSelected;

  /// 轻量兼容模式下点击「确认」时的回调。
  final ValueChanged<List<String>>? onSubmit;

  /// 阻塞式交互审批记录（仅 [ElicitationCardRenderer.blockingApproval] 非空）。
  final PendingApproval? approval;

  /// 阻塞式交互裁决回调（仅 [ElicitationCardRenderer.blockingApproval] 非空）。
  final ValueChanged<EncodedApprovalResolution>? onResolve;

  /// 调起系统浏览器打开外部授权链接的回调；返回 `true` 后才解锁「已完成外部授权」按钮。
  final Future<bool> Function(String url)? onOpenExternalUrl;

  /// 非阻塞回合待决提问模型（仅 [ElicitationCardRenderer.turnQuestion] 非空）。
  final PendingTurnAskQuestion? turnQuestion;

  /// 非阻塞回合提问提交回调（仅 [ElicitationCardRenderer.turnQuestion] 非空）。
  final ValueChanged<AskQuestionSubmission>? onReply;

  @override
  State<ElicitationCardRenderer> createState() =>
      _ElicitationCardRendererState();
}

// ==============================
// 私有提问卡状态管理与多引擎模式渲染
// ==============================

class _ElicitationCardRendererState extends State<ElicitationCardRenderer> {
  // 存量轻量模式状态。
  late Set<String> _legacySelected;
  bool _submitted = false;

  // 多题问卷模式状态（question.id -> 草稿 / 自定义输入控制器）。
  final Map<String, AskQuestionAnswerDraft> _questionDrafts =
      <String, AskQuestionAnswerDraft>{};
  final Map<String, TextEditingController> _customControllers =
      <String, TextEditingController>{};
  final Map<String, FocusNode> _customFocusNodes = <String, FocusNode>{};
  int _activeQuestionIndex = 0;

  // Pi `select` / `input` / `editor` 模式状态。
  String _selectedPiOption = '';
  TextEditingController? _piTextController;
  FocusNode? _piFocusNode;

  // ACP `elicitation_form` 模式状态。
  final Map<String, Object?> _formValues = <String, Object?>{};
  final Map<String, TextEditingController> _formControllers =
      <String, TextEditingController>{};
  final Map<String, FocusNode> _formFocusNodes = <String, FocusNode>{};
  bool _showFormValidationError = false;

  // ACP `elicitation_url` 外链门禁状态。
  bool _hasOpenedExternalUrl = false;
  bool _isOpeningExternalUrl = false;
  bool _openExternalUrlFailed = false;

  @override
  void initState() {
    super.initState();
    _initStateForCurrentWidget();
  }

  @override
  void didUpdateWidget(covariant ElicitationCardRenderer oldWidget) {
    super.didUpdateWidget(oldWidget);
    final approvalChanged =
        widget.approval?.approvalId != oldWidget.approval?.approvalId ||
        widget.approval?.kind != oldWidget.approval?.kind ||
        widget.approval?.inputJson != oldWidget.approval?.inputJson ||
        widget.approval?.isLightweightNotice !=
            oldWidget.approval?.isLightweightNotice;
    final turnQuestionChanged =
        widget.turnQuestion?.toolCallId != oldWidget.turnQuestion?.toolCallId ||
        widget.turnQuestion?.turnId != oldWidget.turnQuestion?.turnId ||
        widget.turnQuestion?.rawInputJson !=
            oldWidget.turnQuestion?.rawInputJson;
    final legacyQuestionChanged = widget.question != oldWidget.question;
    if (approvalChanged || turnQuestionChanged || legacyQuestionChanged) {
      _disposeDynamicInputs();
      _initStateForCurrentWidget();
    }
  }

  @override
  void dispose() {
    _disposeDynamicInputs();
    super.dispose();
  }

  void _disposeDynamicInputs() {
    for (final c in _customControllers.values) {
      c.dispose();
    }
    _customControllers.clear();
    for (final f in _customFocusNodes.values) {
      f.dispose();
    }
    _customFocusNodes.clear();

    _piTextController?.dispose();
    _piTextController = null;
    _piFocusNode?.dispose();
    _piFocusNode = null;

    for (final c in _formControllers.values) {
      c.dispose();
    }
    _formControllers.clear();
    for (final f in _formFocusNodes.values) {
      f.dispose();
    }
    _formFocusNodes.clear();
  }

  void _initStateForCurrentWidget() {
    _legacySelected = widget.initialSelected.toSet();
    _submitted = false;
    _questionDrafts.clear();
    _activeQuestionIndex = 0;
    _selectedPiOption = '';
    _formValues.clear();
    _showFormValidationError = false;
    _hasOpenedExternalUrl = false;
    _isOpeningExternalUrl = false;
    _openExternalUrlFailed = false;

    final turnQ = widget.turnQuestion;
    if (turnQ != null) {
      _initQuestionnaireDrafts(turnQ.payload);
      return;
    }

    final approval = widget.approval;
    if (approval == null) {
      return;
    }

    switch (approval.kind) {
      case MobileApprovalKind.askUserQuestion:
        final payload = _resolveApprovalQuestionPayload(approval);
        if (payload != null) {
          _initQuestionnaireDrafts(payload);
        }
      case MobileApprovalKind.select:
        final prefill = approval.prefill.trim();
        if (prefill.isNotEmpty && approval.options.contains(prefill)) {
          _selectedPiOption = prefill;
        } else if (approval.options.isNotEmpty) {
          _selectedPiOption = approval.options.first;
        }
      case MobileApprovalKind.input:
      case MobileApprovalKind.editor:
        _piTextController = TextEditingController(text: approval.prefill);
        _piFocusNode = FocusNode();
      case MobileApprovalKind.elicitationForm:
        final form = _resolveElicitationForm(approval);
        if (form != null) {
          _initElicitationForm(form);
        }
      case MobileApprovalKind.permission:
      case MobileApprovalKind.confirm:
      case MobileApprovalKind.elicitationUrl:
      case MobileApprovalKind.unsupported:
        break;
    }
  }

  AskQuestionPayload? _resolveApprovalQuestionPayload(
    PendingApproval approval,
  ) {
    return approval.questionPayload ??
        AskQuestionCodec.parseAskQuestionInput(
          approval.toolName,
          approval.inputJson,
          fallbackQuestion: approval.reason.trim().isNotEmpty
              ? approval.reason
              : approval.title,
          fallbackOptions: approval.options,
        );
  }

  ElicitationFormSpec? _resolveElicitationForm(PendingApproval approval) {
    return approval.elicitationForm ??
        AskQuestionCodec.parseElicitationForm(
          elicitationId: approval.elicitationId,
          fallbackTitle: approval.title,
          rawInputJson: approval.inputJson,
        );
  }

  void _initQuestionnaireDrafts(AskQuestionPayload payload) {
    for (final q in payload.questions) {
      final prefill =
          payload.prefilledAnswers[q.explicitId] ??
          payload.prefilledAnswers[q.id] ??
          payload.prefilledAnswers[q.question] ??
          '';
      var matchedIds = <String>[];
      var customText = '';
      var customEnabled = q.options.isEmpty;

      if (prefill.trim().isNotEmpty) {
        final matchingOpt = q.options
            .where(
              (o) => o.label == prefill.trim() || o.rawValue == prefill.trim(),
            )
            .firstOrNull;
        if (matchingOpt != null) {
          matchedIds = <String>[matchingOpt.id];
        } else {
          customEnabled = true;
          customText = prefill.trim();
        }
      }

      _questionDrafts[q.id] = AskQuestionAnswerDraft(
        selectedOptionIds: matchedIds,
        customEnabled: customEnabled,
        customText: customText,
      );
      final ctrl = TextEditingController(text: customText);
      ctrl.addListener(() {
        final prev = _questionDrafts[q.id] ?? const AskQuestionAnswerDraft();
        if (prev.customText != ctrl.text) {
          setState(() {
            _submitted = false;
            _questionDrafts[q.id] = prev.copyWith(customText: ctrl.text);
          });
        }
      });
      _customControllers[q.id] = ctrl;
      _customFocusNodes[q.id] = FocusNode();
    }
  }

  static List<String> _splitStringArrayText(String raw) {
    return raw
        .split(RegExp(r'[,，、]'))
        .map((s) => s.trim())
        .where((s) => s.isNotEmpty)
        .toList(growable: false);
  }

  void _attachFormTextController(String fieldName, String initialText) {
    _formValues[fieldName] = initialText;
    final ctrl = TextEditingController(text: initialText);
    ctrl.addListener(() {
      _formValues[fieldName] = ctrl.text;
      if (_showFormValidationError && mounted) {
        setState(() {});
      }
    });
    _formControllers[fieldName] = ctrl;
    _formFocusNodes[fieldName] = FocusNode();
  }

  TextEditingController _ensureFormController(String fieldName) {
    final existing = _formControllers[fieldName];
    if (existing != null) {
      return existing;
    }
    _attachFormTextController(fieldName, '');
    return _formControllers[fieldName]!;
  }

  FocusNode _ensureFormFocusNode(String fieldName) {
    return _formFocusNodes.putIfAbsent(fieldName, FocusNode.new);
  }

  void _initElicitationForm(ElicitationFormSpec form) {
    for (final field in form.fields) {
      switch (field.type) {
        case ElicitationFieldType.boolean:
          _formValues[field.name] = field.defaultValue is bool
              ? field.defaultValue as bool
              : false;
        case ElicitationFieldType.enumeration:
          final defStr = field.defaultValue?.toString().trim() ?? '';
          if (defStr.isNotEmpty) {
            _formValues[field.name] = defStr;
          } else if (field.options.isNotEmpty) {
            _formValues[field.name] = field.options.first.value;
          } else {
            _formValues[field.name] = '';
          }
        case ElicitationFieldType.text:
          final defText = field.defaultValue?.toString() ?? '';
          _attachFormTextController(field.name, defText);
        case ElicitationFieldType.integer:
          final rawDef = field.defaultValue;
          final defText = rawDef == null
              ? ''
              : (rawDef is int
                    ? '$rawDef'
                    : (rawDef is num
                          ? '${rawDef.toInt()}'
                          : rawDef.toString().trim()));
          _attachFormTextController(field.name, defText);
        case ElicitationFieldType.number:
          final rawDef = field.defaultValue;
          final defText = rawDef == null ? '' : rawDef.toString().trim();
          _attachFormTextController(field.name, defText);
        case ElicitationFieldType.stringArray:
          final rawDef = field.defaultValue;
          final initialList = rawDef is Iterable
              ? rawDef
                    .map((e) => e.toString().trim())
                    .where((s) => s.isNotEmpty)
                    .toList(growable: false)
              : (rawDef is String && rawDef.trim().isNotEmpty
                    ? _splitStringArrayText(rawDef)
                    : const <String>[]);
          if (field.options.isNotEmpty) {
            _formValues[field.name] = List<String>.from(initialList);
          } else {
            _attachFormTextController(field.name, initialList.join('、'));
          }
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    final t = widget.tokens;
    final turnQ = widget.turnQuestion;
    if (turnQ != null) {
      return _buildCardShell(t, child: _buildTurnQuestionBody(t, turnQ));
    }
    final approval = widget.approval;
    if (approval != null) {
      return _buildCardShell(t, child: _buildBlockingApprovalBody(t, approval));
    }
    return _buildCardShell(t, child: _buildLegacyBody(t));
  }

  Widget _buildCardShell(PaperInkTokens t, {required Widget child}) {
    return Container(
      padding: const EdgeInsets.all(15),
      decoration: BoxDecoration(
        color: t.card,
        borderRadius: BorderRadius.circular(MobileRadii.card),
        border: Border.all(color: t.border),
      ),
      child: child,
    );
  }

  // 1. 存量兼容多选提问模式。
  Widget _buildLegacyBody(PaperInkTokens t) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: <Widget>[
        Text(
          '结构化提问 · 可多选',
          style: TextStyle(fontSize: 12, color: t.mutedForeground),
        ),
        const SizedBox(height: 4),
        Text(
          widget.question,
          style: TextStyle(
            fontSize: 15,
            fontWeight: FontWeight.w600,
            color: t.foreground,
          ),
        ),
        const SizedBox(height: 11),
        Wrap(
          spacing: 8,
          runSpacing: 8,
          children: widget.options
              .map((opt) {
                final active = _legacySelected.contains(opt);
                return GestureDetector(
                  onTap: () {
                    setState(() {
                      _submitted = false;
                      if (active) {
                        _legacySelected.remove(opt);
                      } else {
                        _legacySelected.add(opt);
                      }
                    });
                  },
                  child: Container(
                    padding: const EdgeInsets.symmetric(
                      horizontal: 13,
                      vertical: 8,
                    ),
                    decoration: BoxDecoration(
                      color: active ? t.emphasisSoft : t.sidebar,
                      borderRadius: BorderRadius.circular(MobileRadii.pill),
                      border: Border.all(
                        color: active ? t.emphasis : t.border,
                        width: active ? 1.5 : 1,
                      ),
                    ),
                    child: Text(
                      active ? '✓ $opt' : opt,
                      style: TextStyle(
                        fontSize: 13,
                        fontWeight: active ? FontWeight.w600 : FontWeight.w500,
                        color: active ? t.emphasis : t.foreground,
                      ),
                    ),
                  ),
                );
              })
              .toList(growable: false),
        ),
        const SizedBox(height: 12),
        GestureDetector(
          onTap: () {
            setState(() => _submitted = true);
            widget.onSubmit?.call(_legacySelected.toList(growable: false));
          },
          child: Container(
            width: double.infinity,
            height: 38,
            alignment: Alignment.center,
            decoration: BoxDecoration(
              color: _submitted ? t.doneSoft : t.primary,
              borderRadius: BorderRadius.circular(MobileRadii.pill),
            ),
            child: Text(
              _submitted ? '已提交（${_legacySelected.join('、')}）' : '确认',
              style: TextStyle(
                fontSize: 13.5,
                fontWeight: FontWeight.w600,
                color: _submitted ? t.done : t.primaryForeground,
              ),
            ),
          ),
        ),
      ],
    );
  }

  // 2. 非阻塞回合等待型提问（轨道 B）。
  Widget _buildTurnQuestionBody(
    PaperInkTokens t,
    PendingTurnAskQuestion turnQuestion,
  ) {
    final payload = turnQuestion.payload;
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: <Widget>[
        Row(
          children: <Widget>[
            VerdorIcon(VerdorIconKind.sparkles, size: 14, color: t.emphasis),
            const SizedBox(width: 6),
            Expanded(
              child: Text(
                payload.questions.length > 1
                    ? '需要你的确认 · 共 ${payload.questions.length} 项问题'
                    : '需要你的确认',
                style: TextStyle(
                  fontSize: 12,
                  fontWeight: FontWeight.w600,
                  color: t.mutedForeground,
                ),
              ),
            ),
          ],
        ),
        const SizedBox(height: 10),
        _buildQuestionnaireContent(t, payload),
        const SizedBox(height: 12),
        _buildPrimaryActionButton(
          t,
          key: ValueKey<String>(
            'turn_question_submit_${turnQuestion.toolCallId}',
          ),
          label: _submitted ? '已发送确认回答' : '提交回答',
          isDone: _submitted,
          onTap: _submitted
              ? null
              : () {
                  final submission = AskQuestionCodec.buildSubmission(
                    payload: payload,
                    rawInputJson: turnQuestion.rawInputJson,
                    drafts: _questionDrafts,
                  );
                  setState(() => _submitted = true);
                  widget.onReply?.call(submission);
                },
        ),
      ],
    );
  }

  // 3. 阻塞式 PendingApproval 分发渲染（轨道 A）。
  Widget _buildBlockingApprovalBody(
    PaperInkTokens t,
    PendingApproval approval,
  ) {
    if (approval.state != ApprovalDecisionState.pending) {
      return _buildResolvedApprovalReceipt(t, approval);
    }

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: <Widget>[
        _buildApprovalContextHeader(t, approval),
        if (approval.expandsParentScope) ...<Widget>[
          const SizedBox(height: 8),
          Container(
            width: double.infinity,
            padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 7),
            decoration: BoxDecoration(
              color: t.amberSoft,
              borderRadius: BorderRadius.circular(MobileRadii.ctrl - 2),
              border: Border.all(color: t.amberBorder),
            ),
            child: Text(
              '批准后将同步允许主对话访问本次涉及的项目目录。',
              style: TextStyle(fontSize: 11.5, color: t.amber),
            ),
          ),
        ],
        const SizedBox(height: 10),
        switch (approval.kind) {
          MobileApprovalKind.askUserQuestion => _buildBlockingQuestionnaire(
            t,
            approval,
          ),
          MobileApprovalKind.confirm ||
          MobileApprovalKind.permission => _buildPiConfirmBody(t, approval),
          MobileApprovalKind.select => _buildPiSelectBody(t, approval),
          MobileApprovalKind.input => _buildPiTextBody(
            t,
            approval,
            multiline: false,
          ),
          MobileApprovalKind.editor => _buildPiTextBody(
            t,
            approval,
            multiline: true,
          ),
          MobileApprovalKind.elicitationForm => _buildElicitationFormBody(
            t,
            approval,
          ),
          MobileApprovalKind.elicitationUrl => _buildElicitationUrlBody(
            t,
            approval,
          ),
          MobileApprovalKind.unsupported => _buildUnsupportedBody(t),
        },
      ],
    );
  }

  Widget _buildApprovalContextHeader(
    PaperInkTokens t,
    PendingApproval approval,
  ) {
    final locationParts = <String>[
      if (approval.deviceName.trim().isNotEmpty) approval.deviceName.trim(),
      if (approval.projectName.trim().isNotEmpty) approval.projectName.trim(),
    ];
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: <Widget>[
        Row(
          children: <Widget>[
            Expanded(
              child: Text(
                locationParts.isNotEmpty ? locationParts.join(' · ') : '需要你的确认',
                maxLines: 1,
                overflow: TextOverflow.ellipsis,
                style: TextStyle(fontSize: 12, color: t.mutedForeground),
              ),
            ),
            if (approval.subagentTitle.trim().isNotEmpty)
              _buildSmallBadge(
                label: '子代理 · ${approval.subagentTitle.trim()}',
                background: t.lapisSoft,
                foreground: t.lapis,
              )
            else if (approval.originTitle.trim().isNotEmpty)
              _buildSmallBadge(
                label: '来自「${approval.originTitle.trim()}」',
                background: t.emphasisSoft,
                foreground: t.emphasis,
              ),
          ],
        ),
        if (approval.decisionContext.trim().isNotEmpty) ...<Widget>[
          const SizedBox(height: 4),
          Text(
            approval.decisionContext.trim(),
            style: TextStyle(fontSize: 11.5, color: t.mutedForeground),
          ),
        ],
      ],
    );
  }

  Widget _buildResolvedApprovalReceipt(
    PaperInkTokens t,
    PendingApproval approval,
  ) {
    final isDenied = approval.state == ApprovalDecisionState.denied;
    final text = switch (approval.state) {
      ApprovalDecisionState.allowed => '已提交确认 · 正在继续执行',
      ApprovalDecisionState.denied => '已拒绝此请求',
      ApprovalDecisionState.resolvedElsewhere =>
        '已在 ${approval.resolvedByDevice ?? '其他设备'} 处理 · 已同步撤卡',
      ApprovalDecisionState.pending => '等待确认',
    };
    return Row(
      children: <Widget>[
        VerdorIcon(
          isDenied ? VerdorIconKind.close : VerdorIconKind.check,
          size: 14,
          color: isDenied ? t.destructive : t.done,
        ),
        const SizedBox(width: 6),
        Expanded(
          child: Text(
            text,
            style: TextStyle(
              fontSize: 12.5,
              fontWeight: FontWeight.w600,
              color: isDenied ? t.destructive : t.done,
            ),
          ),
        ),
      ],
    );
  }

  Widget _buildBlockingQuestionnaire(
    PaperInkTokens t,
    PendingApproval approval,
  ) {
    final payload = _resolveApprovalQuestionPayload(approval);
    if (payload == null) {
      return _buildUnsupportedBody(t);
    }
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: <Widget>[
        _buildQuestionnaireContent(t, payload),
        const SizedBox(height: 12),
        Row(
          children: <Widget>[
            Expanded(
              child: _buildSecondaryActionButton(
                t,
                key: ValueKey<String>(
                  'blocking_question_deny_${approval.approvalId}',
                ),
                label: '拒绝',
                onTap: _submitted
                    ? null
                    : () {
                        setState(() => _submitted = true);
                        widget.onResolve?.call(
                          const EncodedApprovalResolution(
                            allow: false,
                            reason: '用户已拒绝回答该问题',
                          ),
                        );
                      },
              ),
            ),
            const SizedBox(width: 8),
            Expanded(
              flex: 3,
              child: _buildPrimaryActionButton(
                t,
                key: ValueKey<String>(
                  'blocking_question_submit_${approval.approvalId}',
                ),
                label: _submitted ? '已提交' : '提交回答',
                isDone: _submitted,
                onTap: _submitted
                    ? null
                    : () {
                        final submission = AskQuestionCodec.buildSubmission(
                          payload: payload,
                          rawInputJson: approval.inputJson,
                          drafts: _questionDrafts,
                        );
                        final encoded =
                            AskQuestionCodec.encodeBlockingQuestionResolution(
                              originHarnessKind: approval.originHarnessKind,
                              payload: payload,
                              supportsRewrite: approval.supportsRewrite,
                              submission: submission,
                            );
                        setState(() => _submitted = true);
                        widget.onResolve?.call(encoded);
                      },
              ),
            ),
          ],
        ),
      ],
    );
  }

  Widget _buildQuestionnaireContent(
    PaperInkTokens t,
    AskQuestionPayload payload,
  ) {
    final questions = payload.questions;
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: <Widget>[
        if (questions.length > 1) ...<Widget>[
          SingleChildScrollView(
            scrollDirection: Axis.horizontal,
            child: Row(
              children: List<Widget>.generate(questions.length, (idx) {
                final q = questions[idx];
                final draft = _questionDrafts[q.id];
                final hasAnswer =
                    draft != null &&
                    (draft.selectedOptionIds.isNotEmpty ||
                        ((draft.customEnabled || q.options.isEmpty) &&
                            draft.customText.trim().isNotEmpty));
                final isFocused = idx == _activeQuestionIndex;
                final pillText = q.header.isNotEmpty
                    ? '${idx + 1} · ${q.header}'
                    : '问题 ${idx + 1}';
                return GestureDetector(
                  onTap: () => setState(() => _activeQuestionIndex = idx),
                  child: Container(
                    margin: const EdgeInsets.only(right: 6),
                    padding: const EdgeInsets.symmetric(
                      horizontal: 10,
                      vertical: 5,
                    ),
                    decoration: BoxDecoration(
                      color: isFocused ? t.emphasisSoft : t.sidebar,
                      borderRadius: BorderRadius.circular(MobileRadii.pill),
                      border: Border.all(
                        color: isFocused
                            ? t.emphasis
                            : (hasAnswer ? t.done : t.border),
                      ),
                    ),
                    child: Row(
                      mainAxisSize: MainAxisSize.min,
                      children: <Widget>[
                        if (hasAnswer) ...<Widget>[
                          VerdorIcon(
                            VerdorIconKind.check,
                            size: 11.5,
                            color: t.done,
                          ),
                          const SizedBox(width: 4),
                        ],
                        Text(
                          pillText,
                          style: TextStyle(
                            fontSize: 11.5,
                            fontWeight: isFocused
                                ? FontWeight.w600
                                : FontWeight.w500,
                            color: isFocused ? t.emphasis : t.foreground,
                          ),
                        ),
                      ],
                    ),
                  ),
                );
              }),
            ),
          ),
          const SizedBox(height: 10),
        ],
        ...List<Widget>.generate(questions.length, (idx) {
          final q = questions[idx];
          return Padding(
            padding: EdgeInsets.only(
              bottom: idx == questions.length - 1 ? 0 : 12,
            ),
            child: _buildSingleQuestionSection(
              t,
              question: q,
              index: idx,
              total: questions.length,
            ),
          );
        }),
      ],
    );
  }

  Widget _buildSingleQuestionSection(
    PaperInkTokens t, {
    required AskQuestionItem question,
    required int index,
    required int total,
  }) {
    final draft =
        _questionDrafts[question.id] ?? const AskQuestionAnswerDraft();
    final ctrl = _customControllers[question.id];
    final focusNode = _customFocusNodes[question.id];
    final showCustomInput = draft.customEnabled || question.options.isEmpty;

    return Container(
      padding: total > 1 ? const EdgeInsets.all(12) : EdgeInsets.zero,
      decoration: total > 1
          ? BoxDecoration(
              color: t.sidebar.withValues(alpha: 0.6),
              borderRadius: BorderRadius.circular(MobileRadii.ctrl),
              border: Border.all(
                color: index == _activeQuestionIndex
                    ? t.emphasis.withValues(alpha: 0.5)
                    : t.border,
              ),
            )
          : null,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: <Widget>[
          Wrap(
            spacing: 6,
            runSpacing: 4,
            crossAxisAlignment: WrapCrossAlignment.center,
            children: <Widget>[
              if (total > 1)
                _buildSmallBadge(
                  label: '第 ${index + 1} 题',
                  background: t.secondary,
                  foreground: t.mutedForeground,
                ),
              if (question.header.isNotEmpty)
                _buildSmallBadge(
                  label: question.header,
                  background: t.lapisSoft,
                  foreground: t.lapis,
                ),
              _buildSmallBadge(
                label: question.multiSelect ? '可多选' : '单选',
                background: t.emphasisSoft,
                foreground: t.emphasis,
              ),
            ],
          ),
          const SizedBox(height: 6),
          Text(
            question.question,
            style: TextStyle(
              fontSize: 14.5,
              fontWeight: FontWeight.w600,
              height: 1.4,
              color: t.foreground,
            ),
          ),
          if (question.options.isNotEmpty) ...<Widget>[
            const SizedBox(height: 9),
            ...question.options.map((opt) {
              final selected = draft.selectedOptionIds.contains(opt.id);
              return Padding(
                padding: const EdgeInsets.only(bottom: 7),
                child: GestureDetector(
                  behavior: HitTestBehavior.opaque,
                  onTap: () => _toggleQuestionOption(question, opt.id),
                  child: Container(
                    width: double.infinity,
                    padding: const EdgeInsets.symmetric(
                      horizontal: 12,
                      vertical: 9,
                    ),
                    decoration: BoxDecoration(
                      color: selected ? t.emphasisSoft : t.card,
                      borderRadius: BorderRadius.circular(MobileRadii.ctrl),
                      border: Border.all(
                        color: selected ? t.emphasis : t.border,
                        width: selected ? 1.5 : 1,
                      ),
                    ),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: <Widget>[
                        Row(
                          children: <Widget>[
                            Expanded(
                              child: Text(
                                opt.label,
                                style: TextStyle(
                                  fontSize: 13.5,
                                  fontWeight: selected
                                      ? FontWeight.w600
                                      : FontWeight.w500,
                                  color: selected ? t.emphasis : t.foreground,
                                ),
                              ),
                            ),
                            if (opt.recommended) ...<Widget>[
                              const SizedBox(width: 6),
                              _buildSmallBadge(
                                label: '推荐',
                                background: t.doneSoft,
                                foreground: t.done,
                              ),
                            ],
                            const SizedBox(width: 6),
                            _buildSelectionIndicator(
                              t,
                              selected: selected,
                              multiSelect: question.multiSelect,
                            ),
                          ],
                        ),
                        if (opt.description.isNotEmpty) ...<Widget>[
                          const SizedBox(height: 3),
                          Text(
                            opt.description,
                            style: TextStyle(
                              fontSize: 12,
                              height: 1.35,
                              color: t.mutedForeground,
                            ),
                          ),
                        ],
                      ],
                    ),
                  ),
                ),
              );
            }),
            GestureDetector(
              behavior: HitTestBehavior.opaque,
              onTap: () => _toggleCustomAnswer(question),
              child: Container(
                width: double.infinity,
                padding: const EdgeInsets.symmetric(
                  horizontal: 12,
                  vertical: 9,
                ),
                decoration: BoxDecoration(
                  color: draft.customEnabled ? t.emphasisSoft : t.card,
                  borderRadius: BorderRadius.circular(MobileRadii.ctrl),
                  border: Border.all(
                    color: draft.customEnabled ? t.emphasis : t.border,
                    width: draft.customEnabled ? 1.5 : 1,
                  ),
                ),
                child: Row(
                  children: <Widget>[
                    Expanded(
                      child: Text(
                        '其他（自定义回答）',
                        style: TextStyle(
                          fontSize: 13,
                          fontWeight: draft.customEnabled
                              ? FontWeight.w600
                              : FontWeight.w500,
                          color: draft.customEnabled
                              ? t.emphasis
                              : t.foreground,
                        ),
                      ),
                    ),
                    _buildSelectionIndicator(
                      t,
                      selected: draft.customEnabled,
                      multiSelect: question.multiSelect,
                    ),
                  ],
                ),
              ),
            ),
          ],
          if (showCustomInput && ctrl != null && focusNode != null) ...<Widget>[
            const SizedBox(height: 8),
            _buildPureEditableField(
              t,
              fieldKey: 'question_custom_input_${question.id}',
              controller: ctrl,
              focusNode: focusNode,
              placeholder: '请输入你的补充说明或偏好…',
              multiline: false,
            ),
          ],
        ],
      ),
    );
  }

  void _toggleQuestionOption(AskQuestionItem question, String optionId) {
    final prev = _questionDrafts[question.id] ?? const AskQuestionAnswerDraft();
    final idx = widget.turnQuestion != null
        ? widget.turnQuestion!.payload.questions.indexOf(question)
        : -1;
    setState(() {
      _submitted = false;
      if (idx >= 0) {
        _activeQuestionIndex = idx;
      }
      if (question.multiSelect) {
        final next = List<String>.from(prev.selectedOptionIds);
        if (next.contains(optionId)) {
          next.remove(optionId);
        } else {
          next.add(optionId);
        }
        _questionDrafts[question.id] = prev.copyWith(selectedOptionIds: next);
      } else {
        final alreadySelected =
            prev.selectedOptionIds.length == 1 &&
            prev.selectedOptionIds.first == optionId &&
            !prev.customEnabled;
        _questionDrafts[question.id] = prev.copyWith(
          selectedOptionIds: alreadySelected
              ? const <String>[]
              : <String>[optionId],
          customEnabled: false,
        );
      }
    });
  }

  void _toggleCustomAnswer(AskQuestionItem question) {
    final prev = _questionDrafts[question.id] ?? const AskQuestionAnswerDraft();
    final nextCustom = !prev.customEnabled;
    setState(() {
      _submitted = false;
      _questionDrafts[question.id] = prev.copyWith(
        customEnabled: nextCustom,
        selectedOptionIds: (!question.multiSelect && nextCustom)
            ? const <String>[]
            : prev.selectedOptionIds,
      );
    });
    if (nextCustom) {
      _customFocusNodes[question.id]?.requestFocus();
    }
  }

  // 4. Pi 二元确认提示模式。
  Widget _buildPiConfirmBody(PaperInkTokens t, PendingApproval approval) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: <Widget>[
        Text(
          approval.title,
          style: TextStyle(
            fontSize: 15,
            fontWeight: FontWeight.w600,
            color: t.foreground,
          ),
        ),
        if (approval.reason.trim().isNotEmpty &&
            approval.reason.trim() != approval.title.trim()) ...<Widget>[
          const SizedBox(height: 5),
          Text(
            approval.reason.trim(),
            style: TextStyle(
              fontSize: 13,
              height: 1.45,
              color: t.mutedForeground,
            ),
          ),
        ],
        const SizedBox(height: 12),
        Row(
          children: <Widget>[
            Expanded(
              child: _buildSecondaryActionButton(
                t,
                label: '取消',
                onTap: () => widget.onResolve?.call(
                  AskQuestionCodec.encodePiPromptResolution(
                    kind: MobileApprovalKind.confirm,
                    allow: false,
                  ),
                ),
              ),
            ),
            const SizedBox(width: 8),
            Expanded(
              flex: 2,
              child: _buildPrimaryActionButton(
                t,
                label: '确认',
                onTap: () => widget.onResolve?.call(
                  AskQuestionCodec.encodePiPromptResolution(
                    kind: MobileApprovalKind.confirm,
                    allow: true,
                  ),
                ),
              ),
            ),
          ],
        ),
      ],
    );
  }

  // 5. Pi 单选列表提示模式。
  Widget _buildPiSelectBody(PaperInkTokens t, PendingApproval approval) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: <Widget>[
        Text(
          approval.title.trim().isNotEmpty ? approval.title : '请选择一项继续',
          style: TextStyle(
            fontSize: 15,
            fontWeight: FontWeight.w600,
            color: t.foreground,
          ),
        ),
        const SizedBox(height: 10),
        ...approval.options.map((opt) {
          final selected = _selectedPiOption == opt;
          return Padding(
            padding: const EdgeInsets.only(bottom: 7),
            child: GestureDetector(
              behavior: HitTestBehavior.opaque,
              onTap: () => setState(() => _selectedPiOption = opt),
              child: Container(
                width: double.infinity,
                padding: const EdgeInsets.symmetric(
                  horizontal: 12,
                  vertical: 9,
                ),
                decoration: BoxDecoration(
                  color: selected ? t.emphasisSoft : t.sidebar,
                  borderRadius: BorderRadius.circular(MobileRadii.ctrl),
                  border: Border.all(
                    color: selected ? t.emphasis : t.border,
                    width: selected ? 1.5 : 1,
                  ),
                ),
                child: Row(
                  children: <Widget>[
                    Expanded(
                      child: Text(
                        opt,
                        style: TextStyle(
                          fontSize: 13.5,
                          fontWeight: selected
                              ? FontWeight.w600
                              : FontWeight.w500,
                          color: selected ? t.emphasis : t.foreground,
                        ),
                      ),
                    ),
                    _buildSelectionIndicator(
                      t,
                      selected: selected,
                      multiSelect: false,
                    ),
                  ],
                ),
              ),
            ),
          );
        }),
        const SizedBox(height: 6),
        Row(
          children: <Widget>[
            Expanded(
              child: _buildSecondaryActionButton(
                t,
                label: '取消',
                onTap: () => widget.onResolve?.call(
                  AskQuestionCodec.encodePiPromptResolution(
                    kind: MobileApprovalKind.select,
                    allow: false,
                  ),
                ),
              ),
            ),
            const SizedBox(width: 8),
            Expanded(
              flex: 2,
              child: _buildPrimaryActionButton(
                t,
                label: '确认选择',
                enabled: _selectedPiOption.trim().isNotEmpty,
                onTap: _selectedPiOption.trim().isEmpty
                    ? null
                    : () => widget.onResolve?.call(
                        AskQuestionCodec.encodePiPromptResolution(
                          kind: MobileApprovalKind.select,
                          allow: true,
                          selectedOrEnteredText: _selectedPiOption,
                        ),
                      ),
              ),
            ),
          ],
        ),
      ],
    );
  }

  // 6. Pi 单行/多行文本输入模式。
  Widget _buildPiTextBody(
    PaperInkTokens t,
    PendingApproval approval, {
    required bool multiline,
  }) {
    final ctrl = _piTextController ??= TextEditingController(
      text: approval.prefill,
    );
    final focusNode = _piFocusNode ??= FocusNode();
    final placeholder = approval.placeholder.trim().isNotEmpty
        ? approval.placeholder.trim()
        : (multiline ? '请输入详细内容…' : '请输入内容…');

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: <Widget>[
        Text(
          approval.title.trim().isNotEmpty ? approval.title : '请补充文本内容',
          style: TextStyle(
            fontSize: 15,
            fontWeight: FontWeight.w600,
            color: t.foreground,
          ),
        ),
        if (approval.reason.trim().isNotEmpty &&
            approval.reason.trim() != approval.title.trim()) ...<Widget>[
          const SizedBox(height: 4),
          Text(
            approval.reason.trim(),
            style: TextStyle(fontSize: 12.5, color: t.mutedForeground),
          ),
        ],
        const SizedBox(height: 10),
        _buildPureEditableField(
          t,
          fieldKey: 'pi_input_${approval.approvalId}',
          controller: ctrl,
          focusNode: focusNode,
          placeholder: placeholder,
          multiline: multiline,
        ),
        const SizedBox(height: 12),
        Row(
          children: <Widget>[
            Expanded(
              child: _buildSecondaryActionButton(
                t,
                label: '取消',
                onTap: () => widget.onResolve?.call(
                  AskQuestionCodec.encodePiPromptResolution(
                    kind: approval.kind,
                    allow: false,
                  ),
                ),
              ),
            ),
            const SizedBox(width: 8),
            Expanded(
              flex: 2,
              child: _buildPrimaryActionButton(
                t,
                label: '提交',
                onTap: () => widget.onResolve?.call(
                  AskQuestionCodec.encodePiPromptResolution(
                    kind: approval.kind,
                    allow: true,
                    selectedOrEnteredText: ctrl.text,
                  ),
                ),
              ),
            ),
          ],
        ),
      ],
    );
  }

  ({
    List<String> missingRequired,
    Map<String, String> fieldTypeErrors,
    Map<String, Object?> payloadValues,
  })
  _evaluateElicitationForm(ElicitationFormSpec form) {
    final missingRequired = <String>[];
    final fieldTypeErrors = <String, String>{};
    final payloadValues = <String, Object?>{};

    for (final field in form.fields) {
      switch (field.type) {
        case ElicitationFieldType.boolean:
          payloadValues[field.name] = _formValues[field.name] == true;
        case ElicitationFieldType.enumeration:
          final val = _formValues[field.name]?.toString().trim() ?? '';
          if (field.required && val.isEmpty) {
            missingRequired.add(field.title);
          }
          payloadValues[field.name] = val;
        case ElicitationFieldType.text:
          final text = _formControllers[field.name]?.text.trim() ?? '';
          if (field.required && text.isEmpty) {
            missingRequired.add(field.title);
          }
          payloadValues[field.name] = text;
        case ElicitationFieldType.integer:
          final trimmed = _formControllers[field.name]?.text.trim() ?? '';
          if (trimmed.isEmpty) {
            if (field.required) {
              missingRequired.add(field.title);
            }
          } else {
            final parsed = int.tryParse(trimmed);
            if (parsed == null) {
              fieldTypeErrors[field.name] = '请填写有效整数';
            } else {
              payloadValues[field.name] = parsed;
            }
          }
        case ElicitationFieldType.number:
          final trimmed = _formControllers[field.name]?.text.trim() ?? '';
          if (trimmed.isEmpty) {
            if (field.required) {
              missingRequired.add(field.title);
            }
          } else {
            final parsed = double.tryParse(trimmed);
            if (parsed == null || !parsed.isFinite) {
              fieldTypeErrors[field.name] = '请填写有效数字';
            } else {
              payloadValues[field.name] = parsed;
            }
          }
        case ElicitationFieldType.stringArray:
          final List<String> items;
          if (field.options.isNotEmpty) {
            final raw = _formValues[field.name];
            items = raw is List<String>
                ? List<String>.unmodifiable(raw)
                : const <String>[];
          } else {
            final rawText = _formControllers[field.name]?.text ?? '';
            items = _splitStringArrayText(rawText);
          }
          if (field.required && items.isEmpty) {
            missingRequired.add(field.title);
          }
          payloadValues[field.name] = items;
      }
    }

    return (
      missingRequired: missingRequired,
      fieldTypeErrors: fieldTypeErrors,
      payloadValues: payloadValues,
    );
  }

  // 7. ACP `elicitation_form` 结构化表单模式。
  Widget _buildElicitationFormBody(PaperInkTokens t, PendingApproval approval) {
    final form = _resolveElicitationForm(approval);
    if (form == null) {
      return _buildUnsupportedBody(t);
    }

    final evaluation = _evaluateElicitationForm(form);

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: <Widget>[
        Text(
          form.title,
          style: TextStyle(
            fontSize: 15,
            fontWeight: FontWeight.w600,
            color: t.foreground,
          ),
        ),
        if (form.description.isNotEmpty) ...<Widget>[
          const SizedBox(height: 4),
          Text(
            form.description,
            style: TextStyle(
              fontSize: 12.5,
              height: 1.4,
              color: t.mutedForeground,
            ),
          ),
        ],
        const SizedBox(height: 10),
        ...form.fields.map(
          (field) => Padding(
            padding: const EdgeInsets.only(bottom: 10),
            child: _buildSingleFormField(
              t,
              field,
              fieldError: _showFormValidationError
                  ? evaluation.fieldTypeErrors[field.name]
                  : null,
            ),
          ),
        ),
        if (_showFormValidationError &&
            evaluation.missingRequired.isNotEmpty) ...<Widget>[
          Padding(
            padding: const EdgeInsets.only(bottom: 8),
            child: Text(
              '请先填写必填项：${evaluation.missingRequired.join('、')}',
              style: TextStyle(
                fontSize: 12,
                fontWeight: FontWeight.w500,
                color: t.destructive,
              ),
            ),
          ),
        ],
        Row(
          children: <Widget>[
            Expanded(
              child: _buildSecondaryActionButton(
                t,
                label: '拒绝',
                onTap: () => widget.onResolve?.call(
                  AskQuestionCodec.encodeElicitationFormResolution(
                    accept: false,
                  ),
                ),
              ),
            ),
            const SizedBox(width: 8),
            Expanded(
              flex: 2,
              child: _buildPrimaryActionButton(
                t,
                key: ValueKey<String>(
                  'elicitation_form_submit_${approval.approvalId}',
                ),
                label: '提交表单',
                onTap: () {
                  final submitEval = _evaluateElicitationForm(form);
                  if (submitEval.missingRequired.isNotEmpty ||
                      submitEval.fieldTypeErrors.isNotEmpty) {
                    setState(() => _showFormValidationError = true);
                    return;
                  }
                  widget.onResolve?.call(
                    AskQuestionCodec.encodeElicitationFormResolution(
                      accept: true,
                      values: submitEval.payloadValues,
                    ),
                  );
                },
              ),
            ),
          ],
        ),
      ],
    );
  }

  Widget _buildSingleFormField(
    PaperInkTokens t,
    ElicitationFormField field, {
    String? fieldError,
  }) {
    return Column(
      key: ValueKey<String>('form_field_${field.name}'),
      crossAxisAlignment: CrossAxisAlignment.start,
      children: <Widget>[
        Row(
          children: <Widget>[
            Expanded(
              child: Text(
                field.title,
                style: TextStyle(
                  fontSize: 13,
                  fontWeight: FontWeight.w600,
                  color: t.foreground,
                ),
              ),
            ),
            if (field.required)
              _buildSmallBadge(
                label: '必填',
                background: t.amberSoft,
                foreground: t.amber,
              ),
          ],
        ),
        if (field.description.isNotEmpty) ...<Widget>[
          const SizedBox(height: 3),
          Text(
            field.description,
            style: TextStyle(fontSize: 11.5, color: t.mutedForeground),
          ),
        ],
        const SizedBox(height: 6),
        switch (field.type) {
          ElicitationFieldType.text => _buildPureEditableField(
            t,
            fieldKey: 'form_text_${field.name}',
            controller: _ensureFormController(field.name),
            focusNode: _ensureFormFocusNode(field.name),
            placeholder: field.placeholder.isNotEmpty
                ? field.placeholder
                : '请输入${field.title}',
            multiline: false,
            hasError: fieldError != null,
          ),
          ElicitationFieldType.boolean => _buildBooleanToggleRow(t, field),
          ElicitationFieldType.integer => _buildPureEditableField(
            t,
            fieldKey: 'form_integer_${field.name}',
            controller: _ensureFormController(field.name),
            focusNode: _ensureFormFocusNode(field.name),
            placeholder: field.placeholder.isNotEmpty
                ? field.placeholder
                : '请输入${field.title}',
            multiline: false,
            keyboardType: const TextInputType.numberWithOptions(signed: true),
            hasError: fieldError != null,
          ),
          ElicitationFieldType.number => _buildPureEditableField(
            t,
            fieldKey: 'form_number_${field.name}',
            controller: _ensureFormController(field.name),
            focusNode: _ensureFormFocusNode(field.name),
            placeholder: field.placeholder.isNotEmpty
                ? field.placeholder
                : '请输入${field.title}',
            multiline: false,
            keyboardType: const TextInputType.numberWithOptions(
              signed: true,
              decimal: true,
            ),
            hasError: fieldError != null,
          ),
          ElicitationFieldType.enumeration => _buildEnumCapsules(t, field),
          ElicitationFieldType.stringArray =>
            field.options.isNotEmpty
                ? _buildStringArrayCapsules(t, field)
                : _buildPureEditableField(
                    t,
                    fieldKey: 'form_string_array_${field.name}',
                    controller: _ensureFormController(field.name),
                    focusNode: _ensureFormFocusNode(field.name),
                    placeholder: field.placeholder.isNotEmpty
                        ? field.placeholder
                        : '请输入${field.title}，多项请用逗号或顿号分隔',
                    multiline: false,
                    hasError: fieldError != null,
                  ),
        },
        if (fieldError != null) ...<Widget>[
          const SizedBox(height: 4),
          Text(
            fieldError,
            style: TextStyle(
              fontSize: 11.5,
              fontWeight: FontWeight.w500,
              color: t.destructive,
            ),
          ),
        ],
      ],
    );
  }

  Widget _buildStringArrayCapsules(
    PaperInkTokens t,
    ElicitationFormField field,
  ) {
    final raw = _formValues[field.name];
    final selectedList = raw is List<String> ? raw : const <String>[];
    return Wrap(
      spacing: 8,
      runSpacing: 8,
      children: field.options
          .map((opt) {
            final isSelected = selectedList.contains(opt.value);
            return _buildOptionPill(
              t,
              label: opt.label,
              selected: isSelected,
              showCheckmark: true,
              onTap: () {
                setState(() {
                  final next = List<String>.from(selectedList);
                  if (isSelected) {
                    next.remove(opt.value);
                  } else {
                    next.add(opt.value);
                  }
                  _formValues[field.name] = next;
                });
              },
            );
          })
          .toList(growable: false),
    );
  }

  Widget _buildBooleanToggleRow(PaperInkTokens t, ElicitationFormField field) {
    final val = _formValues[field.name] == true;
    return Row(
      children: <Widget>[
        _buildOptionPill(
          t,
          label: '开启',
          selected: val,
          onTap: () => setState(() => _formValues[field.name] = true),
        ),
        const SizedBox(width: 8),
        _buildOptionPill(
          t,
          label: '关闭',
          selected: !val,
          onTap: () => setState(() => _formValues[field.name] = false),
        ),
      ],
    );
  }

  Widget _buildEnumCapsules(PaperInkTokens t, ElicitationFormField field) {
    final current = _formValues[field.name]?.toString() ?? '';
    return Wrap(
      spacing: 8,
      runSpacing: 8,
      children: field.options
          .map(
            (opt) => _buildOptionPill(
              t,
              label: opt.label,
              selected: current == opt.value,
              onTap: () => setState(() => _formValues[field.name] = opt.value),
            ),
          )
          .toList(growable: false),
    );
  }

  Widget _buildOptionPill(
    PaperInkTokens t, {
    required String label,
    required bool selected,
    required VoidCallback onTap,
    bool showCheckmark = false,
  }) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 7),
        decoration: BoxDecoration(
          color: selected ? t.emphasisSoft : t.sidebar,
          borderRadius: BorderRadius.circular(MobileRadii.pill),
          border: Border.all(
            color: selected ? t.emphasis : t.border,
            width: selected ? 1.5 : 1,
          ),
        ),
        child: Row(
          mainAxisSize: MainAxisSize.min,
          children: <Widget>[
            if (showCheckmark && selected) ...<Widget>[
              VerdorIcon(VerdorIconKind.check, size: 11.5, color: t.emphasis),
              const SizedBox(width: 4),
            ],
            Text(
              label,
              style: TextStyle(
                fontSize: 12.5,
                fontWeight: selected ? FontWeight.w600 : FontWeight.w500,
                color: selected ? t.emphasis : t.foreground,
              ),
            ),
          ],
        ),
      ),
    );
  }

  // 8. ACP `elicitation_url` 防钓鱼外部授权门禁模式。
  Widget _buildElicitationUrlBody(PaperInkTokens t, PendingApproval approval) {
    final parsed = AskQuestionCodec.parseElicitationUrl(
      approval.elicitationUrl,
    );
    final canLaunch =
        parsed.isValidHttp &&
        widget.onOpenExternalUrl != null &&
        !_isOpeningExternalUrl;

    final (protocolLabel, badgeBg, badgeFg) = !parsed.isValidHttp
        ? ('链接不可用', t.destructiveSoft, t.destructive)
        : (parsed.isHttps
              ? ('HTTPS 加密链接', t.doneSoft, t.done)
              : ('非加密 HTTP 链接', t.amberSoft, t.amber));

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: <Widget>[
        Text(
          approval.title.trim().isNotEmpty ? approval.title : '需要在外部浏览器完成授权',
          style: TextStyle(
            fontSize: 15,
            fontWeight: FontWeight.w600,
            color: t.foreground,
          ),
        ),
        if (approval.reason.trim().isNotEmpty &&
            approval.reason.trim() != approval.title.trim()) ...<Widget>[
          const SizedBox(height: 4),
          Text(
            approval.reason.trim(),
            style: TextStyle(
              fontSize: 12.5,
              height: 1.4,
              color: t.mutedForeground,
            ),
          ),
        ],
        const SizedBox(height: 10),
        Container(
          width: double.infinity,
          padding: const EdgeInsets.all(12),
          decoration: BoxDecoration(
            color: t.sidebar,
            borderRadius: BorderRadius.circular(MobileRadii.ctrl),
            border: Border.all(
              color: parsed.isHttps ? t.border : t.amberBorder,
            ),
          ),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: <Widget>[
              Row(
                children: <Widget>[
                  VerdorIcon(
                    VerdorIconKind.globe,
                    size: 14,
                    color: parsed.isHttps ? t.emphasis : t.amber,
                  ),
                  const SizedBox(width: 6),
                  Expanded(
                    child: Text(
                      '即将访问目标网站',
                      style: TextStyle(
                        fontSize: 11.5,
                        color: t.mutedForeground,
                      ),
                    ),
                  ),
                  _buildSmallBadge(
                    label: protocolLabel,
                    background: badgeBg,
                    foreground: badgeFg,
                  ),
                ],
              ),
              const SizedBox(height: 6),
              Text(
                parsed.host.isNotEmpty ? parsed.host : '无法识别的目标域名',
                style: TextStyle(
                  fontSize: 15,
                  fontFamily: 'monospace',
                  fontWeight: FontWeight.w700,
                  color: parsed.isValidHttp ? t.foreground : t.destructive,
                ),
              ),
            ],
          ),
        ),
        const SizedBox(height: 10),
        GestureDetector(
          key: ValueKey<String>('open_external_auth_${approval.approvalId}'),
          onTap: canLaunch
              ? () => unawaited(_handleOpenExternalUrl(parsed.normalizedUrl))
              : null,
          child: Container(
            width: double.infinity,
            height: 38,
            alignment: Alignment.center,
            decoration: BoxDecoration(
              color: canLaunch ? t.emphasisSoft : t.secondary,
              borderRadius: BorderRadius.circular(MobileRadii.ctrl),
              border: Border.all(color: canLaunch ? t.emphasis : t.border),
            ),
            child: Row(
              mainAxisSize: MainAxisSize.min,
              children: <Widget>[
                VerdorIcon(
                  VerdorIconKind.externalLink,
                  size: 14.5,
                  color: canLaunch ? t.emphasis : t.mutedForeground,
                ),
                const SizedBox(width: 6),
                Text(
                  _isOpeningExternalUrl ? '正在打开浏览器…' : '在浏览器打开授权页',
                  style: TextStyle(
                    fontSize: 13,
                    fontWeight: FontWeight.w600,
                    color: canLaunch ? t.emphasis : t.mutedForeground,
                  ),
                ),
              ],
            ),
          ),
        ),
        if (!_hasOpenedExternalUrl) ...<Widget>[
          const SizedBox(height: 7),
          Text(
            !parsed.isValidHttp
                ? '该授权链接格式不受支持，为保障账号安全已阻止跳转，请取消授权。'
                : (_openExternalUrlFailed
                      ? '未能调起系统浏览器，请重试「在浏览器打开授权页」或取消授权。'
                      : '请先点击上方按钮在浏览器打开授权页面'),
            style: TextStyle(
              fontSize: 11.5,
              height: 1.4,
              color: _openExternalUrlFailed || !parsed.isValidHttp
                  ? t.destructive
                  : t.mutedForeground,
            ),
          ),
        ],
        const SizedBox(height: 10),
        Row(
          children: <Widget>[
            Expanded(
              child: _buildSecondaryActionButton(
                t,
                key: ValueKey<String>(
                  'cancel_external_auth_${approval.approvalId}',
                ),
                label: '取消授权',
                onTap: () => widget.onResolve?.call(
                  AskQuestionCodec.encodeElicitationUrlResolution(
                    accept: false,
                  ),
                ),
              ),
            ),
            const SizedBox(width: 8),
            Expanded(
              flex: 2,
              child: _buildPrimaryActionButton(
                t,
                key: ValueKey<String>(
                  'confirm_external_auth_${approval.approvalId}',
                ),
                label: '已完成外部授权',
                enabled: _hasOpenedExternalUrl,
                onTap: _hasOpenedExternalUrl
                    ? () => widget.onResolve?.call(
                        AskQuestionCodec.encodeElicitationUrlResolution(
                          accept: true,
                        ),
                      )
                    : null,
              ),
            ),
          ],
        ),
      ],
    );
  }

  Future<void> _handleOpenExternalUrl(String normalizedUrl) async {
    final launcher = widget.onOpenExternalUrl;
    if (launcher == null) {
      return;
    }
    setState(() {
      _isOpeningExternalUrl = true;
      _openExternalUrlFailed = false;
    });
    var opened = false;
    try {
      opened = await launcher(normalizedUrl);
    } catch (_) {
      opened = false;
    }
    if (!mounted) {
      return;
    }
    setState(() {
      _isOpeningExternalUrl = false;
      if (opened) {
        _hasOpenedExternalUrl = true;
      } else {
        _openExternalUrlFailed = true;
      }
    });
  }

  // 9. 未知交互类型安全降级模式（仅可拒绝）。
  Widget _buildUnsupportedBody(PaperInkTokens t) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: <Widget>[
        Text(
          '暂不支持该交互确认方式',
          style: TextStyle(
            fontSize: 14.5,
            fontWeight: FontWeight.w600,
            color: t.foreground,
          ),
        ),
        const SizedBox(height: 5),
        Text(
          '当前移动端版本暂无法直接填写此类请求。为保障操作安全，你可以先拒绝并让智能体改用对话方式沟通。',
          style: TextStyle(
            fontSize: 12.5,
            height: 1.45,
            color: t.mutedForeground,
          ),
        ),
        const SizedBox(height: 12),
        _buildSecondaryActionButton(
          t,
          label: '拒绝并继续',
          destructiveTone: true,
          onTap: () => widget.onResolve?.call(
            const EncodedApprovalResolution(
              allow: false,
              reason: '当前客户端暂不支持该交互请求，已安全拒绝',
            ),
          ),
        ),
      ],
    );
  }

  // ==============================
  // 私有纯 widgets 表单输入与按钮构建辅助
  // ==============================

  Widget _buildPureEditableField(
    PaperInkTokens t, {
    required String fieldKey,
    required TextEditingController controller,
    required FocusNode focusNode,
    required String placeholder,
    required bool multiline,
    TextInputType? keyboardType,
    bool hasError = false,
  }) {
    return GestureDetector(
      behavior: HitTestBehavior.opaque,
      onTap: focusNode.requestFocus,
      child: Container(
        key: ValueKey<String>(fieldKey),
        constraints: BoxConstraints(minHeight: multiline ? 84 : 40),
        padding: EdgeInsets.symmetric(
          horizontal: 11,
          vertical: multiline ? 9 : 8,
        ),
        alignment: multiline ? Alignment.topLeft : Alignment.centerLeft,
        decoration: BoxDecoration(
          color: t.sidebar,
          borderRadius: BorderRadius.circular(MobileRadii.ctrl),
          border: Border.all(color: hasError ? t.destructive : t.input),
        ),
        child: Stack(
          alignment: multiline ? Alignment.topLeft : Alignment.centerLeft,
          children: <Widget>[
            ValueListenableBuilder<TextEditingValue>(
              valueListenable: controller,
              builder: (_, val, _) {
                if (val.text.isNotEmpty) {
                  return const SizedBox.shrink();
                }
                return Text(
                  placeholder,
                  maxLines: multiline ? 2 : 1,
                  overflow: TextOverflow.ellipsis,
                  style: TextStyle(fontSize: 13, color: t.mutedForeground),
                );
              },
            ),
            EditableText(
              controller: controller,
              focusNode: focusNode,
              keyboardType:
                  keyboardType ??
                  (multiline ? TextInputType.multiline : TextInputType.text),
              maxLines: multiline ? 6 : 1,
              minLines: multiline ? 3 : 1,
              style: TextStyle(fontSize: 13, height: 1.45, color: t.foreground),
              cursorColor: t.primary,
              backgroundCursorColor: t.border,
              selectionColor: t.emphasisSoft,
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildSelectionIndicator(
    PaperInkTokens t, {
    required bool selected,
    required bool multiSelect,
  }) {
    return Container(
      width: 16,
      height: 16,
      alignment: Alignment.center,
      decoration: BoxDecoration(
        color: selected && multiSelect ? t.emphasis : const Color(0x00000000),
        shape: multiSelect ? BoxShape.rectangle : BoxShape.circle,
        borderRadius: multiSelect ? BorderRadius.circular(4) : null,
        border: Border.all(
          color: selected ? t.emphasis : t.mutedForeground,
          width: 1.5,
        ),
      ),
      child: selected
          ? (multiSelect
                ? VerdorIcon(VerdorIconKind.check, size: 11, color: t.card)
                : Container(
                    width: 8,
                    height: 8,
                    decoration: BoxDecoration(
                      color: t.emphasis,
                      shape: BoxShape.circle,
                    ),
                  ))
          : null,
    );
  }

  Widget _buildSmallBadge({
    required String label,
    required Color background,
    required Color foreground,
  }) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 7, vertical: 2.5),
      decoration: BoxDecoration(
        color: background,
        borderRadius: BorderRadius.circular(MobileRadii.micro),
      ),
      child: Text(
        label,
        style: TextStyle(
          fontSize: 10.5,
          fontWeight: FontWeight.w600,
          color: foreground,
        ),
      ),
    );
  }

  Widget _buildPrimaryActionButton(
    PaperInkTokens t, {
    Key? key,
    required String label,
    VoidCallback? onTap,
    bool enabled = true,
    bool isDone = false,
  }) {
    final active = enabled && onTap != null;
    final bg = isDone ? t.doneSoft : (active ? t.primary : t.secondary);
    final fg = isDone
        ? t.done
        : (active ? t.primaryForeground : t.mutedForeground);
    return GestureDetector(
      key: key,
      onTap: active ? onTap : null,
      child: Container(
        width: double.infinity,
        height: 38,
        alignment: Alignment.center,
        decoration: BoxDecoration(
          color: bg,
          borderRadius: BorderRadius.circular(MobileRadii.pill),
        ),
        child: Text(
          label,
          style: TextStyle(
            fontSize: 13.5,
            fontWeight: FontWeight.w600,
            color: fg,
          ),
        ),
      ),
    );
  }

  Widget _buildSecondaryActionButton(
    PaperInkTokens t, {
    Key? key,
    required String label,
    VoidCallback? onTap,
    bool destructiveTone = false,
  }) {
    return GestureDetector(
      key: key,
      onTap: onTap,
      child: Container(
        width: double.infinity,
        height: 38,
        alignment: Alignment.center,
        decoration: BoxDecoration(
          color: destructiveTone ? t.destructiveSoft : t.secondary,
          borderRadius: BorderRadius.circular(MobileRadii.pill),
        ),
        child: Text(
          label,
          style: TextStyle(
            fontSize: 13,
            fontWeight: FontWeight.w600,
            color: destructiveTone ? t.destructive : t.foreground,
          ),
        ),
      ),
    );
  }
}
