/// 基于 `xterm/core.dart` VT100/ANSI 状态机与纯 `widgets.dart` 的跨端持久流式终端渲染器。
///
/// 依据 `design/0018`、`design/0083` 与 `spec/0013`：
/// - 仅导入 `package:xterm/core.dart`（严禁引入 `xterm/ui.dart` 规避 `TargetPlatform.ohos` 穷举崩溃）；
/// - 通过 `didUpdateWidget` 增量写入原始 UTF-8 [TerminalLogRenderer.chunks]（保护 ANSI 转义序列与 `\r` 进度条，不按行切碎）；
/// - 终端视口内部按当前配色的暗态令牌（`qinqiDark` / `moonDark`）统一着色，内置移动端快捷按键条与命令输入行。
library;

import 'package:flutter/widgets.dart';
import 'package:verdor_mobile/ui/theme/paper_ink_tokens.dart';
import 'package:xterm/core.dart';

/// 嵌入式纯 Dart 持久流式终端组件（基于 `package:xterm/core.dart` 零 `xterm/ui.dart` 依赖）。
///
/// 内部在 `initState` 初始化持久 [Terminal] 状态机与命令输入控制器，在 `didUpdateWidget`
/// 中仅增量消费新增的 [chunks] 或 [initialLines]（不销毁重绘已有缓冲区），
/// 并在 `dispose` 时统一释放内部 [TextEditingController] 与 [FocusNode]；
/// 跨 iOS / Android / HarmonyOS NEXT 三端 100% 一致渲染。
class TerminalLogRenderer extends StatefulWidget {
  /// 构造持久流式终端渲染器。
  const TerminalLogRenderer({
    super.key,
    required this.initialLines,
    this.tokens = VerdorThemeTokens.qinqiDark,
    this.chunks = const <String>[],
    this.readOnly = true,
    this.singleCommandInteractiveMode = false,
    this.height = 300,
    this.onSendRawInput,
    this.onSubmitCommand,
  });

  /// 兼容既有调用方的初始终端文本行列表（支持标准 ANSI 转义色彩）。
  final List<String> initialLines;

  /// 当前主题令牌（终端视口内部固定解析同配色暗态令牌以保障 ANSI 对比度）。
  final PaperInkTokens tokens;

  /// 原始 UTF-8 终端输出流分块（优先增量写入，不破坏 ANSI 转义序列）。
  final List<String> chunks;

  /// 是否只读模式（`false` 时展示快捷按键条与命令输入行）。
  final bool readOnly;

  /// 是否处于单命令交互模式（`design/0104`）：
  /// 开启时隐藏 `git status` / `go test` 等持久 Shell 预设命令芯片，并放行空回车提交
  /// 直接向远端 PTY 发送 `'\r'` 以应答 `[Y/n]` 等交互提示。
  final bool singleCommandInteractiveMode;

  /// 终端视口展示高度。
  final double height;

  /// 发送原始控制字符序列回调（如 `\x03`、`\t`、`\x1b[A`）。
  final ValueChanged<String>? onSendRawInput;

  /// 提交整行命令回调。
  final ValueChanged<String>? onSubmitCommand;

  @override
  State<TerminalLogRenderer> createState() => _TerminalLogRendererState();
}

// ==============================
// 私有终端缓冲区状态与 ANSI 渲染
// ==============================

class _TerminalLogRendererState extends State<TerminalLogRenderer> {
  late Terminal _terminal;
  int _consumedChunkCount = 0;
  int _consumedLineCount = 0;
  final TextEditingController _inputCtrl = TextEditingController();
  final FocusNode _inputFocus = FocusNode();
  final List<String> _history = <String>[];
  int _historyCursor = -1;

  @override
  void initState() {
    super.initState();
    _initTerminal();
  }

  void _initTerminal() {
    _terminal = Terminal(maxLines: 2000);
    _terminal.resize(120, 40);
    _consumedChunkCount = 0;
    _consumedLineCount = 0;
    _ingestUpdates();
  }

  @override
  void didUpdateWidget(covariant TerminalLogRenderer oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (widget.chunks.length < _consumedChunkCount ||
        (widget.chunks.isEmpty &&
            widget.initialLines.length < _consumedLineCount)) {
      _initTerminal();
      return;
    }
    _ingestUpdates();
  }

  void _ingestUpdates() {
    if (widget.chunks.isNotEmpty) {
      for (var i = _consumedChunkCount; i < widget.chunks.length; i++) {
        _terminal.write(widget.chunks[i]);
      }
      _consumedChunkCount = widget.chunks.length;
      return;
    }
    for (var i = _consumedLineCount; i < widget.initialLines.length; i++) {
      _terminal.write('${widget.initialLines[i]}\r\n');
    }
    _consumedLineCount = widget.initialLines.length;
  }

  @override
  void dispose() {
    _inputCtrl.dispose();
    _inputFocus.dispose();
    super.dispose();
  }

  void _submitInput() {
    final cmd = _inputCtrl.text.trim();
    if (cmd.isEmpty) {
      if (widget.singleCommandInteractiveMode) {
        widget.onSendRawInput?.call('\r');
      }
      return;
    }
    _history.insert(0, cmd);
    if (_history.length > 30) {
      _history.removeLast();
    }
    _historyCursor = -1;
    _inputCtrl.clear();
    widget.onSubmitCommand?.call(cmd);
  }

  void _recallHistory(int delta) {
    if (_history.isEmpty) {
      return;
    }
    _historyCursor = (_historyCursor + delta).clamp(-1, _history.length - 1);
    _inputCtrl.text = _historyCursor >= 0 ? _history[_historyCursor] : '';
  }

  void _clearLocalScreen() {
    setState(() {
      _terminal = Terminal(maxLines: 2000);
      _terminal.resize(120, 40);
    });
  }

  @override
  Widget build(BuildContext context) {
    final dark = VerdorThemeTokens.of(
      palette: widget.tokens.palette,
      brightness: Brightness.dark,
    );
    final buffer = _terminal.buffer;
    final lineCount = _effectiveLineCount(buffer);

    return Container(
      width: double.infinity,
      decoration: BoxDecoration(
        color: dark.background,
        borderRadius: BorderRadius.circular(MobileRadii.card),
        border: Border.all(color: dark.border),
      ),
      clipBehavior: Clip.antiAlias,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: <Widget>[
          SizedBox(
            height: widget.height,
            child: ListView.builder(
              padding: const EdgeInsets.all(12),
              itemCount: lineCount,
              itemBuilder: (context, index) {
                final line = buffer.lines[index];
                return SingleChildScrollView(
                  scrollDirection: Axis.horizontal,
                  child: Text.rich(
                    TextSpan(children: _buildLineSpans(line, dark)),
                    style: TextStyle(
                      fontSize: 12,
                      height: 1.55,
                      fontFamily: 'monospace',
                      color: dark.foreground,
                    ),
                  ),
                );
              },
            ),
          ),
          if (!widget.readOnly) ...<Widget>[
            Container(
              padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 7),
              decoration: BoxDecoration(
                color: dark.sidebar,
                border: Border(top: BorderSide(color: dark.border)),
              ),
              child: SingleChildScrollView(
                scrollDirection: Axis.horizontal,
                child: Row(
                  children: <Widget>[
                    _termChip(
                      dark,
                      'Ctrl+C',
                      () => widget.onSendRawInput?.call('\x03'),
                    ),
                    _termChip(
                      dark,
                      'Tab',
                      () => widget.onSendRawInput?.call('\t'),
                    ),
                    _termChip(dark, '↑', () {
                      if (_inputCtrl.text.isNotEmpty || _history.isNotEmpty) {
                        _recallHistory(1);
                      } else {
                        widget.onSendRawInput?.call('\x1b[A');
                      }
                    }),
                    _termChip(dark, '↓', () {
                      if (_historyCursor >= 0) {
                        _recallHistory(-1);
                      } else {
                        widget.onSendRawInput?.call('\x1b[B');
                      }
                    }),
                    if (!widget.singleCommandInteractiveMode) ...<Widget>[
                      _termChip(
                        dark,
                        'git status',
                        () => widget.onSubmitCommand?.call('git status -sb'),
                      ),
                      _termChip(
                        dark,
                        'go test',
                        () => widget.onSubmitCommand?.call('go test ./...'),
                      ),
                    ],
                    _termChip(dark, '清屏', _clearLocalScreen),
                  ],
                ),
              ),
            ),
            Container(
              padding: const EdgeInsets.fromLTRB(10, 6, 10, 8),
              decoration: BoxDecoration(
                color: dark.card,
                border: Border(top: BorderSide(color: dark.border)),
              ),
              child: Row(
                children: <Widget>[
                  Text(
                    '%',
                    style: TextStyle(
                      fontFamily: 'monospace',
                      fontSize: 12.5,
                      fontWeight: FontWeight.w700,
                      color: dark.emphasis,
                    ),
                  ),
                  const SizedBox(width: 8),
                  Expanded(
                    child: EditableText(
                      controller: _inputCtrl,
                      focusNode: _inputFocus,
                      style: TextStyle(
                        fontFamily: 'monospace',
                        fontSize: 12.5,
                        color: dark.foreground,
                      ),
                      cursorColor: dark.primary,
                      backgroundCursorColor: dark.mutedForeground,
                      selectionColor: dark.emphasisSoft,
                      onSubmitted: (_) => _submitInput(),
                    ),
                  ),
                  const SizedBox(width: 8),
                  GestureDetector(
                    key: const ValueKey<String>('terminal_submit_button'),
                    onTap: _submitInput,
                    child: Container(
                      padding: const EdgeInsets.symmetric(
                        horizontal: 10,
                        vertical: 5,
                      ),
                      decoration: BoxDecoration(
                        color: dark.primary,
                        borderRadius: BorderRadius.circular(MobileRadii.micro),
                      ),
                      child: Text(
                        widget.singleCommandInteractiveMode ? '发送' : '运行',
                        style: TextStyle(
                          fontSize: 11.5,
                          fontWeight: FontWeight.w600,
                          color: dark.primaryForeground,
                        ),
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ],
        ],
      ),
    );
  }

  Widget _termChip(VerdorThemeTokens dark, String label, VoidCallback onTap) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        margin: const EdgeInsets.only(right: 6),
        padding: const EdgeInsets.symmetric(horizontal: 9, vertical: 4),
        decoration: BoxDecoration(
          color: dark.secondary,
          borderRadius: BorderRadius.circular(MobileRadii.micro),
        ),
        child: Text(
          label,
          style: TextStyle(
            fontFamily: 'monospace',
            fontSize: 11,
            color: dark.foreground,
          ),
        ),
      ),
    );
  }

  int _effectiveLineCount(Buffer buffer) {
    var count = buffer.lines.length;
    while (count > 1 && _isLineBlank(buffer.lines[count - 1])) {
      count--;
    }
    return count;
  }

  bool _isLineBlank(BufferLine line) {
    for (var i = 0; i < line.length; i++) {
      final cp = line.getCodePoint(i);
      if (cp != 0 && cp != 0x20) {
        return false;
      }
    }
    return true;
  }

  List<InlineSpan> _buildLineSpans(BufferLine line, VerdorThemeTokens dark) {
    var lastNonEmpty = -1;
    for (var i = line.length - 1; i >= 0; i--) {
      final cp = line.getCodePoint(i);
      if (cp != 0 && cp != 0x20) {
        lastNonEmpty = i;
        break;
      }
    }
    if (lastNonEmpty < 0) {
      return const <InlineSpan>[TextSpan(text: ' ')];
    }

    final spans = <InlineSpan>[];
    final cell = CellData.empty();
    final runBuf = StringBuffer();
    int? runFg;
    int? runFlags;

    void flushRun() {
      if (runBuf.isEmpty) {
        return;
      }
      final flags = runFlags ?? 0;
      spans.add(
        TextSpan(
          text: runBuf.toString(),
          style: TextStyle(
            color: _resolveColor(runFg ?? 0, dark),
            fontWeight: (flags & CellAttr.bold) != 0 ? FontWeight.w700 : null,
            fontStyle: (flags & CellAttr.italic) != 0 ? FontStyle.italic : null,
            decoration: (flags & CellAttr.underline) != 0
                ? TextDecoration.underline
                : null,
          ),
        ),
      );
      runBuf.clear();
    }

    for (var i = 0; i <= lastNonEmpty; i++) {
      line.getCellData(i, cell);
      final cp = cell.content & CellContent.codepointMask;
      final ch = cp == 0 ? ' ' : String.fromCharCode(cp);
      if (runFg != cell.foreground || runFlags != cell.flags) {
        flushRun();
        runFg = cell.foreground;
        runFlags = cell.flags;
      }
      runBuf.write(ch);
    }
    flushRun();
    return spans;
  }

  Color _resolveColor(int encoded, VerdorThemeTokens dark) {
    final type = encoded & CellColor.typeMask;
    final value = encoded & CellColor.valueMask;
    switch (type) {
      case CellColor.named:
        return value == 0 ? dark.background : _ansi16[value.clamp(0, 15)];
      case CellColor.palette:
        if (value < 16) {
          return value == 0 ? dark.background : _ansi16[value];
        }
        return dark.foreground;
      case CellColor.rgb:
        return Color(0xFF000000 | value);
      case CellColor.normal:
      default:
        return dark.foreground;
    }
  }
}

// ==============================
// 标准 ANSI 16 色语法调色板
// ==============================

const List<Color> _ansi16 = <Color>[
  Color(0xFF141413),
  Color(0xFFE06666),
  Color(0xFF56C46B),
  Color(0xFFD99B43),
  Color(0xFF6B9AE0),
  Color(0xFFC084FC),
  Color(0xFF56B6C2),
  Color(0xFFEAE8E3),
  Color(0xFF636875),
  Color(0xFFF09292),
  Color(0xFF7CE38B),
  Color(0xFFE8B568),
  Color(0xFF8FB4EB),
  Color(0xFFD8B4FE),
  Color(0xFF7CD4DF),
  Color(0xFFFFFFFF),
];
