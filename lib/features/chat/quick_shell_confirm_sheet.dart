/// 移动端远端高危快捷命令轻量确认单（纯 `package:flutter/widgets.dart`）。
///
/// 依据 `design/0104`、`design/0057`、`design/0083` 与 `spec/0007`：
/// - 在移动端向远端电脑执行命中高危模式、包含隐藏字符或源自 `console` 交互片段的命令前，
///   弹出无头一体式确认浮层，清晰展示风险提示与完整等宽命令明文，防范误触破坏性操作。
library;

import 'package:flutter/widgets.dart';
import 'package:verdor_mobile/domain/timeline/quick_shell_models.dart';
import 'package:verdor_mobile/ui/icons/verdor_icons.dart';
import 'package:verdor_mobile/ui/overlays/headless_popover.dart';
import 'package:verdor_mobile/ui/theme/paper_ink_tokens.dart';

/// 弹出远端快捷命令执行前的轻量确认浮层，返回 `true` 表示用户明确确认运行。
Future<bool> showQuickShellConfirmSheet({
  required BuildContext context,
  required PaperInkTokens tokens,
  required String command,
  required QuickShellRiskAssessment assessment,
}) async {
  final isDanger = assessment.isHighRisk || assessment.hasHiddenCharacters;
  final title = isDanger ? '确认在远端电脑运行高风险命令' : '确认在远端电脑运行此命令';
  final confirmed = await showHeadlessPopover<bool>(
    context: context,
    tokens: tokens,
    centered: true,
    themedBuilder: (dialogCtx, liveTokens) => Padding(
      padding: const EdgeInsets.all(6),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        crossAxisAlignment: CrossAxisAlignment.start,
        children: <Widget>[
          Row(
            children: <Widget>[
              VerdorIcon(
                isDanger
                    ? VerdorIconKind.alertTriangle
                    : VerdorIconKind.terminal,
                size: 16,
                color: isDanger ? liveTokens.destructive : liveTokens.emphasis,
              ),
              const SizedBox(width: 7),
              Expanded(
                child: Text(
                  title,
                  style: TextStyle(
                    fontSize: 15,
                    fontWeight: FontWeight.w700,
                    color: liveTokens.foreground,
                  ),
                ),
              ),
            ],
          ),
          const SizedBox(height: 8),
          for (final reason in assessment.reasons)
            Padding(
              padding: const EdgeInsets.only(bottom: 4),
              child: Text(
                '· $reason',
                style: TextStyle(
                  fontSize: 12.5,
                  height: 1.5,
                  color: isDanger
                      ? liveTokens.destructive
                      : liveTokens.mutedForeground,
                ),
              ),
            ),
          const SizedBox(height: 8),
          Container(
            width: double.infinity,
            constraints: const BoxConstraints(maxHeight: 150),
            padding: const EdgeInsets.all(10),
            decoration: BoxDecoration(
              color: liveTokens.sidebar,
              borderRadius: BorderRadius.circular(MobileRadii.ctrl),
              border: Border.all(color: liveTokens.border),
            ),
            child: SingleChildScrollView(
              child: Text(
                command,
                style: TextStyle(
                  fontSize: 12,
                  height: 1.5,
                  fontFamily: 'monospace',
                  color: liveTokens.foreground,
                ),
              ),
            ),
          ),
          const SizedBox(height: 14),
          Row(
            children: <Widget>[
              Expanded(
                child: GestureDetector(
                  key: const ValueKey<String>('quick_shell_confirm_cancel'),
                  behavior: HitTestBehavior.opaque,
                  onTap: () => Navigator.of(dialogCtx).pop(false),
                  child: Container(
                    height: 38,
                    alignment: Alignment.center,
                    decoration: BoxDecoration(
                      color: liveTokens.secondary,
                      borderRadius: BorderRadius.circular(MobileRadii.ctrl),
                      border: Border.all(color: liveTokens.border),
                    ),
                    child: Text(
                      '取消',
                      style: TextStyle(
                        fontSize: 13,
                        fontWeight: FontWeight.w600,
                        color: liveTokens.foreground,
                      ),
                    ),
                  ),
                ),
              ),
              const SizedBox(width: 10),
              Expanded(
                child: GestureDetector(
                  key: const ValueKey<String>('quick_shell_confirm_accept'),
                  behavior: HitTestBehavior.opaque,
                  onTap: () => Navigator.of(dialogCtx).pop(true),
                  child: Container(
                    height: 38,
                    alignment: Alignment.center,
                    decoration: BoxDecoration(
                      color: isDanger
                          ? liveTokens.destructiveSoft
                          : liveTokens.primary,
                      borderRadius: BorderRadius.circular(MobileRadii.ctrl),
                      border: Border.all(
                        color: isDanger
                            ? liveTokens.destructive
                            : liveTokens.primary,
                      ),
                    ),
                    child: Text(
                      '确认运行',
                      style: TextStyle(
                        fontSize: 13,
                        fontWeight: FontWeight.w600,
                        color: isDanger
                            ? liveTokens.destructive
                            : liveTokens.primaryForeground,
                      ),
                    ),
                  ),
                ),
              ),
            ],
          ),
        ],
      ),
    ),
  );
  return confirmed == true;
}
