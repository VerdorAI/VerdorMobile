/// 三模态回退确认渲染器（纯 `widgets.dart`，对齐 `design/0043` 与 `design/0083`）。
library;

import 'package:flutter/widgets.dart';
import 'package:verdor_mobile/domain/sdui/sdui_models.dart';
import 'package:verdor_mobile/ui/theme/paper_ink_tokens.dart';

/// 三模态工作区与对话回退确认卡片。
class RollbackSelectorRenderer extends StatefulWidget {
  /// 构造三模态回退确认器。
  const RollbackSelectorRenderer({
    super.key,
    required this.tokens,
    this.onConfirm,
  });

  /// 当前主题令牌。
  final PaperInkTokens tokens;

  /// 用户点击「确认回退」时的回调。
  final ValueChanged<RollbackMode>? onConfirm;

  @override
  State<RollbackSelectorRenderer> createState() =>
      _RollbackSelectorRendererState();
}

// ==============================
// 私有三模态选择状态与构建实现
// ==============================

class _RollbackSelectorRendererState extends State<RollbackSelectorRenderer> {
  RollbackMode _mode = RollbackMode.chatAndFiles;
  bool _confirmed = false;

  static const List<(RollbackMode, String)> _choices = <(RollbackMode, String)>[
    (RollbackMode.chatAndFiles, '对话与文件一起回退'),
    (RollbackMode.chatOnly, '仅回退对话（保留文件）'),
    (RollbackMode.filesOnly, '仅恢复文件（保留对话）'),
  ];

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
            '三模态回退确认',
            style: TextStyle(
              fontSize: 14.5,
              fontWeight: FontWeight.w600,
              color: t.foreground,
            ),
          ),
          const SizedBox(height: 8),
          ..._choices.map((entry) {
            final (mode, label) = entry;
            final selected = _mode == mode;
            return GestureDetector(
              onTap: () => setState(() {
                _mode = mode;
                _confirmed = false;
              }),
              child: Container(
                margin: const EdgeInsets.only(bottom: 6),
                padding: const EdgeInsets.symmetric(
                  horizontal: 11,
                  vertical: 9,
                ),
                decoration: BoxDecoration(
                  color: selected ? t.emphasisSoft : const Color(0x00000000),
                  borderRadius: BorderRadius.circular(MobileRadii.ctrl),
                  border: Border.all(
                    color: selected ? t.emphasis : t.border,
                    width: selected ? 1.5 : 1,
                  ),
                ),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: <Widget>[
                    Text(
                      label,
                      style: TextStyle(
                        fontSize: 13.5,
                        fontWeight: selected
                            ? FontWeight.w600
                            : FontWeight.w400,
                        color: selected ? t.emphasis : t.foreground,
                      ),
                    ),
                    Container(
                      width: 16,
                      height: 16,
                      alignment: Alignment.center,
                      decoration: BoxDecoration(
                        shape: BoxShape.circle,
                        border: Border.all(
                          color: selected ? t.emphasis : t.mutedForeground,
                          width: 1.5,
                        ),
                      ),
                      child: selected
                          ? Container(
                              width: 8,
                              height: 8,
                              decoration: BoxDecoration(
                                color: t.emphasis,
                                shape: BoxShape.circle,
                              ),
                            )
                          : null,
                    ),
                  ],
                ),
              ),
            );
          }),
          const SizedBox(height: 4),
          GestureDetector(
            onTap: () {
              setState(() => _confirmed = true);
              widget.onConfirm?.call(_mode);
            },
            child: Container(
              width: double.infinity,
              height: 36,
              alignment: Alignment.center,
              decoration: BoxDecoration(
                color: _confirmed ? t.doneSoft : t.primary,
                borderRadius: BorderRadius.circular(MobileRadii.pill),
              ),
              child: Text(
                _confirmed ? '已恢复至所选检查点' : '确认回退',
                style: TextStyle(
                  fontSize: 13,
                  fontWeight: FontWeight.w600,
                  color: _confirmed ? t.done : t.primaryForeground,
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}
