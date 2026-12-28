/// 移动端全屏工作区单栏 Unified Diff 渲染器（纯 `widgets.dart`，跨三端 100% 一致）。
///
/// 依据 `design/0018` 与 `design/0083`：采用双配色四态语义令牌、文件横向切换胶囊、
/// 固定完成绿已审阅微标、可选自动换行切换以及「定位对话检查点 / 标记已审阅」底栏动作。
library;

import 'package:flutter/widgets.dart';
import 'package:verdor_mobile/domain/sdui/sdui_models.dart';
import 'package:verdor_mobile/ui/icons/verdor_icons.dart';
import 'package:verdor_mobile/ui/theme/paper_ink_tokens.dart';

/// 移动端单栏文件变更对比视图。
class UnifiedDiffRenderer extends StatefulWidget {
  /// 构造单栏 Diff 渲染器。
  const UnifiedDiffRenderer({
    super.key,
    required this.tokens,
    required this.files,
    this.initialFilePath,
    this.isFileReviewed,
    this.onToggleReviewed,
    this.onLocateCheckpoint,
  });

  /// 当前主题令牌。
  final PaperInkTokens tokens;

  /// 待浏览的变更文件列表。
  final List<DiffFileModel> files;

  /// 外部跳转指定的初始选中文件相对路径。
  final String? initialFilePath;

  /// 查询指定文件是否已审阅的回调。
  final bool Function(DiffFileModel file)? isFileReviewed;

  /// 切换当前文件已审阅状态的回调。
  final ValueChanged<DiffFileModel>? onToggleReviewed;

  /// 点击「定位对话检查点」时的回调。
  final ValueChanged<DiffFileModel>? onLocateCheckpoint;

  @override
  State<UnifiedDiffRenderer> createState() => _UnifiedDiffRendererState();
}

// ==============================
// 私有单栏 Diff 状态与行构建实现
// ==============================

class _UnifiedDiffRendererState extends State<UnifiedDiffRenderer> {
  int _selectedIndex = 0;
  bool _softWrap = false;

  @override
  void initState() {
    super.initState();
    _syncInitialSelection();
  }

  @override
  void didUpdateWidget(covariant UnifiedDiffRenderer oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (widget.initialFilePath != oldWidget.initialFilePath &&
        widget.initialFilePath != null) {
      _syncInitialSelection();
    }
  }

  void _syncInitialSelection() {
    final target = widget.initialFilePath;
    if (target == null || target.isEmpty) {
      return;
    }
    final idx = widget.files.indexWhere(
      (f) => f.relativePath == target || f.fileName == target,
    );
    if (idx >= 0) {
      _selectedIndex = idx;
    }
  }

  @override
  Widget build(BuildContext context) {
    final t = widget.tokens;
    if (widget.files.isEmpty) {
      return Padding(
        padding: const EdgeInsets.symmetric(vertical: 36),
        child: Center(
          child: Text(
            '当前工作区没有未提交变更',
            style: TextStyle(fontSize: 13.5, color: t.mutedForeground),
          ),
        ),
      );
    }

    final safeIndex = _selectedIndex.clamp(0, widget.files.length - 1);
    final current = widget.files[safeIndex];
    final currentReviewed = widget.isFileReviewed?.call(current) ?? false;
    final totalAdd = widget.files.fold<int>(0, (s, f) => s + f.additions);
    final totalDel = widget.files.fold<int>(0, (s, f) => s + f.deletions);
    final reviewedCount = widget.files
        .where((f) => widget.isFileReviewed?.call(f) ?? false)
        .length;

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: <Widget>[
        Container(
          padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 9),
          decoration: BoxDecoration(
            color: t.sidebar,
            borderRadius: BorderRadius.circular(MobileRadii.ctrl),
          ),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: <Widget>[
              Text.rich(
                TextSpan(
                  style: TextStyle(fontSize: 12, color: t.mutedForeground),
                  children: <InlineSpan>[
                    TextSpan(text: '共 ${widget.files.length} 个文件改动 · '),
                    TextSpan(
                      text: '+$totalAdd ',
                      style: TextStyle(
                        fontFamily: 'monospace',
                        fontWeight: FontWeight.w700,
                        color: t.diffAddFg,
                      ),
                    ),
                    TextSpan(
                      text: '-$totalDel',
                      style: TextStyle(
                        fontFamily: 'monospace',
                        fontWeight: FontWeight.w700,
                        color: t.diffDelFg,
                      ),
                    ),
                  ],
                ),
              ),
              Text(
                '已审阅 $reviewedCount/${widget.files.length}',
                style: TextStyle(fontSize: 11.5, color: t.mutedForeground),
              ),
            ],
          ),
        ),
        const SizedBox(height: 10),
        SingleChildScrollView(
          scrollDirection: Axis.horizontal,
          child: Row(
            children: List<Widget>.generate(widget.files.length, (index) {
              final f = widget.files[index];
              final selected = index == safeIndex;
              final rev = widget.isFileReviewed?.call(f) ?? false;
              return GestureDetector(
                onTap: () => setState(() => _selectedIndex = index),
                child: Container(
                  margin: const EdgeInsets.only(right: 8),
                  padding: const EdgeInsets.symmetric(
                    horizontal: 10,
                    vertical: 6,
                  ),
                  decoration: BoxDecoration(
                    color: selected ? t.emphasisSoft : t.secondary,
                    borderRadius: BorderRadius.circular(MobileRadii.pill),
                    border: Border.all(
                      color: selected ? t.emphasis : const Color(0x00000000),
                    ),
                  ),
                  child: Row(
                    mainAxisSize: MainAxisSize.min,
                    children: <Widget>[
                      if (rev)
                        Padding(
                          padding: const EdgeInsets.only(right: 4),
                          child: VerdorIcon(
                            VerdorIconKind.check,
                            size: 12,
                            color: t.done,
                          ),
                        ),
                      Text(
                        f.fileName,
                        style: TextStyle(
                          fontSize: 12,
                          fontFamily: 'monospace',
                          fontWeight: selected
                              ? FontWeight.w700
                              : FontWeight.w500,
                          color: selected ? t.emphasis : t.foreground,
                        ),
                      ),
                      const SizedBox(width: 5),
                      Text(
                        '+${f.additions}',
                        style: TextStyle(
                          fontSize: 11,
                          fontFamily: 'monospace',
                          color: t.diffAddFg,
                        ),
                      ),
                      const SizedBox(width: 3),
                      Text(
                        '-${f.deletions}',
                        style: TextStyle(
                          fontSize: 11,
                          fontFamily: 'monospace',
                          color: t.diffDelFg,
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
        Container(
          width: double.infinity,
          decoration: BoxDecoration(
            color: t.card,
            borderRadius: BorderRadius.circular(MobileRadii.card),
            border: Border.all(color: t.border),
          ),
          clipBehavior: Clip.antiAlias,
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: <Widget>[
              Container(
                color: t.sidebar,
                padding: const EdgeInsets.symmetric(
                  horizontal: 12,
                  vertical: 8,
                ),
                child: Row(
                  children: <Widget>[
                    Expanded(
                      child: Text(
                        current.relativePath,
                        overflow: TextOverflow.ellipsis,
                        style: TextStyle(
                          fontSize: 11.5,
                          fontFamily: 'monospace',
                          color: t.foreground,
                        ),
                      ),
                    ),
                    GestureDetector(
                      onTap: () => setState(() => _softWrap = !_softWrap),
                      child: Container(
                        margin: const EdgeInsets.only(right: 6),
                        padding: const EdgeInsets.symmetric(
                          horizontal: 7,
                          vertical: 2,
                        ),
                        decoration: BoxDecoration(
                          color: _softWrap ? t.emphasisSoft : t.secondary,
                          borderRadius: BorderRadius.circular(
                            MobileRadii.micro,
                          ),
                        ),
                        child: Text(
                          _softWrap ? '已换行' : '换行',
                          style: TextStyle(
                            fontSize: 10.5,
                            color: _softWrap ? t.emphasis : t.mutedForeground,
                          ),
                        ),
                      ),
                    ),
                    Container(
                      padding: const EdgeInsets.symmetric(
                        horizontal: 7,
                        vertical: 2,
                      ),
                      decoration: BoxDecoration(
                        color: currentReviewed ? t.doneSoft : t.lapisSoft,
                        borderRadius: BorderRadius.circular(MobileRadii.micro),
                      ),
                      child: Text(
                        currentReviewed ? '已审阅' : '待审阅',
                        style: TextStyle(
                          fontSize: 10.5,
                          fontWeight: FontWeight.w600,
                          color: currentReviewed ? t.done : t.lapis,
                        ),
                      ),
                    ),
                  ],
                ),
              ),
              if (current.lines.isEmpty)
                Padding(
                  padding: const EdgeInsets.all(14),
                  child: Text(
                    '二进制文件或无文本差异内容',
                    style: TextStyle(fontSize: 12, color: t.mutedForeground),
                  ),
                )
              else if (_softWrap)
                _buildDiffLines(t, current, wrap: true)
              else
                SingleChildScrollView(
                  scrollDirection: Axis.horizontal,
                  child: ConstrainedBox(
                    constraints: const BoxConstraints(minWidth: 360),
                    child: _buildDiffLines(t, current, wrap: false),
                  ),
                ),
            ],
          ),
        ),
        if (widget.onLocateCheckpoint != null ||
            widget.onToggleReviewed != null) ...<Widget>[
          const SizedBox(height: 10),
          Row(
            children: <Widget>[
              if (widget.onLocateCheckpoint != null)
                Expanded(
                  child: GestureDetector(
                    onTap: () => widget.onLocateCheckpoint!(current),
                    child: Container(
                      height: 36,
                      alignment: Alignment.center,
                      decoration: BoxDecoration(
                        color: t.secondary,
                        borderRadius: BorderRadius.circular(MobileRadii.ctrl),
                      ),
                      child: Row(
                        mainAxisSize: MainAxisSize.min,
                        children: <Widget>[
                          VerdorIcon(
                            VerdorIconKind.gitCommit,
                            size: 14,
                            color: t.foreground,
                          ),
                          const SizedBox(width: 6),
                          Text(
                            '定位对话检查点',
                            style: TextStyle(
                              fontSize: 12,
                              fontWeight: FontWeight.w500,
                              color: t.foreground,
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),
                ),
              if (widget.onLocateCheckpoint != null &&
                  widget.onToggleReviewed != null)
                const SizedBox(width: 8),
              if (widget.onToggleReviewed != null)
                Expanded(
                  child: GestureDetector(
                    onTap: () => widget.onToggleReviewed!(current),
                    child: Container(
                      height: 36,
                      alignment: Alignment.center,
                      decoration: BoxDecoration(
                        color: currentReviewed ? t.doneSoft : t.primary,
                        borderRadius: BorderRadius.circular(MobileRadii.ctrl),
                      ),
                      child: Row(
                        mainAxisSize: MainAxisSize.min,
                        children: <Widget>[
                          VerdorIcon(
                            VerdorIconKind.check,
                            size: 14,
                            color: currentReviewed
                                ? t.done
                                : t.primaryForeground,
                          ),
                          const SizedBox(width: 6),
                          Text(
                            currentReviewed ? '取消已审阅' : '标记已审阅',
                            style: TextStyle(
                              fontSize: 12,
                              fontWeight: FontWeight.w600,
                              color: currentReviewed
                                  ? t.done
                                  : t.primaryForeground,
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),
                ),
            ],
          ),
        ],
      ],
    );
  }

  Widget _buildDiffLines(
    PaperInkTokens t,
    DiffFileModel file, {
    required bool wrap,
  }) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 6),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: file.lines
            .map((line) {
              final (bg, fg, sym) = switch (line.kind) {
                DiffLineKind.added => (t.diffAddBg, t.diffAddFg, '+'),
                DiffLineKind.removed => (t.diffDelBg, t.diffDelFg, '-'),
                DiffLineKind.context => (
                  const Color(0x00000000),
                  t.foreground,
                  ' ',
                ),
              };
              final codeText = Text(
                line.content,
                softWrap: wrap,
                style: TextStyle(
                  fontSize: 11.5,
                  height: 1.55,
                  fontFamily: 'monospace',
                  color: fg,
                ),
              );
              return Container(
                color: bg,
                padding: const EdgeInsets.symmetric(
                  horizontal: 10,
                  vertical: 2,
                ),
                child: Row(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  mainAxisSize: wrap ? MainAxisSize.max : MainAxisSize.min,
                  children: <Widget>[
                    SizedBox(
                      width: 26,
                      child: Text(
                        '${line.lineNumber}',
                        textAlign: TextAlign.right,
                        style: TextStyle(
                          fontSize: 11,
                          fontFamily: 'monospace',
                          color: t.mutedForeground.withValues(alpha: 0.7),
                        ),
                      ),
                    ),
                    const SizedBox(width: 8),
                    SizedBox(
                      width: 10,
                      child: Text(
                        sym,
                        style: TextStyle(
                          fontSize: 11.5,
                          fontFamily: 'monospace',
                          color: fg,
                        ),
                      ),
                    ),
                    if (wrap) Expanded(child: codeText) else codeText,
                  ],
                ),
              );
            })
            .toList(growable: false),
      ),
    );
  }
}
