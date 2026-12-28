/// 结构化交互提问渲染器（纯 `widgets.dart`，跨三端 100% 一致）。
///
/// 依据 `design/0018` 与 `design/0083`：在标准卡片表面上以单手友好的圆角胶囊承载多选/单选交互提问。
library;

import 'package:flutter/widgets.dart';
import 'package:verdor_mobile/ui/theme/paper_ink_tokens.dart';

/// 结构化多选胶囊提问卡渲染器。
class ElicitationCardRenderer extends StatefulWidget {
  /// 构造结构化提问卡。
  const ElicitationCardRenderer({
    super.key,
    required this.tokens,
    required this.question,
    required this.options,
    this.initialSelected = const <String>[],
    this.onSubmit,
  });

  /// 当前主题令牌。
  final PaperInkTokens tokens;

  /// 问题正文。
  final String question;

  /// 可选项清单。
  final List<String> options;

  /// 默认选中项。
  final List<String> initialSelected;

  /// 用户点击「确认」时的回调。
  final ValueChanged<List<String>>? onSubmit;

  @override
  State<ElicitationCardRenderer> createState() =>
      _ElicitationCardRendererState();
}

// ==============================
// 私有提问卡状态与选项胶囊构建
// ==============================

class _ElicitationCardRendererState extends State<ElicitationCardRenderer> {
  late Set<String> _selected;
  bool _submitted = false;

  @override
  void initState() {
    super.initState();
    _selected = widget.initialSelected.toSet();
  }

  @override
  Widget build(BuildContext context) {
    final t = widget.tokens;
    return Container(
      padding: const EdgeInsets.all(15),
      decoration: BoxDecoration(
        color: t.card,
        borderRadius: BorderRadius.circular(MobileRadii.card),
        border: Border.all(color: t.border),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: <Widget>[
          Text(
            '结构化提问 · 可多选',
            style: TextStyle(fontSize: 12, color: t.mutedForeground),
          ),
          const SizedBox(height: 4),
          Text(
            widget.question,
            style: TextStyle(
              fontSize: 15,
              fontWeight: FontWeight.w600,
              color: t.foreground,
            ),
          ),
          const SizedBox(height: 11),
          Wrap(
            spacing: 8,
            runSpacing: 8,
            children: widget.options
                .map((opt) {
                  final active = _selected.contains(opt);
                  return GestureDetector(
                    onTap: () {
                      setState(() {
                        _submitted = false;
                        if (active) {
                          _selected.remove(opt);
                        } else {
                          _selected.add(opt);
                        }
                      });
                    },
                    child: Container(
                      padding: const EdgeInsets.symmetric(
                        horizontal: 13,
                        vertical: 8,
                      ),
                      decoration: BoxDecoration(
                        color: active ? t.emphasisSoft : t.sidebar,
                        borderRadius: BorderRadius.circular(MobileRadii.pill),
                        border: Border.all(
                          color: active ? t.emphasis : t.border,
                          width: active ? 1.5 : 1,
                        ),
                      ),
                      child: Text(
                        active ? '✓ $opt' : opt,
                        style: TextStyle(
                          fontSize: 13,
                          fontWeight: active
                              ? FontWeight.w600
                              : FontWeight.w500,
                          color: active ? t.emphasis : t.foreground,
                        ),
                      ),
                    ),
                  );
                })
                .toList(growable: false),
          ),
          const SizedBox(height: 12),
          GestureDetector(
            onTap: () {
              setState(() => _submitted = true);
              widget.onSubmit?.call(_selected.toList(growable: false));
            },
            child: Container(
              width: double.infinity,
              height: 38,
              alignment: Alignment.center,
              decoration: BoxDecoration(
                color: _submitted ? t.doneSoft : t.primary,
                borderRadius: BorderRadius.circular(MobileRadii.pill),
              ),
              child: Text(
                _submitted ? '已提交（${_selected.join('、')}）' : '确认',
                style: TextStyle(
                  fontSize: 13.5,
                  fontWeight: FontWeight.w600,
                  color: _submitted ? t.done : t.primaryForeground,
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}
