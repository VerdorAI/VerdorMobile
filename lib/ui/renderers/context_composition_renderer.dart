/// 会话上下文窗口六色分类构成进度条与手风琴明细渲染器（纯 `package:flutter/widgets.dart`）。
///
/// 依据 `design/0095`、`design/0083` 与 `spec/0007`：
/// - 以双配色四态语义令牌（[VerdorThemeTokens.plum] / [VerdorThemeTokens.done] /
///   [VerdorThemeTokens.amber] / [VerdorThemeTokens.primary] / [VerdorThemeTokens.lapis] /
///   `mutedForeground` 45% 透明度）呈现六大互斥分类，四套主题 100% 零撞色且无硬编码色值；
/// - 进度条支持段间 `1dp` 分隔与低占比（`< 0.5%`）`6dp` 光学保底；在未识别模型总容量
///   或零轮次静态预估态下同样完整呈现分类构成；
/// - 二级明细采用手风琴单开交互，全部结构性 `kind` 由客户端翻译为自然中文文案，
///   `label` 仅渲染专有名词；连接旧版 Daemon 无 `composition` 时平滑回退既有容量摘要。
library;

import 'dart:math' as math;

import 'package:flutter/widgets.dart';
import 'package:verdor_mobile/domain/timeline/plan_extractor.dart';
import 'package:verdor_mobile/ui/icons/verdor_icons.dart';
import 'package:verdor_mobile/ui/theme/paper_ink_tokens.dart';

/// 按四态主题令牌返回指定一级上下文分类的语义颜色（四套主题六色零撞色，对齐 `design/0095`）。
Color contextCategoryColor(VerdorThemeTokens tokens, ContextCategory category) {
  return switch (category) {
    ContextCategory.systemInstructions => tokens.plum,
    ContextCategory.skills => tokens.done,
    ContextCategory.toolsAndMcp => tokens.amber,
    ContextCategory.conversation => tokens.primary,
    ContextCategory.toolActivity => tokens.lapis,
    ContextCategory.hostAndOther || ContextCategory.unspecified =>
      tokens.mutedForeground.withValues(alpha: 0.45),
  };
}

/// 返回一级上下文分类的自然中文展示名称（遵循 `spec/0007`）。
String contextCategoryLabel(ContextCategory category) {
  return switch (category) {
    ContextCategory.systemInstructions => '系统指令',
    ContextCategory.skills => '技能注入',
    ContextCategory.toolsAndMcp => '工具与 MCP',
    ContextCategory.conversation => '对话消息',
    ContextCategory.toolActivity => '工具执行与思考',
    ContextCategory.hostAndOther || ContextCategory.unspecified => '引擎内置及其他',
  };
}

/// 将二级细项的结构性 [ContextBreakdownSubItem.kind] 与专有名词 [ContextBreakdownSubItem.label]
/// 转译为面向用户的自然中文标题（严禁裸露内部枚举或原始 `kind` 键名）。
String formatContextSubItemTitle(ContextBreakdownSubItem item) {
  final label = item.label.trim();
  final kind = item.kind.trim().toLowerCase();
  return switch (kind) {
    'instruction' => label.isNotEmpty ? '用户与项目指令 · 「$label」' : '用户与项目指令',
    'repos' => item.itemCount > 0 ? '已关联项目摘要（${item.itemCount} 个）' : '已关联项目摘要',
    'env_preamble' => '运行环境与规则说明',
    'skill_index' => _withCountSuffix(
      '技能目录索引',
      itemCount: item.itemCount,
      activeCount: item.activeCount,
      activeVerb: '已读',
    ),
    'skill_delta' =>
      item.itemCount > 0 ? '会话技能变更同步（${item.itemCount} 项）' : '会话技能变更同步',
    'skill_body' => label.isNotEmpty ? '技能「$label」' : '已读技能正文',
    'builtin_tools' => _withCountSuffix(
      '幽篁内置工具',
      itemCount: item.itemCount,
      activeCount: item.activeCount,
      activeVerb: '已用',
    ),
    'plugin_tools' => _withCountSuffix(
      label.isNotEmpty ? '插件「$label」' : '插件工具',
      itemCount: item.itemCount,
      activeCount: item.activeCount,
      activeVerb: '已用',
    ),
    'external_mcp' => _withCountSuffix(
      label.isNotEmpty ? 'MCP「$label」' : '外部 MCP 工具',
      itemCount: item.itemCount,
      activeCount: item.activeCount,
      activeVerb: '已用',
    ),
    'messages' => item.itemCount > 0 ? '对话消息正文（${item.itemCount} 条）' : '对话消息正文',
    'summary' => '压缩历史摘要',
    'tool_output' => _withCallCount(
      label.isNotEmpty ? '工具返回 · 「$label」' : '工具返回结果',
      item.itemCount,
    ),
    'tool_input' => _withCallCount(
      label.isNotEmpty ? '工具调用参数 · 「$label」' : '工具调用参数',
      item.itemCount,
    ),
    'reasoning' => '推理思考内容',
    'other' =>
      label.isNotEmpty
          ? '其他 · 「$label」'
          : (item.itemCount > 0 ? '其他（${item.itemCount} 项）' : '其他项'),
    _ => label.isNotEmpty ? label : '其他项',
  };
}

/// 将 Token 数量格式化为紧凑可读字符串（如 `1.2M`、`42.5K`、`512`）。
String formatContextTokenCount(int tokens) {
  final safe = tokens < 0 ? 0 : tokens;
  if (safe >= 1000000) {
    return '${(safe / 1000000).toStringAsFixed(1)}M';
  }
  if (safe >= 1000) {
    return '${(safe / 1000).toStringAsFixed(1)}K';
  }
  return '$safe';
}

/// 对话上下文窗口详情与六大分类构成卡片（供无头浮层承载，纯 `widgets.dart`）。
///
/// 当 [snapshot] 包含有效 [ContextWindowSnapshot.composition] 时渲染六色进度条、
/// 最多 6 行一级分类清单及手风琴单开二级细项；当连接旧版 Daemon 未携带分类构成时，
/// 平滑回退展示简洁的总容量与基础用量摘要。
class ContextCompositionDetailsRenderer extends StatefulWidget {
  /// 构造上下文窗口详情渲染器。
  const ContextCompositionDetailsRenderer({
    super.key,
    required this.tokens,
    required this.snapshot,
  });

  /// 当前实时生效的双配色四态主题令牌（`design/0083`）。
  final VerdorThemeTokens tokens;

  /// 当前会话上下文窗口快照。
  final ContextWindowSnapshot snapshot;

  @override
  State<ContextCompositionDetailsRenderer> createState() =>
      _ContextCompositionDetailsRendererState();
}

// ==============================
// 私有浮层状态、分段条布局与文案辅助
// ==============================

class _ContextCompositionDetailsRendererState
    extends State<ContextCompositionDetailsRenderer> {
  ContextCategory? _expandedCategory;

  @override
  void didUpdateWidget(covariant ContextCompositionDetailsRenderer oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (_expandedCategory != null) {
      final categories =
          widget.snapshot.composition?.nonEmptyCategories ??
          const <ContextCategoryBreakdown>[];
      final stillExpandable = categories.any(
        (item) => item.category == _expandedCategory && item.hasSubItems,
      );
      if (!stillExpandable) {
        _expandedCategory = null;
      }
    }
  }

  void _toggleCategory(ContextCategory category) {
    setState(() {
      _expandedCategory = _expandedCategory == category ? null : category;
    });
  }

  @override
  Widget build(BuildContext context) {
    final t = widget.tokens;
    final snap = widget.snapshot;
    final comp = snap.composition;
    final hasComposition = snap.hasComposition && comp != null;
    final pct = snap.percent;
    final isEstimatedPreTurn =
        snap.usedTokens == 0 && (comp?.isEstimatedOnly ?? false);

    return Padding(
      padding: const EdgeInsets.all(6),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        crossAxisAlignment: CrossAxisAlignment.start,
        children: <Widget>[
          _buildHeader(t, snap, pct, isEstimatedPreTurn: isEstimatedPreTurn),
          const SizedBox(height: 6),
          _buildSummaryLine(t, snap, isEstimatedPreTurn: isEstimatedPreTurn),
          if (hasComposition) ...<Widget>[
            const SizedBox(height: 12),
            _buildCompositionBar(t, snap, comp),
            const SizedBox(height: 12),
            _buildCategoryList(t, snap, comp),
            const SizedBox(height: 8),
            _buildModeFootnote(t, comp),
          ] else if (snap.hasKnownWindow) ...<Widget>[
            const SizedBox(height: 10),
            _buildLegacyProgressBar(t, snap),
          ],
          if (_hasTransmissionMetrics(snap)) ...<Widget>[
            const SizedBox(height: 10),
            Container(height: 1, color: t.borderSubtle),
            const SizedBox(height: 8),
            _buildTransmissionRow(t, snap),
          ],
        ],
      ),
    );
  }

  Widget _buildHeader(
    VerdorThemeTokens t,
    ContextWindowSnapshot snap,
    int? pct, {
    required bool isEstimatedPreTurn,
  }) {
    return Row(
      children: <Widget>[
        Text(
          '对话上下文容量',
          style: TextStyle(
            fontSize: 15,
            fontWeight: FontWeight.w700,
            color: t.foreground,
          ),
        ),
        if (snap.compacted) ...<Widget>[
          const SizedBox(width: 6),
          Container(
            padding: const EdgeInsets.symmetric(horizontal: 6, vertical: 2),
            decoration: BoxDecoration(
              color: t.emphasisSoft,
              borderRadius: BorderRadius.circular(MobileRadii.micro),
            ),
            child: Text(
              '已压缩',
              style: TextStyle(
                fontSize: 10.5,
                fontWeight: FontWeight.w600,
                color: t.emphasis,
              ),
            ),
          ),
        ],
        const Spacer(),
        if (pct != null)
          Text(
            isEstimatedPreTurn ? '约 $pct%' : '$pct%',
            style: TextStyle(
              fontSize: 13.5,
              fontFamily: 'monospace',
              fontWeight: FontWeight.w700,
              color: _percentHighlightColor(t, pct),
            ),
          )
        else
          Container(
            padding: const EdgeInsets.symmetric(horizontal: 7, vertical: 2),
            decoration: BoxDecoration(
              color: t.secondary,
              borderRadius: BorderRadius.circular(MobileRadii.micro),
            ),
            child: Text(
              '未识别上限',
              style: TextStyle(
                fontSize: 11,
                fontWeight: FontWeight.w500,
                color: t.mutedForeground,
              ),
            ),
          ),
      ],
    );
  }

  Widget _buildSummaryLine(
    VerdorThemeTokens t,
    ContextWindowSnapshot snap, {
    required bool isEstimatedPreTurn,
  }) {
    final usedText = formatContextTokenCount(snap.effectiveUsedTokens);
    final String summary;
    if (snap.hasKnownWindow) {
      final maxText = formatContextTokenCount(snap.contextWindowTokens);
      summary = isEstimatedPreTurn
          ? '初始静态预估约 $usedText Token，总容量 $maxText Token。'
          : '当前已使用 $usedText Token，总容量 $maxText Token。';
    } else {
      summary = isEstimatedPreTurn
          ? '初始静态预估约 $usedText Token，暂未识别当前模型上下文上限。'
          : '当前已使用 $usedText Token，暂未识别当前模型上下文上限。';
    }
    return Text(
      summary,
      style: TextStyle(fontSize: 12.5, height: 1.5, color: t.mutedForeground),
    );
  }

  Widget _buildCompositionBar(
    VerdorThemeTokens t,
    ContextWindowSnapshot snap,
    ContextCompositionSnapshot comp,
  ) {
    final visible = comp.nonEmptyCategories;
    return LayoutBuilder(
      builder: (_, constraints) {
        final trackWidth = constraints.maxWidth.isFinite
            ? constraints.maxWidth
            : 280.0;
        final double filledWidth;
        if (snap.hasKnownWindow) {
          final rawFill =
              (snap.effectiveUsedTokens / snap.contextWindowTokens).clamp(
                0.0,
                1.0,
              ) *
              trackWidth;
          filledWidth = snap.effectiveUsedTokens > 0
              ? math.max(6.0, rawFill).clamp(0.0, trackWidth)
              : 0.0;
        } else {
          filledWidth = visible.isNotEmpty ? trackWidth : 0.0;
        }

        final n = visible.length;
        final gap = (n > 1 && filledWidth >= (n - 1) + n * 1.5) ? 1.0 : 0.0;
        final usable = math.max(0.0, filledWidth - gap * math.max(0, n - 1));
        final widths = _computeSegmentWidths(
          visible.map((c) => c.tokens).toList(growable: false),
          usable,
        );

        return Container(
          key: const ValueKey<String>('context_composition_bar'),
          height: 8,
          width: trackWidth,
          decoration: BoxDecoration(
            color: t.secondary,
            borderRadius: BorderRadius.circular(MobileRadii.pill),
          ),
          child: filledWidth <= 0
              ? const SizedBox.shrink()
              : Align(
                  alignment: Alignment.centerLeft,
                  child: SizedBox(
                    key: const ValueKey<String>(
                      'context_composition_filled_bar',
                    ),
                    width: filledWidth,
                    height: 8,
                    child: ClipRRect(
                      borderRadius: BorderRadius.circular(MobileRadii.pill),
                      child: Row(
                        children: <Widget>[
                          for (var i = 0; i < n; i++) ...<Widget>[
                            if (i > 0 && gap > 0) SizedBox(width: gap),
                            SizedBox(
                              key: ValueKey<String>(
                                'context_bar_segment_${visible[i].category.name}',
                              ),
                              width: widths[i],
                              height: 8,
                              child: ColoredBox(
                                color: contextCategoryColor(
                                  t,
                                  visible[i].category,
                                ),
                              ),
                            ),
                          ],
                        ],
                      ),
                    ),
                  ),
                ),
        );
      },
    );
  }

  Widget _buildLegacyProgressBar(
    VerdorThemeTokens t,
    ContextWindowSnapshot snap,
  ) {
    final ratio = snap.ratio ?? 0.0;
    final pct = snap.percent ?? 0;
    return LayoutBuilder(
      builder: (_, constraints) {
        final trackWidth = constraints.maxWidth.isFinite
            ? constraints.maxWidth
            : 280.0;
        final filledWidth = snap.effectiveUsedTokens > 0
            ? math.max(6.0, ratio * trackWidth).clamp(0.0, trackWidth)
            : 0.0;
        return Container(
          key: const ValueKey<String>('context_legacy_bar'),
          height: 6,
          width: trackWidth,
          decoration: BoxDecoration(
            color: t.secondary,
            borderRadius: BorderRadius.circular(MobileRadii.pill),
          ),
          child: filledWidth <= 0
              ? const SizedBox.shrink()
              : Align(
                  alignment: Alignment.centerLeft,
                  child: Container(
                    width: filledWidth,
                    height: 6,
                    decoration: BoxDecoration(
                      color: _percentHighlightColor(t, pct),
                      borderRadius: BorderRadius.circular(MobileRadii.pill),
                    ),
                  ),
                ),
        );
      },
    );
  }

  Widget _buildCategoryList(
    VerdorThemeTokens t,
    ContextWindowSnapshot snap,
    ContextCompositionSnapshot comp,
  ) {
    final visible = comp.nonEmptyCategories;
    final denominator = snap.effectiveUsedTokens > 0
        ? snap.effectiveUsedTokens
        : comp.effectiveTotalTokens;

    return Column(
      mainAxisSize: MainAxisSize.min,
      children: <Widget>[
        for (final cat in visible)
          _buildCategorySection(t, comp, cat, denominator),
      ],
    );
  }

  Widget _buildCategorySection(
    VerdorThemeTokens t,
    ContextCompositionSnapshot comp,
    ContextCategoryBreakdown cat,
    int denominator,
  ) {
    final catColor = contextCategoryColor(t, cat.category);
    final sharePct = (comp.shareOf(cat, denominatorTokens: denominator) * 100)
        .round();
    final metaTag = _formatCategoryMetaTag(cat);
    final expanded = _expandedCategory == cat.category && cat.hasSubItems;
    final tokenLabel =
        '${cat.estimated ? '~' : ''}${formatContextTokenCount(cat.tokens)}';

    return Column(
      mainAxisSize: MainAxisSize.min,
      children: <Widget>[
        GestureDetector(
          key: ValueKey<String>('context_category_row_${cat.category.name}'),
          behavior: HitTestBehavior.opaque,
          onTap: cat.hasSubItems ? () => _toggleCategory(cat.category) : null,
          child: Padding(
            padding: const EdgeInsets.symmetric(vertical: 5),
            child: Row(
              children: <Widget>[
                Container(
                  width: 8,
                  height: 8,
                  decoration: BoxDecoration(
                    color: catColor,
                    shape: BoxShape.circle,
                  ),
                ),
                const SizedBox(width: 8),
                Expanded(
                  child: Row(
                    children: <Widget>[
                      Flexible(
                        child: Text(
                          contextCategoryLabel(cat.category),
                          overflow: TextOverflow.ellipsis,
                          style: TextStyle(
                            fontSize: 13,
                            fontWeight: FontWeight.w500,
                            color: t.foreground,
                          ),
                        ),
                      ),
                      if (metaTag.isNotEmpty) ...<Widget>[
                        const SizedBox(width: 6),
                        Flexible(
                          child: Text(
                            metaTag,
                            overflow: TextOverflow.ellipsis,
                            style: TextStyle(
                              fontSize: 11,
                              color: t.mutedForeground,
                            ),
                          ),
                        ),
                      ],
                    ],
                  ),
                ),
                const SizedBox(width: 8),
                Text(
                  tokenLabel,
                  style: TextStyle(
                    fontSize: 12,
                    fontFamily: 'monospace',
                    fontWeight: FontWeight.w600,
                    color: t.foreground,
                  ),
                ),
                const SizedBox(width: 6),
                SizedBox(
                  width: 32,
                  child: Text(
                    '$sharePct%',
                    textAlign: TextAlign.right,
                    style: TextStyle(
                      fontSize: 11.5,
                      fontFamily: 'monospace',
                      color: t.mutedForeground,
                    ),
                  ),
                ),
                SizedBox(
                  width: 18,
                  child: cat.hasSubItems
                      ? Align(
                          alignment: Alignment.centerRight,
                          child: VerdorIcon(
                            expanded
                                ? VerdorIconKind.chevronUp
                                : VerdorIconKind.chevronDown,
                            size: 12,
                            color: t.mutedForeground,
                          ),
                        )
                      : const SizedBox.shrink(),
                ),
              ],
            ),
          ),
        ),
        if (expanded)
          Container(
            key: ValueKey<String>(
              'context_category_detail_${cat.category.name}',
            ),
            margin: const EdgeInsets.only(left: 3, bottom: 6),
            padding: const EdgeInsets.fromLTRB(12, 4, 2, 4),
            decoration: BoxDecoration(
              border: Border(
                left: BorderSide(
                  color: catColor.withValues(alpha: 0.42),
                  width: 2,
                ),
              ),
            ),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: <Widget>[
                for (final sub in cat.subItems)
                  Padding(
                    padding: const EdgeInsets.symmetric(vertical: 3),
                    child: Row(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: <Widget>[
                        Expanded(
                          child: Text(
                            formatContextSubItemTitle(sub),
                            maxLines: 2,
                            overflow: TextOverflow.ellipsis,
                            style: TextStyle(
                              fontSize: 12,
                              height: 1.4,
                              color: t.mutedForeground,
                            ),
                          ),
                        ),
                        const SizedBox(width: 10),
                        Text(
                          formatContextTokenCount(sub.tokens),
                          style: TextStyle(
                            fontSize: 11.5,
                            fontFamily: 'monospace',
                            color: t.mutedForeground,
                          ),
                        ),
                      ],
                    ),
                  ),
              ],
            ),
          ),
      ],
    );
  }

  Widget _buildModeFootnote(
    VerdorThemeTokens t,
    ContextCompositionSnapshot comp,
  ) {
    final String note = switch (comp.mode) {
      ContextBreakdownMode.estimatedOnly => '尚未开始对话轮次，以上为初始配置的预估占用分布。',
      ContextBreakdownMode.transparentCalibrated => '各分类明细已按当前上下文总量校准对齐。',
      ContextBreakdownMode.scaledToTotal => '各分类明细已按当前实测总量等比例校准对齐。',
      ContextBreakdownMode.hybridAnchored || ContextBreakdownMode.unspecified =>
        '各分类按内容估算并对齐实测总量；「引擎内置及其他」含底层内置提示、图片及估算差额。',
    };
    return Text(
      note,
      style: TextStyle(fontSize: 11, height: 1.45, color: t.mutedForeground),
    );
  }

  Widget _buildTransmissionRow(
    VerdorThemeTokens t,
    ContextWindowSnapshot snap,
  ) {
    final parts = <String>[
      if (snap.inputTokens > 0)
        '输入 ${formatContextTokenCount(snap.inputTokens)}',
      if (snap.cacheReadTokens > 0)
        '缓存命中 ${formatContextTokenCount(snap.cacheReadTokens)}',
      if (snap.outputTokens > 0)
        '输出 ${formatContextTokenCount(snap.outputTokens)}',
      if (snap.thoughtTokens > 0)
        '思考 ${formatContextTokenCount(snap.thoughtTokens)}',
    ];
    return Text(
      parts.join(' · '),
      style: TextStyle(
        fontSize: 11.5,
        fontFamily: 'monospace',
        height: 1.45,
        color: t.mutedForeground,
      ),
    );
  }
}

bool _hasTransmissionMetrics(ContextWindowSnapshot snap) =>
    snap.inputTokens > 0 ||
    snap.outputTokens > 0 ||
    snap.thoughtTokens > 0 ||
    snap.cacheReadTokens > 0;

Color _percentHighlightColor(VerdorThemeTokens t, int percent) {
  if (percent >= 92) {
    return t.destructive;
  }
  if (percent >= 80) {
    return t.amber;
  }
  return t.emphasis;
}

String _formatCategoryMetaTag(ContextCategoryBreakdown cat) {
  final parts = <String>[];
  if (cat.itemCount > 0) {
    parts.add('${cat.itemCount} 项');
  }
  if (cat.category == ContextCategory.skills && cat.activeCount > 0) {
    parts.add('已读 ${cat.activeCount}');
  } else if (cat.isLazyTools && cat.activeCount > 0) {
    parts.add('已用 ${cat.activeCount}');
  }
  if (cat.isLazyTools) {
    parts.add('按需');
  }
  return parts.join(' · ');
}

String _withCountSuffix(
  String base, {
  required int itemCount,
  required int activeCount,
  required String activeVerb,
}) {
  if (itemCount <= 0 && activeCount <= 0) {
    return base;
  }
  final parts = <String>[
    if (itemCount > 0) '$itemCount 项',
    if (activeCount > 0) '$activeVerb $activeCount',
  ];
  return '$base（${parts.join(' · ')}）';
}

String _withCallCount(String base, int itemCount) {
  if (itemCount <= 0) {
    return base;
  }
  return '$base（$itemCount 次）';
}

List<double> _computeSegmentWidths(List<int> tokenCounts, double usableWidth) {
  if (tokenCounts.isEmpty || usableWidth <= 0) {
    return List<double>.filled(tokenCounts.length, 0.0, growable: false);
  }
  var total = 0;
  for (final count in tokenCounts) {
    if (count > 0) {
      total += count;
    }
  }
  if (total <= 0) {
    return List<double>.filled(tokenCounts.length, 0.0, growable: false);
  }
  final minWidth = usableWidth >= tokenCounts.length * 3.0 ? 2.0 : 0.0;
  final raw = <double>[
    for (final count in tokenCounts)
      count > 0 ? math.max(minWidth, usableWidth * (count / total)) : 0.0,
  ];
  var sum = 0.0;
  for (final w in raw) {
    sum += w;
  }
  if (sum <= usableWidth || sum <= 0) {
    return raw;
  }
  final scale = usableWidth / sum;
  return <double>[for (final w in raw) w * scale];
}
