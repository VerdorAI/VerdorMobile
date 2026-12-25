/// 声明式扩展卡片（SDUI）渲染器（纯 `widgets.dart`，零 WebView）。
///
/// 依据 `design/0018`、`design/0083` 与 `spec/0013`：在标准卡片表面上以安全白名单原语渲染进度条、指标列与折叠日志。
library;

import 'package:flutter/widgets.dart';
import 'package:verdor_mobile/domain/sdui/sdui_models.dart';
import 'package:verdor_mobile/ui/theme/paper_ink_tokens.dart';

/// 声明式扩展卡片渲染组件。
class SduiCardRenderer extends StatefulWidget {
  /// 构造声明式扩展卡片。
  const SduiCardRenderer({
    super.key,
    required this.tokens,
    required this.card,
  });

  /// 当前主题令牌。
  final PaperInkTokens tokens;

  /// 声明式卡片数据模型。
  final SduiCardModel card;

  @override
  State<SduiCardRenderer> createState() => _SduiCardRendererState();
}

// ==============================
// 私有声明式卡片展开状态与渲染
// ==============================

class _SduiCardRendererState extends State<SduiCardRenderer> {
  bool _logExpanded = false;

  @override
  Widget build(BuildContext context) {
    final t = widget.tokens;
    final progress = (widget.card.progressPercent.clamp(0, 100)) / 100.0;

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
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: <Widget>[
              Text(
                widget.card.title,
                style: TextStyle(
                  fontSize: 14.5,
                  fontWeight: FontWeight.w600,
                  color: t.foreground,
                ),
              ),
              Container(
                padding: const EdgeInsets.symmetric(horizontal: 7, vertical: 2),
                decoration: BoxDecoration(
                  color: t.emphasisSoft,
                  borderRadius: BorderRadius.circular(MobileRadii.micro),
                ),
                child: Text(
                  '${widget.card.progressPercent}%',
                  style: TextStyle(
                    fontSize: 12,
                    fontFamily: 'monospace',
                    fontWeight: FontWeight.w600,
                    color: t.emphasis,
                  ),
                ),
              ),
            ],
          ),
          const SizedBox(height: 9),
          ClipRRect(
            borderRadius: BorderRadius.circular(MobileRadii.pill),
            child: SizedBox(
              height: 4,
              child: Stack(
                children: <Widget>[
                  Container(color: t.border),
                  FractionallySizedBox(
                    widthFactor: progress,
                    child: Container(color: t.primary),
                  ),
                ],
              ),
            ),
          ),
          const SizedBox(height: 12),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: <Widget>[
              Row(
                children: widget.card.metrics
                    .map(
                      (m) => Padding(
                        padding: const EdgeInsets.only(right: 18),
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: <Widget>[
                            Text(
                              m.label,
                              style: TextStyle(
                                fontSize: 12,
                                color: t.mutedForeground,
                              ),
                            ),
                            Text(
                              m.value,
                              style: TextStyle(
                                fontSize: 13.5,
                                fontWeight: FontWeight.w600,
                                color: t.foreground,
                              ),
                            ),
                          ],
                        ),
                      ),
                    )
                    .toList(growable: false),
              ),
              if (widget.card.logLines.isNotEmpty)
                GestureDetector(
                  onTap: () => setState(() => _logExpanded = !_logExpanded),
                  child: Container(
                    padding: const EdgeInsets.symmetric(
                      horizontal: 12,
                      vertical: 6,
                    ),
                    decoration: BoxDecoration(
                      color: _logExpanded ? t.emphasisSoft : t.secondary,
                      borderRadius: BorderRadius.circular(MobileRadii.pill),
                    ),
                    child: Text(
                      _logExpanded ? '收起日志' : '查看日志',
                      style: TextStyle(
                        fontSize: 12.5,
                        fontWeight: FontWeight.w500,
                        color: _logExpanded ? t.emphasis : t.foreground,
                      ),
                    ),
                  ),
                ),
            ],
          ),
          if (_logExpanded)
            Container(
              width: double.infinity,
              margin: const EdgeInsets.only(top: 10),
              padding: const EdgeInsets.all(10),
              decoration: BoxDecoration(
                color: t.sidebar,
                borderRadius: BorderRadius.circular(10),
                border: Border.all(color: t.border),
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: widget.card.logLines
                    .map(
                      (line) => Text(
                        line,
                        style: TextStyle(
                          fontSize: 12,
                          height: 1.5,
                          fontFamily: 'monospace',
                          color: t.mutedForeground,
                        ),
                      ),
                    )
                    .toList(growable: false),
              ),
            ),
        ],
      ),
    );
  }
}
