/// 单行静默可折叠过程轨渲染器（纯 `widgets.dart`，跨三端 100% 一致）。
///
/// 依据 `design/0018`：常规工具检索与思考过程默认收拢为单行静默轨，
/// 点击后就地展开明细，不破坏主阅读流的呼吸感。
library;

import 'package:flutter/widgets.dart';
import 'package:verdor_mobile/ui/theme/native_tokens.dart';

/// 过程时间轴折叠摘要轨组件。
class ProcessTraceRenderer extends StatefulWidget {
  /// 构造过程轨渲染器。
  const ProcessTraceRenderer({
    super.key,
    required this.tokens,
    required this.summary,
    required this.steps,
  });

  /// 当前主题令牌。
  final NativeTokens tokens;

  /// 折叠态单行摘要（如「已查阅 3 个文件」）。
  final String summary;

  /// 展开后的明细条目列表。
  final List<String> steps;

  @override
  State<ProcessTraceRenderer> createState() => _ProcessTraceRendererState();
}

class _ProcessTraceRendererState extends State<ProcessTraceRenderer> {
  bool _expanded = false;

  @override
  Widget build(BuildContext context) {
    final t = widget.tokens;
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
                  width: 6,
                  height: 6,
                  decoration: BoxDecoration(
                    color: t.accent,
                    shape: BoxShape.circle,
                  ),
                ),
                const SizedBox(width: 7),
                Text(
                  widget.summary,
                  style: TextStyle(
                    fontSize: 13,
                    color: t.textSecondary,
                    fontWeight: FontWeight.w500,
                  ),
                ),
                const SizedBox(width: 4),
                Text(
                  _expanded ? '⌄' : '›',
                  style: TextStyle(fontSize: 14, color: t.textTertiary),
                ),
              ],
            ),
          ),
        ),
        if (_expanded)
          Container(
            width: double.infinity,
            margin: const EdgeInsets.only(top: 6),
            padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 10),
            decoration: BoxDecoration(
              color: t.surface,
              borderRadius: BorderRadius.circular(12),
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: widget.steps
                  .map(
                    (step) => Padding(
                      padding: const EdgeInsets.symmetric(vertical: 2),
                      child: Text(
                        '• $step',
                        style: TextStyle(
                          fontSize: 12,
                          height: 1.5,
                          fontFamily: 'monospace',
                          color: t.textSecondary,
                        ),
                      ),
                    ),
                  )
                  .toList(growable: false),
            ),
          ),
      ],
    );
  }
}
