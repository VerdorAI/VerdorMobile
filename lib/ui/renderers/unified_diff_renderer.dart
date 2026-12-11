/// 移动端单栏 Unified Diff 渲染器（纯 `widgets.dart`，跨三端 100% 一致）。
///
/// 依据 `design/0018`：在手机窄屏下放弃双栏并排 Diff，提供高呼吸感单栏对比与横向文件快切胶囊。
library;

import 'package:flutter/widgets.dart';
import 'package:verdor_mobile/domain/sdui/sdui_models.dart';
import 'package:verdor_mobile/ui/theme/native_tokens.dart';

/// 移动端单栏文件变更对比视图。
class UnifiedDiffRenderer extends StatefulWidget {
  /// 构造单栏 Diff 渲染器。
  const UnifiedDiffRenderer({
    super.key,
    required this.tokens,
    required this.files,
  });

  /// 当前主题令牌。
  final NativeTokens tokens;

  /// 待浏览的变更文件列表。
  final List<DiffFileModel> files;

  @override
  State<UnifiedDiffRenderer> createState() => _UnifiedDiffRendererState();
}

class _UnifiedDiffRendererState extends State<UnifiedDiffRenderer> {
  int _selectedIndex = 0;

  @override
  Widget build(BuildContext context) {
    final t = widget.tokens;
    if (widget.files.isEmpty) {
      return Center(
        child: Text(
          '当前工作区没有未提交变更',
          style: TextStyle(fontSize: 14, color: t.textSecondary),
        ),
      );
    }

    final current = widget.files[_selectedIndex.clamp(0, widget.files.length - 1)];

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: <Widget>[
        SingleChildScrollView(
          scrollDirection: Axis.horizontal,
          child: Row(
            children: List<Widget>.generate(widget.files.length, (index) {
              final f = widget.files[index];
              final selected = index == _selectedIndex;
              return GestureDetector(
                onTap: () => setState(() => _selectedIndex = index),
                child: Container(
                  margin: const EdgeInsets.only(right: 8),
                  padding: const EdgeInsets.symmetric(
                    horizontal: 11,
                    vertical: 8,
                  ),
                  decoration: BoxDecoration(
                    color: selected ? t.primaryActionBg : t.surface,
                    borderRadius: BorderRadius.circular(12),
                  ),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: <Widget>[
                      Text(
                        f.fileName,
                        style: TextStyle(
                          fontSize: 12,
                          fontFamily: 'monospace',
                          fontWeight: FontWeight.w600,
                          color: selected ? t.primaryActionFg : t.textPrimary,
                        ),
                      ),
                      Text(
                        '+${f.additions} -${f.deletions}',
                        style: TextStyle(
                          fontSize: 11.5,
                          fontFamily: 'monospace',
                          color: (selected ? t.primaryActionFg : t.textSecondary)
                              .withValues(alpha: 0.8),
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
            color: t.codeBg,
            borderRadius: BorderRadius.circular(16),
          ),
          clipBehavior: Clip.antiAlias,
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: <Widget>[
              Container(
                padding: const EdgeInsets.symmetric(
                  horizontal: 12,
                  vertical: 8,
                ),
                decoration: BoxDecoration(
                  border: Border(bottom: BorderSide(color: t.hairline)),
                ),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: <Widget>[
                    Expanded(
                      child: Text(
                        current.relativePath,
                        overflow: TextOverflow.ellipsis,
                        style: TextStyle(
                          fontSize: 12,
                          fontFamily: 'monospace',
                          color: t.textSecondary,
                        ),
                      ),
                    ),
                    Text(
                      '+${current.additions} -${current.deletions}',
                      style: TextStyle(
                        fontSize: 12,
                        fontFamily: 'monospace',
                        color: t.textSecondary,
                      ),
                    ),
                  ],
                ),
              ),
              Padding(
                padding: const EdgeInsets.symmetric(vertical: 6),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: current.lines.map((line) {
                    final (bg, fg, sym) = switch (line.kind) {
                      DiffLineKind.added => (t.diffAddBg, t.diffAddText, '+'),
                      DiffLineKind.removed => (t.diffDelBg, t.diffDelText, '-'),
                      DiffLineKind.context => (
                        const Color(0x00000000),
                        t.textPrimary,
                        ' ',
                      ),
                    };
                    return Container(
                      width: double.infinity,
                      color: bg,
                      padding: const EdgeInsets.symmetric(
                        horizontal: 12,
                        vertical: 2,
                      ),
                      child: Row(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: <Widget>[
                          SizedBox(
                            width: 24,
                            child: Text(
                              '${line.lineNumber}',
                              textAlign: TextAlign.right,
                              style: TextStyle(
                                fontSize: 12,
                                fontFamily: 'monospace',
                                color: t.textTertiary,
                              ),
                            ),
                          ),
                          const SizedBox(width: 8),
                          SizedBox(
                            width: 10,
                            child: Text(
                              sym,
                              style: TextStyle(
                                fontSize: 12,
                                fontFamily: 'monospace',
                                color: fg,
                              ),
                            ),
                          ),
                          Expanded(
                            child: Text(
                              line.content,
                              style: TextStyle(
                                fontSize: 12,
                                height: 1.55,
                                fontFamily: 'monospace',
                                color: fg,
                              ),
                            ),
                          ),
                        ],
                      ),
                    );
                  }).toList(growable: false),
                ),
              ),
            ],
          ),
        ),
      ],
    );
  }
}
