/// 跨端统一流式 Markdown 与代码块渲染器（纯 `widgets.dart`，零 WebView）。
///
/// 依据 `design/0018`、`design/0023` 与 `design/0083`：
/// - 正文无气泡直接流淌于主画布，支持层级标题、列表、加粗、副色（朱批 / 竹黄）文件芯片与独立行内代码色（`design/0083`）；
/// - 围栏代码块采用 [MobileRadii.card] 圆角与「复制 / 已复制」即时剪贴板反馈；
/// - 表格支持移动端流畅横向滚动，杜绝窄屏挤压错乱。
library;

import 'package:flutter/services.dart';
import 'package:flutter/widgets.dart';
import 'package:verdor_mobile/domain/timeline/quick_shell_models.dart';
import 'package:verdor_mobile/ui/icons/verdor_icons.dart';
import 'package:verdor_mobile/ui/theme/paper_ink_tokens.dart';

/// 无气泡流式 Markdown 内容渲染组件。
class MarkdownRenderer extends StatelessWidget {
  /// 构造 Markdown 渲染器。
  const MarkdownRenderer({
    super.key,
    required this.tokens,
    required this.markdown,
    this.onTapFileChip,
    this.isStreaming = false,
    this.canRunShellCodeBlock = false,
    this.onRunShellCodeBlock,
  });

  /// 当前主题令牌。
  final PaperInkTokens tokens;

  /// 待渲染的 Markdown 文本。
  final String markdown;

  /// 点击行内 `@file` 或代码路径芯片时的回调（用于平推进入全屏工作区定位 Diff）。
  final ValueChanged<String>? onTapFileChip;

  /// 当前 Markdown 文本是否仍在流式增量输出中（流式期间禁止开放代码块运行按钮）。
  final bool isStreaming;

  /// 当前连接的远端节点与会话状态是否允许一键运行标准 Shell 代码块（`design/0104`）。
  final bool canRunShellCodeBlock;

  /// 点击已闭合标准 Shell 代码块「运行」按钮时的纯展示委托回调（参数依次为命令正文、语言标签、块序号）。
  final void Function(String command, String language, int blockIndex)?
  onRunShellCodeBlock;

  @override
  Widget build(BuildContext context) {
    final blocks = _parseBlocks(markdown);
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: blocks.map(_buildBlock).toList(growable: false),
    );
  }

  Widget _buildBlock(_MdBlock block) {
    final t = tokens;
    return switch (block) {
      _HeadingBlock(:final level, :final text) => Padding(
        padding: const EdgeInsets.only(top: 10, bottom: 6),
        child: Text(
          text,
          style: TextStyle(
            fontSize: level == 1 ? 18 : (level == 2 ? 16 : 15),
            fontWeight: FontWeight.w700,
            height: 1.4,
            color: t.foreground,
          ),
        ),
      ),
      _ParagraphBlock(:final text) => Padding(
        padding: const EdgeInsets.only(bottom: 10),
        child: Text.rich(
          TextSpan(children: _buildInlineSpans(text, t)),
          style: TextStyle(fontSize: 14.5, height: 1.65, color: t.foreground),
        ),
      ),
      _BulletBlock(:final items) => Padding(
        padding: const EdgeInsets.only(bottom: 10),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: items
              .map(
                (item) => Padding(
                  padding: const EdgeInsets.only(bottom: 5),
                  child: Row(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: <Widget>[
                      Padding(
                        padding: const EdgeInsets.only(top: 8, right: 8),
                        child: Container(
                          width: 4.5,
                          height: 4.5,
                          decoration: BoxDecoration(
                            color: t.mutedForeground,
                            shape: BoxShape.circle,
                          ),
                        ),
                      ),
                      Expanded(
                        child: Text.rich(
                          TextSpan(children: _buildInlineSpans(item, t)),
                          style: TextStyle(
                            fontSize: 14,
                            height: 1.6,
                            color: t.foreground,
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
              )
              .toList(growable: false),
        ),
      ),
      _CodeBlock(
        :final language,
        :final code,
        :final isFenceClosed,
        :final blockIndex,
      ) =>
        Padding(
          padding: const EdgeInsets.only(bottom: 12),
          child: _CopyableCodeBlock(
            tokens: t,
            language: language,
            code: code,
            blockIndex: blockIndex,
            canRun:
                !isStreaming &&
                isFenceClosed &&
                canRunShellCodeBlock &&
                onRunShellCodeBlock != null &&
                isQuickShellRunnableLanguage(language) &&
                code.trim().isNotEmpty,
            onRun: onRunShellCodeBlock == null
                ? null
                : () => onRunShellCodeBlock!(code, language, blockIndex),
          ),
        ),
      _TableBlock(:final headers, :final rows) => Padding(
        padding: const EdgeInsets.only(bottom: 12),
        child: SingleChildScrollView(
          scrollDirection: Axis.horizontal,
          child: Container(
            decoration: BoxDecoration(
              color: t.card,
              borderRadius: BorderRadius.circular(MobileRadii.ctrl),
              border: Border.all(color: t.border),
            ),
            padding: const EdgeInsets.all(10),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: <Widget>[
                Row(
                  children: headers
                      .map(
                        (h) => SizedBox(
                          width: 118,
                          child: Padding(
                            padding: const EdgeInsets.symmetric(
                              horizontal: 6,
                              vertical: 5,
                            ),
                            child: Text(
                              h,
                              style: TextStyle(
                                fontSize: 12,
                                fontWeight: FontWeight.w600,
                                color: t.mutedForeground,
                              ),
                            ),
                          ),
                        ),
                      )
                      .toList(growable: false),
                ),
                Container(
                  height: 1,
                  width: headers.length * 118.0,
                  color: t.border,
                ),
                ...rows.map(
                  (r) => Row(
                    children: r
                        .map(
                          (cell) => SizedBox(
                            width: 118,
                            child: Padding(
                              padding: const EdgeInsets.symmetric(
                                horizontal: 6,
                                vertical: 6,
                              ),
                              child: Text(
                                cell,
                                style: TextStyle(
                                  fontSize: 12.5,
                                  color: t.foreground,
                                ),
                              ),
                            ),
                          ),
                        )
                        .toList(growable: false),
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    };
  }

  List<InlineSpan> _buildInlineSpans(String text, PaperInkTokens t) {
    final spans = <InlineSpan>[];
    final pattern = RegExp(
      r'(`[^`]+`|\*\*[^*]+\*\*|@[A-Za-z0-9_./-]+\.[A-Za-z0-9]+)',
    );
    var cursor = 0;

    for (final match in pattern.allMatches(text)) {
      if (match.start > cursor) {
        spans.add(TextSpan(text: text.substring(cursor, match.start)));
      }
      final token = match.group(0)!;
      if (token.startsWith('@')) {
        final filePath = token.substring(1);
        spans.add(
          WidgetSpan(
            alignment: PlaceholderAlignment.middle,
            child: GestureDetector(
              onTap: onTapFileChip == null
                  ? null
                  : () => onTapFileChip!(filePath),
              child: Container(
                margin: const EdgeInsets.symmetric(horizontal: 2),
                padding: const EdgeInsets.symmetric(
                  horizontal: 6,
                  vertical: 1.5,
                ),
                decoration: BoxDecoration(
                  color: t.lapisSoft,
                  borderRadius: BorderRadius.circular(MobileRadii.micro),
                ),
                child: Row(
                  mainAxisSize: MainAxisSize.min,
                  children: <Widget>[
                    VerdorIcon(
                      VerdorIconKind.fileCode,
                      size: 11.5,
                      color: t.lapis,
                    ),
                    const SizedBox(width: 3),
                    Flexible(
                      child: Text(
                        token,
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
                        style: TextStyle(
                          fontSize: 12,
                          fontFamily: 'monospace',
                          fontWeight: FontWeight.w500,
                          color: t.lapis,
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ),
        );
      } else if (token.startsWith('`')) {
        final inner = token.substring(1, token.length - 1);
        final looksLikeFile =
            onTapFileChip != null &&
            RegExp(r'^[A-Za-z0-9_./-]+\.[A-Za-z0-9]{1,8}$').hasMatch(inner);
        spans.add(
          WidgetSpan(
            alignment: PlaceholderAlignment.middle,
            child: GestureDetector(
              onTap: looksLikeFile ? () => onTapFileChip!(inner) : null,
              child: Container(
                margin: const EdgeInsets.symmetric(horizontal: 2),
                padding: const EdgeInsets.symmetric(
                  horizontal: 6,
                  vertical: 1.5,
                ),
                decoration: BoxDecoration(
                  color: looksLikeFile ? t.lapisSoft : t.inlineCodeBg,
                  borderRadius: BorderRadius.circular(MobileRadii.micro),
                ),
                child: Text(
                  inner,
                  style: TextStyle(
                    fontSize: 12.5,
                    fontFamily: 'monospace',
                    color: looksLikeFile ? t.lapis : t.inlineCodeFg,
                  ),
                ),
              ),
            ),
          ),
        );
      } else if (token.startsWith('**')) {
        spans.add(
          TextSpan(
            text: token.substring(2, token.length - 2),
            style: const TextStyle(fontWeight: FontWeight.w700),
          ),
        );
      }
      cursor = match.end;
    }

    if (cursor < text.length) {
      spans.add(TextSpan(text: text.substring(cursor)));
    }
    return spans;
  }

  static List<_MdBlock> _parseBlocks(String raw) {
    final lines = raw.split('\n');
    final blocks = <_MdBlock>[];
    var i = 0;
    var fenceIndex = 0;

    while (i < lines.length) {
      final line = lines[i];
      final trimmed = line.trim();
      if (trimmed.isEmpty) {
        i++;
        continue;
      }

      if (trimmed.startsWith('```')) {
        final lang = trimmed.substring(3).trim();
        final codeBuf = StringBuffer();
        i++;
        while (i < lines.length && !lines[i].trim().startsWith('```')) {
          if (codeBuf.isNotEmpty) {
            codeBuf.writeln();
          }
          codeBuf.write(lines[i]);
          i++;
        }
        final isFenceClosed = i < lines.length;
        if (isFenceClosed) {
          i++;
        }
        blocks.add(
          _CodeBlock(
            language: lang.isEmpty ? 'code' : lang,
            code: codeBuf.toString(),
            isFenceClosed: isFenceClosed,
            blockIndex: fenceIndex++,
          ),
        );
        continue;
      }

      if (trimmed.startsWith('#')) {
        final match = RegExp(r'^(#{1,3})\s+(.*)$').firstMatch(trimmed);
        if (match != null) {
          blocks.add(
            _HeadingBlock(
              level: match.group(1)!.length,
              text: match.group(2)!.trim(),
            ),
          );
          i++;
          continue;
        }
      }

      if (trimmed.startsWith('- ') || trimmed.startsWith('* ')) {
        final items = <String>[];
        while (i < lines.length) {
          final cur = lines[i].trim();
          if (cur.startsWith('- ') || cur.startsWith('* ')) {
            items.add(cur.substring(2).trim());
            i++;
          } else {
            break;
          }
        }
        blocks.add(_BulletBlock(items));
        continue;
      }

      if (trimmed.startsWith('|') &&
          i + 1 < lines.length &&
          lines[i + 1].trim().contains('---')) {
        final headers = _splitTableRow(trimmed);
        i += 2;
        final rows = <List<String>>[];
        while (i < lines.length && lines[i].trim().startsWith('|')) {
          rows.add(_splitTableRow(lines[i].trim()));
          i++;
        }
        blocks.add(_TableBlock(headers: headers, rows: rows));
        continue;
      }

      final paraBuf = StringBuffer(trimmed);
      i++;
      while (i < lines.length) {
        final next = lines[i].trim();
        if (next.isEmpty ||
            next.startsWith('#') ||
            next.startsWith('```') ||
            next.startsWith('- ') ||
            next.startsWith('* ') ||
            next.startsWith('|')) {
          break;
        }
        paraBuf.write(' $next');
        i++;
      }
      blocks.add(_ParagraphBlock(paraBuf.toString()));
    }

    return blocks;
  }

  static List<String> _splitTableRow(String line) {
    final trimmed = line.replaceAll(RegExp(r'^\||\|$'), '');
    return trimmed.split('|').map((c) => c.trim()).toList(growable: false);
  }
}

// ==============================
// 私有块模型与可复制代码块组件
// ==============================

sealed class _MdBlock {
  const _MdBlock();
}

final class _HeadingBlock extends _MdBlock {
  const _HeadingBlock({required this.level, required this.text});
  final int level; // 标题层级（1~6）。
  final String text; // 去除井号后的标题正文。
}

final class _ParagraphBlock extends _MdBlock {
  const _ParagraphBlock(this.text);
  final String text; // 合并后的自然段落文本。
}

final class _BulletBlock extends _MdBlock {
  const _BulletBlock(this.items);
  final List<String> items; // 无序列表各条目纯文本列表。
}

final class _CodeBlock extends _MdBlock {
  const _CodeBlock({
    required this.language,
    required this.code,
    required this.isFenceClosed,
    required this.blockIndex,
  });
  final String language; // 围栏代码块声明语言标识。
  final String code; // 代码块原始正文。
  final bool isFenceClosed; // 是否已扫描到对应的闭合围栏（未闭合时禁止运行）。
  final int blockIndex; // 文档内围栏代码块确定性序号。
}

final class _TableBlock extends _MdBlock {
  const _TableBlock({required this.headers, required this.rows});
  final List<String> headers; // 表格表头单元格文本列表。
  final List<List<String>> rows; // 表格各数据行单元格矩阵。
}

class _CopyableCodeBlock extends StatefulWidget {
  const _CopyableCodeBlock({
    required this.tokens,
    required this.language,
    required this.code,
    required this.blockIndex,
    this.canRun = false,
    this.onRun,
  });

  final PaperInkTokens tokens; // 当前双配色四态主题令牌。
  final String language; // 顶栏展示的代码语言名。
  final String code; // 待展示与一键复制的代码正文。
  final int blockIndex; // 代码块序号（用于稳定测试键）。
  final bool canRun; // 是否允许展示「运行」动作按钮。
  final VoidCallback? onRun; // 点击「运行」按钮时的委托回调。

  @override
  State<_CopyableCodeBlock> createState() => _CopyableCodeBlockState();
}

class _CopyableCodeBlockState extends State<_CopyableCodeBlock> {
  bool _copied = false;

  Future<void> _copy() async {
    await Clipboard.setData(ClipboardData(text: widget.code));
    if (!mounted) {
      return;
    }
    setState(() => _copied = true);
    await Future<void>.delayed(const Duration(milliseconds: 1400));
    if (mounted) {
      setState(() => _copied = false);
    }
  }

  @override
  Widget build(BuildContext context) {
    final t = widget.tokens;
    return Container(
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
            padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 7),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: <Widget>[
                Text(
                  widget.language,
                  style: TextStyle(
                    fontSize: 11.5,
                    fontFamily: 'monospace',
                    color: t.mutedForeground,
                  ),
                ),
                Row(
                  mainAxisSize: MainAxisSize.min,
                  children: <Widget>[
                    if (widget.canRun && widget.onRun != null) ...<Widget>[
                      GestureDetector(
                        key: ValueKey<String>(
                          'markdown_code_run_button_${widget.blockIndex}',
                        ),
                        behavior: HitTestBehavior.opaque,
                        onTap: widget.onRun,
                        child: Container(
                          padding: const EdgeInsets.symmetric(
                            horizontal: 8,
                            vertical: 2,
                          ),
                          decoration: BoxDecoration(
                            color: t.emphasisSoft,
                            borderRadius: BorderRadius.circular(
                              MobileRadii.micro,
                            ),
                          ),
                          child: Row(
                            mainAxisSize: MainAxisSize.min,
                            children: <Widget>[
                              VerdorIcon(
                                VerdorIconKind.play,
                                size: 10.5,
                                color: t.emphasis,
                              ),
                              const SizedBox(width: 4),
                              Text(
                                '运行',
                                style: TextStyle(
                                  fontSize: 11.5,
                                  fontWeight: FontWeight.w600,
                                  color: t.emphasis,
                                ),
                              ),
                            ],
                          ),
                        ),
                      ),
                      const SizedBox(width: 6),
                    ],
                    GestureDetector(
                      onTap: _copy,
                      child: Container(
                        padding: const EdgeInsets.symmetric(
                          horizontal: 8,
                          vertical: 2,
                        ),
                        decoration: BoxDecoration(
                          color: _copied ? t.doneSoft : t.secondary,
                          borderRadius: BorderRadius.circular(
                            MobileRadii.micro,
                          ),
                        ),
                        child: Text(
                          _copied ? '已复制' : '复制',
                          style: TextStyle(
                            fontSize: 11.5,
                            fontWeight: FontWeight.w500,
                            color: _copied ? t.done : t.mutedForeground,
                          ),
                        ),
                      ),
                    ),
                  ],
                ),
              ],
            ),
          ),
          SingleChildScrollView(
            scrollDirection: Axis.horizontal,
            padding: const EdgeInsets.all(12),
            child: Text(
              widget.code,
              style: TextStyle(
                fontSize: 12,
                height: 1.55,
                fontFamily: 'monospace',
                color: t.foreground,
              ),
            ),
          ),
        ],
      ),
    );
  }
}
