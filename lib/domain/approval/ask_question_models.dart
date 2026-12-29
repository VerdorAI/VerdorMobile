/// 双轨交互式提问（阻塞 `PendingApproval` 与非阻塞 `ask_question`）及多引擎答案编码器（纯 Dart）。
///
/// 依据 `design/0019`、`design/0038`、`design/0096` 与 `spec/0007`：
/// - 区分有 `approval_id` 的阻塞式交互审批（走 `ResolveApprovalCommand`）与无 `approval_id`
///   的非阻塞回合结束型提问（如 Antigravity / ACP `ask_question`，走 `DELIVERY_INTENT_REPLY`）；
/// - 针对 Claude Code、OpenAI Codex、Pi、ACP `elicitation_form` 与 ACP `elicitation_url`
///   提供字节级兼容的答案序列化矩阵与防钓鱼主机名提取器，零 Flutter 依赖。
library;

import 'dart:convert';

/// 移动端派生的审批与交互问询 UI 分类（不对应 Proto 枚举，保留原始协议字段无损回传）。
enum MobileApprovalKind {
  /// 常规二元或三态（允许/始终允许/拒绝）工具权限确认。
  permission,

  /// Pi 等引擎下发的轻量二元确认提示（`interaction_kind == 'confirm'`）。
  confirm,

  /// 单列表候选点选提示（`interaction_kind == 'select'`）。
  select,

  /// 单行自由文本输入提示（`interaction_kind == 'input'`）。
  input,

  /// 多行文本编辑提示（`interaction_kind == 'editor'`）。
  editor,

  /// 结构化单题或多题 `AskUserQuestion` / `ask_question` 交互问卷。
  askUserQuestion,

  /// ACP `CreateElicitation` 受限字段表单问询（`elicitation_form`）。
  elicitationForm,

  /// ACP `CreateElicitation` 外部浏览器授权链接问询（`elicitation_url`）。
  elicitationUrl,

  /// 未知扩展交互模式（安全降级为仅可拒绝/取消，严禁盲目自动放行）。
  unsupported,
}

/// 归一化后的单个备选答案选项模型。
final class AskQuestionOption {
  /// 构造单个问答选项。
  const AskQuestionOption({
    required this.id,
    required this.label,
    required this.rawValue,
    this.description = '',
    this.recommended = false,
  });

  /// 同一问题内唯一的选项标识。
  final String id;

  /// 剥离 `(Recommended)` / `（推荐）` 前后缀后的洁净展示与回传文案。
  final String label;

  /// 原始未剥离标记的选项文案。
  final String rawValue;

  /// 可选选项补充说明。
  final String description;

  /// 是否被标记为推荐首选项。
  final bool recommended;
}

/// 归一化后的单道待回答问题模型。
final class AskQuestionItem {
  /// 构造单道问题模型。
  const AskQuestionItem({
    required this.id,
    required this.question,
    this.header = '',
    this.multiSelect = false,
    this.options = const <AskQuestionOption>[],
    this.explicitId = '',
  });

  /// 卡片内稳定唯一标识（若上游未给 `id` 则生成 `q_0`..`q_n`）。
  final String id;

  /// 上游工具参数显式提供的原始题目 `id`（供 Codex `answers[q.id]` 优先索引）。
  final String explicitId;

  /// 可选短分类标签（如「部署环境」）。
  final String header;

  /// 面向用户展示的问题题干。
  final String question;

  /// 是否允许多选。
  final bool multiSelect;

  /// 归一化预设选项列表（为空时自动开启自定义文本输入）。
  final List<AskQuestionOption> options;
}

/// 从 `input_json` 或 `PendingApproval.options` 解析出的完整问卷载荷。
final class AskQuestionPayload {
  /// 构造完整问卷载荷。
  const AskQuestionPayload({
    required this.sourceFormat,
    required this.questions,
    this.prefilledAnswers = const <String, String>{},
  });

  /// 来源工具格式标识（`'ask_question'` 或 `'AskUserQuestion'`）。
  final String sourceFormat;

  /// 至少包含 1 道有效题目的有序问题清单。
  final List<AskQuestionItem> questions;

  /// 可选预填答案字典。
  final Map<String, String> prefilledAnswers;
}

/// 用户在单道题目上的本地作答草稿状态。
final class AskQuestionAnswerDraft {
  /// 构造单题作答草稿。
  const AskQuestionAnswerDraft({
    this.selectedOptionIds = const <String>[],
    this.customEnabled = false,
    this.customText = '',
  });

  /// 已选中的预设选项 [AskQuestionOption.id] 列表。
  final List<String> selectedOptionIds;

  /// 是否勾选「其他（自定义回答）」。
  final bool customEnabled;

  /// 自定义输入的回答文本。
  final String customText;

  /// 生成局部修改后的作答草稿副本。
  AskQuestionAnswerDraft copyWith({
    List<String>? selectedOptionIds,
    bool? customEnabled,
    String? customText,
  }) {
    return AskQuestionAnswerDraft(
      selectedOptionIds: selectedOptionIds ?? this.selectedOptionIds,
      customEnabled: customEnabled ?? this.customEnabled,
      customText: customText ?? this.customText,
    );
  }
}

/// 用户点击提交问卷后生成的统一跨引擎答案载荷。
final class AskQuestionSubmission {
  /// 构造统一问卷提交结果。
  const AskQuestionSubmission({
    required this.answersByQuestion,
    required this.answersByCodexKey,
    required this.summaryText,
    required this.replyPrompt,
    required this.claudeUpdatedInputJson,
    required this.codexUpdatedInputJson,
    required this.answeredCount,
    required this.skippedCount,
    required this.allSkipped,
  });

  /// 按问题题干索引的答案映射（兼容 Claude Code `updatedInput.answers`）。
  final Map<String, String> answersByQuestion;

  /// 优先按显式 `q.explicitId`（空时回退 `q.question`）索引的答案映射（兼容 Codex 多题提交）。
  final Map<String, String> answersByCodexKey;

  /// 面向审批回执与单行摘要的简洁文本。
  final String summaryText;

  /// 非阻塞 `ask_question` 通过 `DELIVERY_INTENT_REPLY` 发往下一轮的标准格式化正文。
  final String replyPrompt;

  /// 保留原始 `input_json` 全部键并注入题干键 `answers` 后的 JSON 字符串。
  final String claudeUpdatedInputJson;

  /// 保留原始 `input_json` 全部键并注入 `id/question` 键 `answers` 后的 JSON 字符串。
  final String codexUpdatedInputJson;

  /// 实际作答的题目数量。
  final int answeredCount;

  /// 空白跳过的题目数量。
  final int skippedCount;

  /// 是否所有题目均被空白跳过。
  final bool allSkipped;
}

/// ACP `elicitation_form` 单个受限表单字段类型（对齐 `VerdorDaemon` `parseElicitationFormContent` 五种强类型）。
enum ElicitationFieldType {
  /// 单行自由文本字段（JSON `string`）。
  text,

  /// 原生布尔开关字段（序列化时必须保持 JSON `true`/`false`，禁止强转字符串）。
  boolean,

  /// 原生整数数值字段（序列化时必须保持 JSON `int`，禁止强转字符串）。
  integer,

  /// 原生浮点/通用数值字段（序列化时必须保持 JSON `num`，禁止强转字符串）。
  number,

  /// 有限枚举单选字段（JSON `string`）。
  enumeration,

  /// 字符串数组多选或逗号分隔列表字段（JSON `string[]`）。
  stringArray,
}

/// ACP `elicitation_form` 单个表单字段定义。
final class ElicitationFormField {
  /// 构造受限表单字段定义。
  const ElicitationFormField({
    required this.name,
    required this.title,
    required this.type,
    this.description = '',
    this.options = const <({String value, String label})>[],
    this.required = false,
    this.defaultValue,
    this.placeholder = '',
  });

  /// 提交 JSON 对象中的字段键名。
  final String name;

  /// 面向用户展示的字段标题。
  final String title;

  /// 字段值类型。
  final ElicitationFieldType type;

  /// 可选字段补充说明。
  final String description;

  /// 当 [type] 为 [ElicitationFieldType.enumeration] 时的候选枚举值列表。
  final List<({String value, String label})> options;

  /// 是否必填。
  final bool required;

  /// 可选默认值（`String` 或 `bool`）。
  final Object? defaultValue;

  /// 可选输入框占位提示。
  final String placeholder;
}

/// ACP `elicitation_form` 结构化表单问询模型。
final class ElicitationFormSpec {
  /// 构造 ACP 表单问询规格。
  const ElicitationFormSpec({
    required this.elicitationId,
    required this.title,
    this.description = '',
    required this.fields,
  });

  /// 问询唯一标识。
  final String elicitationId;

  /// 表单主标题。
  final String title;

  /// 表单补充说明。
  final String description;

  /// 受限字段列表。
  final List<ElicitationFormField> fields;
}

/// ACP `elicitation_url` 防钓鱼目标主机名解析结果（对齐 `design/0019` 与 `incidents/0004`）。
final class ParsedElicitationUrlHost {
  /// 构造外链防钓鱼主机解析结果。
  const ParsedElicitationUrlHost({
    required this.host,
    required this.scheme,
    required this.isHttps,
    required this.isValidHttp,
    required this.normalizedUrl,
  });

  /// 规范化主机名（含非默认端口；非法 URL 时为空串）。
  final String host;

  /// 协议名（如 `'https'` 或 `'http'`）。
  final String scheme;

  /// 是否为 HTTPS 加密链接。
  final bool isHttps;

  /// 是否为允许调起系统默认浏览器的合法 HTTP(S) URL。
  final bool isValidHttp;

  /// 规范化后的完整 URL。
  final String normalizedUrl;
}

/// 非阻塞回合等待型 `ask_question` 待决提问模型（轨道 B，无 `PendingApproval`）。
final class PendingTurnAskQuestion {
  /// 构造非阻塞回合待回答问题。
  const PendingTurnAskQuestion({
    required this.sessionId,
    required this.turnId,
    required this.toolCallId,
    required this.toolName,
    required this.payload,
    this.rawInputJson = '',
  });

  /// 所属会话标识。
  final String sessionId;

  /// 发起提问的回合标识。
  final String turnId;

  /// 发起提问的工具调用标识（回填至 `DeliverTurnCommand.reply_to_question_id`）。
  final String toolCallId;

  /// 原始工具名。
  final String toolName;

  /// 解析后的多题问卷载荷。
  final AskQuestionPayload payload;

  /// 原始工具参数 JSON。
  final String rawInputJson;
}

/// 经 6 类 Harness 编码矩阵编码后的 `ResolveApprovalCommand` 提交参数。
final class EncodedApprovalResolution {
  /// 构造编码后的审批裁决载荷。
  const EncodedApprovalResolution({
    required this.allow,
    this.allowAlways = false,
    this.updatedInputJson = '',
    this.selectedValue = '',
    this.reason = '',
  });

  /// 是否批准放行（`false` 映射 `APPROVAL_DECISION_KIND_DENY`）。
  final bool allow;

  /// 是否始终允许（仅常规二元权限且非高危域时可用）。
  final bool allowAlways;

  /// 写回 `ResolveApprovalCommand.updated_input_json` 的序列化 JSON。
  final String updatedInputJson;

  /// 写回 `ResolveApprovalCommand.selected_value` 的选中值或摘要。
  final String selectedValue;

  /// 写回 `ResolveApprovalCommand.reason` 的人类可读说明。
  final String reason;
}

// ==============================
// 公开多引擎问答解析与答案编码工具集
// ==============================

/// 双轨交互式提问识别、解析与 6 类 Harness 答案编码纯函数集。
abstract final class AskQuestionCodec {
  static const String _skippedAnswerText = '（未选择，交由智能体自行判断）';

  static final RegExp _recommendPrefixRe = RegExp(
    r'^\s*(?:\(\s*recommended\s*\)|\[\s*recommended\s*\]|（\s*推荐\s*）|\(\s*推荐\s*\))\s*[:：\-—]?\s*',
    caseSensitive: false,
  );
  static final RegExp _recommendSuffixRe = RegExp(
    r'\s*(?:[:：\-—]?\s*)?(?:\(\s*recommended\s*\)|\[\s*recommended\s*\]|（\s*推荐\s*）|\(\s*推荐\s*\))\s*$',
    caseSensitive: false,
  );
  static final RegExp _replyHeaderRe = RegExp(
    r'^(?:【问答确认】|\[Q&A Confirmation\]|以下是我的选择[：:])\s*$',
    multiLine: true,
  );
  static final RegExp _legacySingleReplyRe = RegExp(
    r'^关于「(.+?)」[，,]?\s*我的选择是[：:]\s*([\s\S]+)$',
  );

  /// 判断工具名是否属于交互式向用户提问工具（兼容 `ask_question`、`AskUserQuestion`、`request_user_input` 及命名空间前缀）。
  static bool isAskUserQuestionToolName(String toolName) {
    final normalized = toolName.trim().toLowerCase();
    if (normalized.isEmpty) {
      return false;
    }
    if (normalized.contains('askuserquestion') ||
        normalized.contains('ask_user_question')) {
      return true;
    }
    final parts = normalized
        .split(RegExp(r'(?:__|[:./])'))
        .where((s) => s.isNotEmpty)
        .toList(growable: false);
    final tail = parts.isEmpty ? normalized : parts.last;
    return tail == 'ask_question' ||
        tail == 'askuserquestion' ||
        tail == 'ask_user_question' ||
        tail == 'ask-user-question' ||
        tail == 'request_user_input' ||
        tail == 'request-user-input' ||
        tail == 'requestuserinput';
  }

  /// 判断工具输出是否已包含真实用户作答（过滤 `{"status":"pending","answers":{}}`、`{"selected_value":null}` 等占位载荷）。
  static bool hasRealAskQuestionAnswerOutput(String rawOutput) {
    final trimmed = rawOutput.trim();
    if (trimmed.isEmpty) {
      return false;
    }
    final decoded = _tryDecodeMap(trimmed);
    if (decoded != null) {
      final status = (decoded['status']?.toString() ?? '').trim().toLowerCase();
      if (status == 'pending' || status == 'waiting') {
        return false;
      }
      for (final key in const <String>[
        'answers',
        'answer',
        'selected_value',
        'selectedValue',
      ]) {
        final val = decoded[key];
        if (val is String && val.trim().isNotEmpty) {
          return true;
        }
        if (val is List && val.isNotEmpty) {
          return true;
        }
        if (val is Map && val.isNotEmpty) {
          final hasNonEmpty = val.values.any(
            (v) => v != null && v.toString().trim().isNotEmpty,
          );
          if (hasNonEmpty) {
            return true;
          }
        }
      }
      return false;
    }
    return RegExp(
      r'\b(?:user\s+(?:has\s+)?answered|selected_value|selectedValue)\b|用户已回答|已选择',
      caseSensitive: false,
    ).hasMatch(trimmed);
  }

  /// 判断一条用户消息文本是否为问答卡片生成的标准确认回执。
  static bool isAskQuestionReplyText(String text) {
    final trimmed = text.trim();
    if (trimmed.isEmpty) {
      return false;
    }
    final firstLine = trimmed.split('\n').first.trim();
    return _replyHeaderRe.hasMatch(firstLine) ||
        _legacySingleReplyRe.hasMatch(trimmed);
  }

  /// 剥离选项文本前后的 `(Recommended)` / `（推荐）` 标记并返回 `(洁净标签, 是否推荐)`。
  static ({String cleanLabel, bool recommended}) stripRecommendationMarker(
    String rawText,
  ) {
    var text = rawText.trim();
    var recommended = false;
    if (_recommendPrefixRe.hasMatch(text)) {
      recommended = true;
      text = text.replaceFirst(_recommendPrefixRe, '').trim();
    }
    if (_recommendSuffixRe.hasMatch(text)) {
      recommended = true;
      text = text.replaceFirst(_recommendSuffixRe, '').trim();
    }
    return (cleanLabel: text.isEmpty ? rawText.trim() : text, recommended: recommended);
  }

  /// 从 `input_json`（或兜底 `fallbackOptions` / `fallbackQuestion`）解析结构化多题问卷。
  static AskQuestionPayload? parseAskQuestionInput(
    String toolName,
    String rawInputJson, {
    String fallbackQuestion = '',
    List<String> fallbackOptions = const <String>[],
  }) {
    final map = _tryDecodeMap(rawInputJson);
    final questions = <AskQuestionItem>[];
    final prefilled = <String, String>{};

    if (map != null) {
      final rawAnswers = map['answers'];
      if (rawAnswers is Map) {
        for (final entry in rawAnswers.entries) {
          final k = entry.key.toString().trim();
          final v = entry.value?.toString().trim() ?? '';
          if (k.isNotEmpty && v.isNotEmpty) {
            prefilled[k] = v;
          }
        }
      }

      final rawQuestions = map['questions'];
      if (rawQuestions is List) {
        for (var qIdx = 0; qIdx < rawQuestions.length; qIdx++) {
          final qObj = rawQuestions[qIdx];
          if (qObj is! Map) {
            continue;
          }
          final qText =
              (qObj['question'] ?? qObj['prompt'] ?? qObj['title'] ?? '')
                  .toString()
                  .trim();
          if (qText.isEmpty) {
            continue;
          }
          final explicitId = (qObj['id'] ?? '').toString().trim();
          final header = (qObj['header'] ?? '').toString().trim();
          final multiSelect =
              (qObj['multiSelect'] == true) ||
              (qObj['is_multi_select'] == true) ||
              (qObj['allow_multiple'] == true);
          final parsedOptions = _parseOptionList(qObj['options']);
          questions.add(
            AskQuestionItem(
              id: explicitId.isNotEmpty ? explicitId : 'q_$qIdx',
              explicitId: explicitId,
              header: header,
              question: qText,
              multiSelect: multiSelect,
              options: parsedOptions,
            ),
          );
        }
      } else {
        // 兼容顶层单题 `{ question: "...", options: [...] }` 结构。
        final singleQ =
            (map['question'] ?? map['prompt'] ?? fallbackQuestion)
                .toString()
                .trim();
        if (singleQ.isNotEmpty) {
          final singleId = (map['id'] ?? '').toString().trim();
          final multi =
              (map['multiSelect'] == true) || (map['is_multi_select'] == true);
          final opts = _parseOptionList(map['options'] ?? fallbackOptions);
          questions.add(
            AskQuestionItem(
              id: singleId.isNotEmpty ? singleId : 'q_0',
              explicitId: singleId,
              question: singleQ,
              multiSelect: multi,
              options: opts,
            ),
          );
        }
      }
    }

    if (questions.isEmpty &&
        (isAskUserQuestionToolName(toolName) || fallbackOptions.isNotEmpty)) {
      final title = fallbackQuestion.trim().isNotEmpty
          ? fallbackQuestion.trim()
          : '请选择一项方案以继续';
      if (fallbackOptions.isNotEmpty || isAskUserQuestionToolName(toolName)) {
        questions.add(
          AskQuestionItem(
            id: 'q_0',
            question: title,
            options: _parseOptionList(fallbackOptions),
          ),
        );
      }
    }

    if (questions.isEmpty) {
      return null;
    }

    final isClaudeStyle =
        toolName.contains('AskUserQuestion') ||
        (map != null &&
            map['questions'] is List &&
            (map['questions'] as List).any(
              (q) => q is Map && (q.containsKey('multiSelect') || q.containsKey('header')),
            ));
    return AskQuestionPayload(
      sourceFormat: isClaudeStyle ? 'AskUserQuestion' : 'ask_question',
      questions: List<AskQuestionItem>.unmodifiable(questions),
      prefilledAnswers: Map<String, String>.unmodifiable(prefilled),
    );
  }

  /// 解析 ACP `elicitation_form` 的 JSON Schema / `fields` 定义。
  static ElicitationFormSpec? parseElicitationForm({
    required String elicitationId,
    required String fallbackTitle,
    required String rawInputJson,
  }) {
    final map = _tryDecodeMap(rawInputJson);
    if (map == null) {
      return null;
    }
    final title = (map['title'] ?? map['message'] ?? fallbackTitle)
        .toString()
        .trim();
    final description = (map['description'] ?? '').toString().trim();
    final fields = <ElicitationFormField>[];

    // 1. 兼容标准 JSON Schema `{ requestedSchema / schema: { properties: {...}, required: [...] } }`。
    final schemaCandidate =
        (map['requestedSchema'] is Map
            ? map['requestedSchema'] as Map
            : (map['schema'] is Map ? map['schema'] as Map : map));
    final requiredSet = <String>{
      if (schemaCandidate['required'] is List)
        for (final r in schemaCandidate['required'] as List)
          r.toString().trim(),
    };

    if (schemaCandidate['properties'] is Map) {
      final props = schemaCandidate['properties'] as Map;
      for (final entry in props.entries) {
        final key = entry.key.toString().trim();
        final spec = entry.value;
        if (key.isEmpty || spec is! Map) {
          continue;
        }
        fields.add(_parseSingleSchemaField(key, spec, requiredSet.contains(key)));
      }
    } else if (map['fields'] is List) {
      for (final rawField in map['fields'] as List) {
        if (rawField is! Map) {
          continue;
        }
        final key = (rawField['name'] ?? rawField['key'] ?? '')
            .toString()
            .trim();
        if (key.isEmpty) {
          continue;
        }
        final isReq =
            rawField['required'] == true || requiredSet.contains(key);
        fields.add(_parseSingleSchemaField(key, rawField, isReq));
      }
    }

    if (fields.isEmpty) {
      return null;
    }
    return ElicitationFormSpec(
      elicitationId: elicitationId,
      title: title.isNotEmpty ? title : '请补充所需配置项',
      description: description,
      fields: List<ElicitationFormField>.unmodifiable(fields),
    );
  }

  /// 严格提取 `elicitation_url` 目标主机名与协议安全性，用于醒目防钓鱼提示。
  static ParsedElicitationUrlHost parseElicitationUrl(String rawUrl) {
    final trimmed = rawUrl.trim();
    if (trimmed.isEmpty) {
      return const ParsedElicitationUrlHost(
        host: '',
        scheme: '',
        isHttps: false,
        isValidHttp: false,
        normalizedUrl: '',
      );
    }
    final uri = Uri.tryParse(trimmed);
    if (uri == null || !uri.hasAuthority || uri.host.trim().isEmpty) {
      return const ParsedElicitationUrlHost(
        host: '',
        scheme: '',
        isHttps: false,
        isValidHttp: false,
        normalizedUrl: '',
      );
    }
    final scheme = uri.scheme.toLowerCase();
    final isHttp = scheme == 'https' || scheme == 'http';
    if (!isHttp) {
      return ParsedElicitationUrlHost(
        host: '',
        scheme: scheme,
        isHttps: false,
        isValidHttp: false,
        normalizedUrl: trimmed,
      );
    }
    final defaultPort = scheme == 'https' ? 443 : 80;
    final hostLabel = (uri.hasPort && uri.port != defaultPort)
        ? '${uri.host}:${uri.port}'
        : uri.host;
    return ParsedElicitationUrlHost(
      host: hostLabel,
      scheme: scheme,
      isHttps: scheme == 'https',
      isValidHttp: true,
      normalizedUrl: uri.toString(),
    );
  }

  /// 根据 `PendingApproval` 原始字段判定移动端 UI 交互类型（[MobileApprovalKind]）。
  static MobileApprovalKind classifyApprovalKind({
    required String toolName,
    required String interactionKind,
    required String inputJson,
    required List<String> options,
    required String elicitationId,
    required String elicitationUrl,
    String reason = '',
  }) {
    final kind = interactionKind.trim().toLowerCase();
    if (kind == 'elicitation_url' || elicitationUrl.trim().isNotEmpty) {
      return MobileApprovalKind.elicitationUrl;
    }
    if (kind == 'elicitation_form') {
      final form = parseElicitationForm(
        elicitationId: elicitationId,
        fallbackTitle: reason,
        rawInputJson: inputJson,
      );
      return form != null
          ? MobileApprovalKind.elicitationForm
          : MobileApprovalKind.unsupported;
    }
    if (isAskUserQuestionToolName(toolName) ||
        kind == 'question' ||
        kind == 'ask_question') {
      final parsed = parseAskQuestionInput(
        toolName,
        inputJson,
        fallbackQuestion: reason,
        fallbackOptions: options,
      );
      if (parsed != null) {
        return MobileApprovalKind.askUserQuestion;
      }
    }
    if (elicitationId.trim().isNotEmpty) {
      final form = parseElicitationForm(
        elicitationId: elicitationId,
        fallbackTitle: reason,
        rawInputJson: inputJson,
      );
      return form != null
          ? MobileApprovalKind.elicitationForm
          : MobileApprovalKind.unsupported;
    }
    return switch (kind) {
      '' || 'approval' || 'permission' => MobileApprovalKind.permission,
      'confirm' => MobileApprovalKind.confirm,
      'select' => MobileApprovalKind.select,
      'input' => MobileApprovalKind.input,
      'editor' => MobileApprovalKind.editor,
      'form' =>
        parseElicitationForm(
                  elicitationId: elicitationId,
                  fallbackTitle: reason,
                  rawInputJson: inputJson,
                ) !=
                null
            ? MobileApprovalKind.elicitationForm
            : MobileApprovalKind.unsupported,
      _ => MobileApprovalKind.unsupported,
    };
  }

  /// 将用户在问卷各题上的草稿收敛为跨引擎兼容的 [AskQuestionSubmission]。
  static AskQuestionSubmission buildSubmission({
    required AskQuestionPayload payload,
    required String rawInputJson,
    required Map<String, AskQuestionAnswerDraft> drafts,
  }) {
    final answersByQuestion = <String, String>{};
    final answersByCodexKey = <String, String>{};
    final summaryParts = <String>[];
    final replyLines = <String>['【问答确认】'];
    var answeredCount = 0;
    var skippedCount = 0;

    for (var i = 0; i < payload.questions.length; i++) {
      final q = payload.questions[i];
      final draft = drafts[q.id] ?? const AskQuestionAnswerDraft();
      final chosenLabels = <String>[];
      for (final opt in q.options) {
        if (draft.selectedOptionIds.contains(opt.id)) {
          chosenLabels.add(opt.label);
        }
      }
      final customTrimmed = draft.customText.trim();
      if ((draft.customEnabled || q.options.isEmpty) &&
          customTrimmed.isNotEmpty) {
        chosenLabels.add(customTrimmed);
      }

      final String answerText;
      if (chosenLabels.isEmpty) {
        skippedCount++;
        answerText = _skippedAnswerText;
      } else {
        answeredCount++;
        answerText = chosenLabels.join('、');
      }

      answersByQuestion[q.question] = answerText;
      final codexKey = q.explicitId.isNotEmpty ? q.explicitId : q.question;
      answersByCodexKey[codexKey] = answerText;
      summaryParts.add(answerText);
      replyLines.add('${i + 1}. ${q.question}：$answerText');
    }

    final baseMap = _tryDecodeMap(rawInputJson) ?? const <String, Object?>{};
    final claudeMap = <String, Object?>{
      ...baseMap,
      'answers': answersByQuestion,
    };
    final codexMap = <String, Object?>{
      ...baseMap,
      'answers': answersByCodexKey,
    };

    final rawSummary = summaryParts.join('；');
    final clippedSummary = rawSummary.length > 220
        ? '${rawSummary.substring(0, 217)}…'
        : rawSummary;

    return AskQuestionSubmission(
      answersByQuestion: Map<String, String>.unmodifiable(answersByQuestion),
      answersByCodexKey: Map<String, String>.unmodifiable(answersByCodexKey),
      summaryText: clippedSummary,
      replyPrompt: replyLines.join('\n'),
      claudeUpdatedInputJson: jsonEncode(claudeMap),
      codexUpdatedInputJson: jsonEncode(codexMap),
      answeredCount: answeredCount,
      skippedCount: skippedCount,
      allSkipped: answeredCount == 0,
    );
  }

  /// 编码阻塞式结构化问卷（Claude Code `AskUserQuestion` vs OpenAI Codex `requestUserInput`）的审批裁决。
  static EncodedApprovalResolution encodeBlockingQuestionResolution({
    required String originHarnessKind,
    required AskQuestionPayload payload,
    required bool supportsRewrite,
    required AskQuestionSubmission submission,
  }) {
    final lowerHarness = originHarnessKind.trim().toLowerCase();
    final hasExplicitIds = payload.questions.any(
      (q) => q.explicitId.isNotEmpty,
    );
    final useCodexKeys = lowerHarness.contains('codex') || hasExplicitIds;
    final updatedJson = supportsRewrite
        ? (useCodexKeys
              ? submission.codexUpdatedInputJson
              : submission.claudeUpdatedInputJson)
        : '';
    return EncodedApprovalResolution(
      allow: true,
      updatedInputJson: updatedJson,
      selectedValue: submission.summaryText,
      reason: submission.summaryText,
    );
  }

  /// 编码 Pi 原生交互提示（`confirm` / `select` / `input` / `editor`）的审批裁决。
  static EncodedApprovalResolution encodePiPromptResolution({
    required MobileApprovalKind kind,
    required bool allow,
    String selectedOrEnteredText = '',
  }) {
    if (!allow) {
      return const EncodedApprovalResolution(allow: false, reason: '用户已取消');
    }
    if (kind == MobileApprovalKind.confirm) {
      return const EncodedApprovalResolution(allow: true);
    }
    final value = selectedOrEnteredText.trim();
    return EncodedApprovalResolution(
      allow: true,
      selectedValue: value,
      reason: value.length > 160 ? '${value.substring(0, 157)}…' : value,
    );
  }

  /// 编码 ACP `elicitation_form` 表单问询裁决（保持原生 JSON 布尔值，严禁包进 `{answers}`）。
  static EncodedApprovalResolution encodeElicitationFormResolution({
    required bool accept,
    Map<String, Object?> values = const <String, Object?>{},
    String reason = '',
  }) {
    if (!accept) {
      return EncodedApprovalResolution(
        allow: false,
        reason: reason.isNotEmpty ? reason : '已拒绝表单填写请求',
      );
    }
    return EncodedApprovalResolution(
      allow: true,
      updatedInputJson: jsonEncode(values),
      reason: reason.isNotEmpty ? reason : '已提交表单信息',
    );
  }

  /// 编码 ACP `elicitation_url` 外链授权问询裁决（不伪造表单 JSON）。
  static EncodedApprovalResolution encodeElicitationUrlResolution({
    required bool accept,
    String reason = '',
  }) {
    return EncodedApprovalResolution(
      allow: accept,
      reason: reason.isNotEmpty
          ? reason
          : (accept ? '已在浏览器完成外部授权' : '已取消外部链接授权'),
    );
  }

  // ==============================
  // 私有 JSON 容错解析辅助
  // ==============================

  static Map<String, Object?>? _tryDecodeMap(String rawJson) {
    final trimmed = rawJson.trim();
    if (trimmed.isEmpty || !trimmed.startsWith('{')) {
      return null;
    }
    try {
      final decoded = jsonDecode(trimmed);
      if (decoded is Map) {
        return decoded.map<String, Object?>(
          (k, v) => MapEntry<String, Object?>(k.toString(), v),
        );
      }
    } catch (_) {}
    return null;
  }

  static List<AskQuestionOption> _parseOptionList(Object? rawOptions) {
    if (rawOptions is! List) {
      return const <AskQuestionOption>[];
    }
    final out = <AskQuestionOption>[];
    for (var i = 0; i < rawOptions.length; i++) {
      final item = rawOptions[i];
      if (item is String) {
        final trimmed = item.trim();
        if (trimmed.isEmpty) {
          continue;
        }
        final stripped = stripRecommendationMarker(trimmed);
        out.add(
          AskQuestionOption(
            id: 'opt_$i',
            label: stripped.cleanLabel,
            rawValue: trimmed,
            recommended: stripped.recommended,
          ),
        );
      } else if (item is Map) {
        final rawLabel = (item['label'] ?? item['value'] ?? item['title'] ?? '')
            .toString()
            .trim();
        if (rawLabel.isEmpty) {
          continue;
        }
        final desc = (item['description'] ?? '').toString().trim();
        final explicitRec = item['recommended'] == true;
        final stripped = stripRecommendationMarker(rawLabel);
        out.add(
          AskQuestionOption(
            id: (item['id'] ?? 'opt_$i').toString().trim(),
            label: stripped.cleanLabel,
            rawValue: rawLabel,
            description: desc,
            recommended: explicitRec || stripped.recommended,
          ),
        );
      }
    }
    return List<AskQuestionOption>.unmodifiable(out);
  }

  static ElicitationFormField _parseSingleSchemaField(
    String name,
    Map<dynamic, dynamic> spec,
    bool isRequired,
  ) {
    final title = (spec['title'] ?? spec['label'] ?? name).toString().trim();
    final description = (spec['description'] ?? '').toString().trim();
    final placeholder = (spec['placeholder'] ?? '').toString().trim();
    final rawType = (spec['type'] ?? 'string').toString().trim().toLowerCase();
    final rawEnum = spec['enum'] ?? spec['options'];

    if (rawType == 'boolean' || rawType == 'bool') {
      final defBool = spec['default'] is bool
          ? spec['default'] as bool
          : (spec['defaultValue'] is bool
                ? spec['defaultValue'] as bool
                : false);
      return ElicitationFormField(
        name: name,
        title: title.isNotEmpty ? title : name,
        type: ElicitationFieldType.boolean,
        description: description,
        required: isRequired,
        defaultValue: defBool,
      );
    }

    if (rawType == 'integer' || rawType == 'int') {
      final rawDef = spec['default'] ?? spec['defaultValue'];
      final defInt = rawDef is int
          ? rawDef
          : (rawDef is num
                ? rawDef.toInt()
                : (rawDef != null ? int.tryParse(rawDef.toString()) : null));
      return ElicitationFormField(
        name: name,
        title: title.isNotEmpty ? title : name,
        type: ElicitationFieldType.integer,
        description: description,
        required: isRequired,
        defaultValue: defInt,
        placeholder: placeholder,
      );
    }

    if (rawType == 'number' || rawType == 'float' || rawType == 'double') {
      final rawDef = spec['default'] ?? spec['defaultValue'];
      final defNum = rawDef is num
          ? rawDef
          : (rawDef != null ? double.tryParse(rawDef.toString()) : null);
      return ElicitationFormField(
        name: name,
        title: title.isNotEmpty ? title : name,
        type: ElicitationFieldType.number,
        description: description,
        required: isRequired,
        defaultValue: defNum,
        placeholder: placeholder,
      );
    }

    if (rawType == 'array') {
      final itemsSpec = spec['items'] is Map
          ? spec['items'] as Map<dynamic, dynamic>
          : const <dynamic, dynamic>{};
      final itemEnum = itemsSpec['enum'] ?? itemsSpec['options'] ?? rawEnum;
      final arrayOpts = <({String value, String label})>[];
      if (itemEnum is List) {
        for (final entry in itemEnum) {
          if (entry is Map) {
            final v = (entry['value'] ?? entry['label'] ?? '')
                .toString()
                .trim();
            final l = (entry['label'] ?? v).toString().trim();
            if (v.isNotEmpty) {
              arrayOpts.add((value: v, label: l));
            }
          } else {
            final v = entry.toString().trim();
            if (v.isNotEmpty) {
              arrayOpts.add((value: v, label: v));
            }
          }
        }
      }
      final rawDef = spec['default'] ?? spec['defaultValue'];
      final defList = rawDef is List
          ? List<String>.unmodifiable(
              rawDef
                  .map((e) => e.toString().trim())
                  .where((s) => s.isNotEmpty),
            )
          : const <String>[];
      return ElicitationFormField(
        name: name,
        title: title.isNotEmpty ? title : name,
        type: ElicitationFieldType.stringArray,
        description: description,
        options: List<({String value, String label})>.unmodifiable(arrayOpts),
        required: isRequired,
        defaultValue: defList,
        placeholder: placeholder,
      );
    }

    if (rawType == 'enum' || (rawEnum is List && rawEnum.isNotEmpty)) {
      final enumOpts = <({String value, String label})>[];
      if (rawEnum is List) {
        for (final entry in rawEnum) {
          if (entry is Map) {
            final v = (entry['value'] ?? entry['label'] ?? '')
                .toString()
                .trim();
            final l = (entry['label'] ?? v).toString().trim();
            if (v.isNotEmpty) {
              enumOpts.add((value: v, label: l));
            }
          } else {
            final v = entry.toString().trim();
            if (v.isNotEmpty) {
              enumOpts.add((value: v, label: v));
            }
          }
        }
      }
      final defStr = (spec['default'] ?? spec['defaultValue'])
          ?.toString()
          .trim();
      return ElicitationFormField(
        name: name,
        title: title.isNotEmpty ? title : name,
        type: ElicitationFieldType.enumeration,
        description: description,
        options: List<({String value, String label})>.unmodifiable(enumOpts),
        required: isRequired,
        defaultValue: (defStr != null && defStr.isNotEmpty)
            ? defStr
            : (enumOpts.isNotEmpty ? enumOpts.first.value : ''),
        placeholder: placeholder,
      );
    }

    final defText = (spec['default'] ?? spec['defaultValue'] ?? '').toString();
    return ElicitationFormField(
      name: name,
      title: title.isNotEmpty ? title : name,
      type: ElicitationFieldType.text,
      description: description,
      required: isRequired,
      defaultValue: defText,
      placeholder: placeholder,
    );
  }
}
