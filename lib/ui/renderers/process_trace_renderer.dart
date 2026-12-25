/// 语义时间线左轨折叠过程组件（纯 `widgets.dart`，对齐 `design/0018`、`design/0052` 与 `design/0083`）。
///
/// 采用无厚重卡片的 `2px` 垂直语义左轨承接思考与工具过程步骤，
/// 默认收起或按需展开，并支持附带检查点单行胶囊与增删行数微标。
library;

import 'package:flutter/widgets.dart';
import 'package:verdor_mobile/ui/icons/verdor_icons.dart';
import 'package:verdor_mobile/ui/theme/paper_ink_tokens.dart';

/// 语义时间线左轨折叠摘要组件。
class ProcessTraceRenderer extends StatefulWidget {
  /// 构造过程轨渲染器。
  const ProcessTraceRenderer({
    super.key,
    required this.tokens,
    required this.summary,
    required this.steps,
    this.initiallyExpanded = false,
    this.diffAdditions = 0,
    this.diffDeletions = 0,
    this.checkpointLabel,
    this.checkpointHash,
    this.onTapCheckpoint,
  });

  /// 当前主题令牌。
  final PaperInkTokens tokens;

  /// 折叠态单行摘要（如「过程步骤 · 3 项」）。
  final String summary;

  /// 展开后的步骤明细列表。
  final List<String> steps;

  /// 初始是否展开。
  final bool initiallyExpanded;

  /// 可选改动新增行数。
  final int diffAdditions;

  /// 可选改动删除行数。
  final int diffDeletions;

  /// 可选检查点摘要文案。
  final String? checkpointLabel;

  /// 可选检查点短哈希。
  final String? checkpointHash;

  /// 点击检查点胶囊时的回调。
  final VoidCallback? onTapCheckpoint;

  @override
  State<ProcessTraceRenderer> createState() => _ProcessTraceRendererState();
}

// ==============================
// 私有过程轨展开状态与节点构建
// ==============================

class _ProcessTraceRendererState extends State<ProcessTraceRenderer> {
  late bool _expanded;

  @override
  void initState() {
    super.initState();
    _expanded = widget.initiallyExpanded;
  }

  @override
  Widget build(BuildContext context) {
    final t = widget.tokens;
    final hasDiff = widget.diffAdditions > 0 || widget.diffDeletions > 0;

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: <Widget>[
        GestureDetector(
          behavior: HitTestBehavior.opaque,
          onTap: () => setState(() => _expanded = !_expanded),
          child: Padding(
            padding: const EdgeInsets.symmetric(vertical: 4),
            child: Row(
              mainAxisSize: MainAxisSize.min,
              children: <Widget>[
                Container(
                  width: 7,
                  height: 7,
                  decoration: BoxDecoration(
                    shape: BoxShape.circle,
                    border: Border.all(color: t.primary, width: 1.6),
                  ),
                ),
                const SizedBox(width: 8),
                Text(
                  widget.summary,
                  style: TextStyle(
                    fontSize: 12.5,
                    color: t.foreground,
                    fontWeight: FontWeight.w500,
                  ),
                ),
                if (hasDiff) ...<Widget>[
                  const SizedBox(width: 6),
                  Text(
                    '+${widget.diffAdditions}',
                    style: TextStyle(
                      fontSize: 11.5,
                      fontFamily: 'monospace',
                      fontWeight: FontWeight.w600,
                      color: t.diffAddFg,
                    ),
                  ),
                  const SizedBox(width: 3),
                  Text(
                    '-${widget.diffDeletions}',
                    style: TextStyle(
                      fontSize: 11.5,
                      fontFamily: 'monospace',
                      fontWeight: FontWeight.w600,
                      color: t.diffDelFg,
                    ),
                  ),
                ],
                const SizedBox(width: 4),
                VerdorIcon(
                  _expanded
                      ? VerdorIconKind.chevronDown
                      : VerdorIconKind.chevronRight,
                  size: 13,
                  color: t.mutedForeground,
                ),
              ],
            ),
          ),
        ),
        if (_expanded)
          Container(
            margin: const EdgeInsets.only(left: 3, top: 4, bottom: 4),
            padding: const EdgeInsets.only(left: 12, top: 2, bottom: 2),
            decoration: BoxDecoration(
              border: Border(
                left: BorderSide(color: t.border, width: 1.8),
              ),
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: widget.steps
                  .map(
                    (step) => Padding(
                      padding: const EdgeInsets.symmetric(vertical: 3),
                      child: Text(
                        step,
                        style: TextStyle(
                          fontSize: 12,
                          height: 1.45,
                          color: t.mutedForeground,
                        ),
                      ),
                    ),
                  )
                  .toList(growable: false),
            ),
          ),
        if (widget.checkpointLabel != null &&
            widget.checkpointLabel!.isNotEmpty)
          Padding(
            padding: const EdgeInsets.only(top: 6),
            child: GestureDetector(
              onTap: widget.onTapCheckpoint,
              child: Container(
                padding: const EdgeInsets.symmetric(
                  horizontal: 10,
                  vertical: 6,
                ),
                decoration: BoxDecoration(
                  color: t.sidebar,
                  borderRadius: BorderRadius.circular(MobileRadii.ctrl),
                  border: Border.all(color: t.border),
                ),
                child: Row(
                  children: <Widget>[
                    VerdorIcon(
                      VerdorIconKind.gitCommit,
                      size: 13.5,
                      color: t.primary,
                    ),
                    const SizedBox(width: 6),
                    Expanded(
                      child: Text(
                        widget.checkpointLabel!,
                        overflow: TextOverflow.ellipsis,
                        style: TextStyle(
                          fontSize: 12,
                          fontWeight: FontWeight.w500,
                          color: t.foreground,
                        ),
                      ),
                    ),
                    if (widget.checkpointHash != null &&
                        widget.checkpointHash!.isNotEmpty)
                      Text(
                        widget.checkpointHash!,
                        style: TextStyle(
                          fontSize: 11,
                          fontFamily: 'monospace',
                          color: t.mutedForeground,
                        ),
                      ),
                  ],
                ),
              ),
            ),
          ),
      ],
    );
  }
}
