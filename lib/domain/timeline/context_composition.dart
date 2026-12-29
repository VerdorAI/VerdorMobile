/// 对话上下文窗口六大分类构成纯 Dart 领域模型（严禁导入 Flutter 或 Protobuf）。
///
/// 依据 `design/0095` 与 `design/0018`：
/// - 定义 6 个互斥且完备的一级上下文分类（[ContextCategory]）、计量校准模式
///   （[ContextBreakdownMode]）与工具定义加载模式（[ToolSchemaLoadMode]）；
/// - 提供零外部依赖的不可变快照模型 [ContextCompositionSnapshot]、
///   [ContextCategoryBreakdown] 与 [ContextBreakdownSubItem]，确保领域层可毫秒级无头单测；
/// - 服务端仅在 [ContextBreakdownSubItem.label] 传递语言无关专有名词，结构性文案统一由
///   UI 渲染层依据 [ContextBreakdownSubItem.kind] 与计数动态本地化。
library;

/// 当前生效上下文窗口的一级分类（按固定展示顺序排列，对齐 `design/0095`）。
enum ContextCategory {
  /// 未指定或未知的扩展分类。
  unspecified,

  /// 系统指令（全局与项目指令、已关联项目摘要与运行环境说明）。
  systemInstructions,

  /// 技能注入（技能索引、会话增量同步与已读技能正文）。
  skills,

  /// 工具与 MCP（内建工具、插件工具与外部 MCP 工具定义）。
  toolsAndMcp,

  /// 对话消息（用户消息、助手正文回复与历史压缩摘要）。
  conversation,

  /// 工具执行与思考（普通工具入参/返回与推理思考内容）。
  toolActivity,

  /// 引擎内置及其他（底层宿主内置提示、多模态编码与估算残差）。
  hostAndOther;

  /// 六大分类的规范展示顺序（用于分段进度条与分类清单的确定性排序）。
  static const List<ContextCategory> canonicalOrder = <ContextCategory>[
    ContextCategory.systemInstructions,
    ContextCategory.skills,
    ContextCategory.toolsAndMcp,
    ContextCategory.conversation,
    ContextCategory.toolActivity,
    ContextCategory.hostAndOther,
  ];
}

/// 上下文分类构成 Token 计数的校准模式（对齐 `design/0095`）。
enum ContextBreakdownMode {
  /// 未指定模式。
  unspecified,

  /// 混合锚定模式：可观测分类按本地估算，残差归入 [ContextCategory.hostAndOther] 对齐上游实测总量。
  hybridAnchored,

  /// 全透明校准模式：内核掌握完整提示与工具上下文，各分类直接校准对齐。
  transparentCalibrated,

  /// 仅静态预估模式：尚未产生实测对话轮次，展示初始静态基线预估占比。
  estimatedOnly,

  /// 等比缩放模式：原始估算总和超过实测窗口总量，已按实测总量等比例缩放守恒。
  scaledToTotal,
}

/// 工具 Schema 注入加载模式（区分全量预加载与按需懒加载）。
enum ToolSchemaLoadMode {
  /// 未指定加载模式。
  unspecified,

  /// 建会即全量注入工具定义。
  eager,

  /// 默认仅注入轻量目录名，按需加载完整工具定义。
  lazy,
}

/// 单个一级分类下的有界二级构成细项（不可变纯 Dart 模型）。
class ContextBreakdownSubItem {
  /// 构造单条二级构成细项。
  const ContextBreakdownSubItem({
    this.key = '',
    this.label = '',
    this.kind = '',
    required this.tokens,
    this.itemCount = 0,
    this.activeCount = 0,
  });

  /// 稳定机器键（如 `skill:verdor-github-help`、`plugin:verdor-github`）。
  final String key;

  /// 语言无关专有名词（如技能名、插件展示名或外部 MCP 服务名）；结构性细项可为空。
  final String label;

  /// 结构性细项类型键（如 `instruction`、`skill_body`、`plugin_tools`、`external_mcp`）。
  final String kind;

  /// 该细项估算或归因占用的 Token 数。
  final int tokens;

  /// 聚合条目总数（如技能总数、工具总数或调用次数；不适用时为 `0`）。
  final int itemCount;

  /// 当前已激活或已读条目数（如已读技能数或按需已加载工具数；不适用时为 `0`）。
  final int activeCount;

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      other is ContextBreakdownSubItem &&
          key == other.key &&
          label == other.label &&
          kind == other.kind &&
          tokens == other.tokens &&
          itemCount == other.itemCount &&
          activeCount == other.activeCount;

  @override
  int get hashCode =>
      Object.hash(key, label, kind, tokens, itemCount, activeCount);
}

/// 单个一级上下文分类的占用明细（不可变纯 Dart 模型）。
class ContextCategoryBreakdown {
  /// 构造单条一级分类占用明细。
  const ContextCategoryBreakdown({
    required this.category,
    required this.tokens,
    this.estimated = false,
    this.toolLoadMode = ToolSchemaLoadMode.unspecified,
    this.itemCount = 0,
    this.activeCount = 0,
    this.subItems = const <ContextBreakdownSubItem>[],
  });

  /// 所属一级分类。
  final ContextCategory category;

  /// 该分类占用的 Token 数。
  final int tokens;

  /// 是否基于纯估算值（而非精确计费读数）。
  final bool estimated;

  /// 工具定义加载模式（仅对 [ContextCategory.toolsAndMcp] 有意义）。
  final ToolSchemaLoadMode toolLoadMode;

  /// 分类内聚合条目总数（如已启用技能数或已暴露工具数）。
  final int itemCount;

  /// 分类内已激活条目数（如已读技能数或按需已激活工具数）。
  final int activeCount;

  /// 按占用降序排列的有界二级细项列表（Top 8 + 可选 `other`）。
  final List<ContextBreakdownSubItem> subItems;

  /// 是否存在可展开查看的二级明细。
  bool get hasSubItems => subItems.isNotEmpty;

  /// 当前工具分类是否处于按需懒加载模式。
  bool get isLazyTools =>
      category == ContextCategory.toolsAndMcp &&
      toolLoadMode == ToolSchemaLoadMode.lazy;

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      other is ContextCategoryBreakdown &&
          category == other.category &&
          tokens == other.tokens &&
          estimated == other.estimated &&
          toolLoadMode == other.toolLoadMode &&
          itemCount == other.itemCount &&
          activeCount == other.activeCount &&
          _listEquals(subItems, other.subItems);

  @override
  int get hashCode => Object.hash(
    category,
    tokens,
    estimated,
    toolLoadMode,
    itemCount,
    activeCount,
    Object.hashAll(subItems),
  );
}

/// 当前生效上下文窗口的六大分类构成快照（不可变纯 Dart 模型）。
class ContextCompositionSnapshot {
  /// 构造上下文分类构成快照。
  const ContextCompositionSnapshot({
    required this.mode,
    this.anchoredTotalTokens = 0,
    this.rawEstimatedTokens = 0,
    this.categories = const <ContextCategoryBreakdown>[],
  });

  /// 本次分类构成采用的校准模式。
  final ContextBreakdownMode mode;

  /// 用于守恒校准的上游权威总占用 Token 数（`0` 表示尚未有实测总量）。
  final int anchoredTotalTokens;

  /// 校准前各可观测分类的原始估算 Token 总和。
  final int rawEstimatedTokens;

  /// 原始一级分类明细列表。
  final List<ContextCategoryBreakdown> categories;

  /// 返回按 [ContextCategory.canonicalOrder] 排列且 `tokens > 0` 的有效分类列表。
  List<ContextCategoryBreakdown> get nonEmptyCategories {
    final filtered =
        categories
            .where(
              (item) =>
                  item.tokens > 0 &&
                  item.category != ContextCategory.unspecified,
            )
            .toList(growable: false)
          ..sort(
            (a, b) =>
                _categorySortIndex(a.category)
                    .compareTo(_categorySortIndex(b.category)),
          );
    return List<ContextCategoryBreakdown>.unmodifiable(filtered);
  }

  /// 所有非空有效分类的 Token 之和。
  int get totalCategoryTokens {
    var sum = 0;
    for (final item in nonEmptyCategories) {
      sum += item.tokens;
    }
    return sum;
  }

  /// 用于展示与占比计算的有效总占用 Token 数。
  int get effectiveTotalTokens {
    if (anchoredTotalTokens > 0) {
      return anchoredTotalTokens;
    }
    final catSum = totalCategoryTokens;
    if (catSum > 0) {
      return catSum;
    }
    return rawEstimatedTokens > 0 ? rawEstimatedTokens : 0;
  }

  /// 是否包含至少一个可渲染的非空分类。
  bool get hasVisibleBreakdown => nonEmptyCategories.isNotEmpty;

  /// 是否处于零轮次静态预估模式。
  bool get isEstimatedOnly => mode == ContextBreakdownMode.estimatedOnly;

  /// 是否处于等比缩放校准模式。
  bool get isScaledToTotal => mode == ContextBreakdownMode.scaledToTotal;

  /// 是否处于全透明校准模式（如内生 Bamboo）。
  bool get isTransparentCalibrated =>
      mode == ContextBreakdownMode.transparentCalibrated;

  /// 计算 [item] 在 [denominatorTokens]（缺省取 [effectiveTotalTokens]）中的占比 `[0.0, 1.0]`。
  double shareOf(ContextCategoryBreakdown item, {int? denominatorTokens}) {
    final denom = (denominatorTokens != null && denominatorTokens > 0)
        ? denominatorTokens
        : effectiveTotalTokens;
    if (denom <= 0 || item.tokens <= 0) {
      return 0.0;
    }
    return (item.tokens / denom).clamp(0.0, 1.0);
  }

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      other is ContextCompositionSnapshot &&
          mode == other.mode &&
          anchoredTotalTokens == other.anchoredTotalTokens &&
          rawEstimatedTokens == other.rawEstimatedTokens &&
          _listEquals(categories, other.categories);

  @override
  int get hashCode => Object.hash(
    mode,
    anchoredTotalTokens,
    rawEstimatedTokens,
    Object.hashAll(categories),
  );
}

// ==============================
// 私有排序与值相等辅助函数
// ==============================

int _categorySortIndex(ContextCategory category) {
  final idx = ContextCategory.canonicalOrder.indexOf(category);
  return idx >= 0 ? idx : ContextCategory.canonicalOrder.length;
}

bool _listEquals<T>(List<T> a, List<T> b) {
  if (identical(a, b)) {
    return true;
  }
  if (a.length != b.length) {
    return false;
  }
  for (var i = 0; i < a.length; i++) {
    if (a[i] != b[i]) {
      return false;
    }
  }
  return true;
}
