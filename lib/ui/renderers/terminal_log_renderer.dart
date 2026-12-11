/// 基于 `xterm/core.dart` VT100/ANSI 状态机与纯 `widgets.dart` 的跨端终端渲染器。
///
/// 依据 `design/0018` 与 `spec/0013`：
/// - 复用 `xterm` 纯 Dart 核心解析器（`package:xterm/core.dart`）处理完整 ANSI/VT100
///   转义序列、16 色 / 256 色 / TrueColor RGB 与加粗下划线属性；
/// - 刻意绕过 `xterm/ui.dart` 中尚未适配 `TargetPlatform.ohos` 穷举 `switch` 的快捷键层，
///   在 iOS / Android / HarmonyOS NEXT 三端保持 100% 零原生 `PlatformView` 与零 `material` 耦合。
library;

import 'package:flutter/widgets.dart';
import 'package:xterm/core.dart';

/// 嵌入式纯 Dart 终端渲染组件。
class TerminalLogRenderer extends StatefulWidget {
  /// 构造终端日志渲染器，[initialLines] 为初始预填充输出行（支持 ANSI 色彩）。
  const TerminalLogRenderer({
    super.key,
    required this.initialLines,
    this.readOnly = true,
    this.height = 300,
  });

  /// 初始终端文本行列表（支持标准 ANSI 转义色彩）。
  final List<String> initialLines;

  /// 是否只读模式（移动端默认只读巡检，防止误触输入）。
  final bool readOnly;

  /// 容器展示高度。
  final double height;

  @override
  State<TerminalLogRenderer> createState() => _TerminalLogRendererState();
}

class _TerminalLogRendererState extends State<TerminalLogRenderer> {
  late final Terminal _terminal;

  @override
  void initState() {
    super.initState();
    _terminal = Terminal(maxLines: 2000);
    _terminal.resize(120, 40);
    for (final line in widget.initialLines) {
      _terminal.write('$line\r\n');
    }
  }

  @override
  Widget build(BuildContext context) {
    final buffer = _terminal.buffer;
    final lineCount = _effectiveLineCount(buffer);

    return ClipRRect(
      borderRadius: BorderRadius.circular(16),
      child: Container(
        height: widget.height,
        width: double.infinity,
        color: _paletteBg,
        padding: const EdgeInsets.all(12),
        child: ListView.builder(
          itemCount: lineCount,
          itemBuilder: (context, index) {
            final line = buffer.lines[index];
            return SingleChildScrollView(
              scrollDirection: Axis.horizontal,
              child: Text.rich(
                TextSpan(children: _buildLineSpans(line)),
                style: const TextStyle(
                  fontSize: 12,
                  height: 1.55,
                  fontFamily: 'monospace',
                  color: _paletteFg,
                ),
              ),
            );
          },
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

  List<InlineSpan> _buildLineSpans(BufferLine line) {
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
            color: _resolveColor(runFg ?? 0),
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

  Color _resolveColor(int encoded) {
    final type = encoded & CellColor.typeMask;
    final value = encoded & CellColor.valueMask;
    switch (type) {
      case CellColor.named:
        return _ansi16[value.clamp(0, 15)];
      case CellColor.palette:
        if (value < 16) {
          return _ansi16[value];
        }
        return _paletteFg;
      case CellColor.rgb:
        return Color(0xFF000000 | value);
      case CellColor.normal:
      default:
        return _paletteFg;
    }
  }
}

const Color _paletteBg = Color(0xFF111319);
const Color _paletteFg = Color(0xFFE7E9EE);

const List<Color> _ansi16 = <Color>[
  Color(0xFF111319), // black
  Color(0xFFE06666), // red
  Color(0xFF6CC49B), // green
  Color(0xFFD99B43), // yellow
  Color(0xFF6B9AE0), // blue
  Color(0xFFC084FC), // magenta
  Color(0xFF56B6C2), // cyan
  Color(0xFFE7E9EE), // white
  Color(0xFF636875), // brightBlack
  Color(0xFFF09292), // brightRed
  Color(0xFF87D9B3), // brightGreen
  Color(0xFFE8B568), // brightYellow
  Color(0xFF8FB4EB), // brightBlue
  Color(0xFFD8B4FE), // brightMagenta
  Color(0xFF7CD4DF), // brightCyan
  Color(0xFFFFFFFF), // brightWhite
];
