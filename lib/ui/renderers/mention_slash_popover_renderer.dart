/// 输入舱 `@` 工作区文件引用与 `/` 斜杠快捷指令无头候选浮层（纯 `widgets.dart`）。
///
/// 依据 `design/0083`、`design/0096` 与 `spec/0007`：
/// - 在 [ComposerTriggerKind.mention] 模式下以线性目录/文件图标、展示名与相对路径呈现候选；
/// - 在 [ComposerTriggerKind.slash] 模式下呈现带 `/` 的指令名与说明，
///   对 `!cmd.available` 的命令自动置灰并展示 `unavailableReason`，点击不触发选中回调。
library;

import 'package:flutter/widgets.dart';
import 'package:verdor_mobile/domain/session/delivery_queue_models.dart';
import 'package:verdor_mobile/ui/icons/verdor_icons.dart';
import 'package:verdor_mobile/ui/theme/paper_ink_tokens.dart';

/// 输入舱 `@` 与 `/` 自动补全无头浮层组件。
///
/// 适用于悬浮停靠在输入舱正上方，要求父级提供有限水平宽度约束。
class MentionSlashPopoverRenderer extends StatelessWidget {
  /// 构造 `@` / `/` 自动补全候选浮层。
  const MentionSlashPopoverRenderer({
    super.key,
    required this.tokens,
    required this.triggerKind,
    this.mentions = const <ComposerFileMention>[],
    this.slashCommands = const <SlashCommandCandidate>[],
    this.isLoading = false,
    this.onSelectMention,
    this.onSelectSlashCommand,
    this.onDismiss,
  });

  /// 当前生效的双配色四态主题令牌。
  final PaperInkTokens tokens;

  /// 当前触发类型（`@` 文件引用或 `/` 斜杠指令）。
  final ComposerTriggerKind triggerKind;

  /// `@` 模式下的工作区文件与目录候选清单。
  final List<ComposerFileMention> mentions;

  /// `/` 模式下的斜杠指令候选清单。
  final List<SlashCommandCandidate> slashCommands;

  /// 是否正在异步检索候选项。
  final bool isLoading;

  /// 点选某条 `@` 文件引用时的回调。
  final ValueChanged<ComposerFileMention>? onSelectMention;

  /// 点选某条可用 `/` 斜杠指令时的回调（不可用命令不会触发）。
  final ValueChanged<SlashCommandCandidate>? onSelectSlashCommand;

  /// 点击右上角收起浮层时的回调。
  final VoidCallback? onDismiss;

  @override
  Widget build(BuildContext context) {
    final t = tokens;
    final isMention = triggerKind == ComposerTriggerKind.mention;
    final isEmpty = isMention ? mentions.isEmpty : slashCommands.isEmpty;

    return Container(
      key: ValueKey<String>('mention_slash_popover_${triggerKind.name}'),
      decoration: BoxDecoration(
        color: t.popover,
        borderRadius: BorderRadius.circular(MobileRadii.float),
        border: Border.all(color: t.border),
        boxShadow: t.composerShadow,
      ),
      clipBehavior: Clip.antiAlias,
      child: Column(
        mainAxisSize: MainAxisSize.min,
        crossAxisAlignment: CrossAxisAlignment.start,
        children: <Widget>[
          Container(
            color: t.sidebar,
            padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
            child: Row(
              children: <Widget>[
                VerdorIcon(
                  isMention
                      ? VerdorIconKind.atSign
                      : VerdorIconKind.slashCommand,
                  size: 13.5,
                  color: isMention ? t.lapis : t.emphasis,
                ),
                const SizedBox(width: 6),
                Expanded(
                  child: Text(
                    isMention ? '引用工作区文件' : '快捷指令',
                    style: TextStyle(
                      fontSize: 11.5,
                      fontWeight: FontWeight.w600,
                      color: t.mutedForeground,
                    ),
                  ),
                ),
                if (isLoading) ...<Widget>[
                  Text(
                    '检索中…',
                    style: TextStyle(fontSize: 11, color: t.mutedForeground),
                  ),
                  const SizedBox(width: 8),
                ],
                if (onDismiss != null)
                  GestureDetector(
                    behavior: HitTestBehavior.opaque,
                    onTap: onDismiss,
                    child: Padding(
                      padding: const EdgeInsets.all(2),
                      child: VerdorIcon(
                        VerdorIconKind.close,
                        size: 13,
                        color: t.mutedForeground,
                      ),
                    ),
                  ),
              ],
            ),
          ),
          if (isEmpty)
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 14),
              child: Text(
                isLoading
                    ? '正在检索匹配项…'
                    : (isMention ? '未找到匹配的文件或目录' : '暂无匹配的快捷指令'),
                style: TextStyle(fontSize: 12.5, color: t.mutedForeground),
              ),
            )
          else
            ConstrainedBox(
              constraints: const BoxConstraints(maxHeight: 224),
              child: SingleChildScrollView(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: isMention
                      ? mentions
                            .map((m) => _buildMentionRow(t, m))
                            .toList(growable: false)
                      : slashCommands
                            .map((cmd) => _buildSlashRow(t, cmd))
                            .toList(growable: false),
                ),
              ),
            ),
        ],
      ),
    );
  }

  // ==============================
  // 私有文件引用行与斜杠命令可用性门控构建
  // ==============================

  Widget _buildMentionRow(PaperInkTokens t, ComposerFileMention item) {
    final isDir =
        item.kind.toLowerCase().contains('dir') || item.path.endsWith('/');
    final title = item.label.trim().isNotEmpty ? item.label.trim() : item.path;

    return GestureDetector(
      key: ValueKey<String>('mention_candidate_${item.path}'),
      behavior: HitTestBehavior.opaque,
      onTap: onSelectMention == null ? null : () => onSelectMention!(item),
      child: Container(
        width: double.infinity,
        padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 9),
        decoration: BoxDecoration(
          border: Border(bottom: BorderSide(color: t.borderSubtle)),
        ),
        child: Row(
          children: <Widget>[
            VerdorIcon(
              isDir ? VerdorIconKind.folder : VerdorIconKind.fileCode,
              size: 15,
              color: isDir ? t.emphasis : t.lapis,
            ),
            const SizedBox(width: 9),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: <Widget>[
                  Text(
                    title,
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                    style: TextStyle(
                      fontSize: 13,
                      fontWeight: FontWeight.w600,
                      color: t.foreground,
                    ),
                  ),
                  if (item.path.isNotEmpty && item.path != title) ...<Widget>[
                    const SizedBox(height: 1.5),
                    Text(
                      item.path,
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                      style: TextStyle(
                        fontSize: 11,
                        fontFamily: 'monospace',
                        color: t.mutedForeground,
                      ),
                    ),
                  ],
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildSlashRow(PaperInkTokens t, SlashCommandCandidate cmd) {
    final available = cmd.available;
    final reason = cmd.unavailableReason.trim().isNotEmpty
        ? cmd.unavailableReason.trim()
        : '当前状态暂不可用';

    return GestureDetector(
      key: ValueKey<String>('slash_candidate_${cmd.cleanName}'),
      behavior: HitTestBehavior.opaque,
      onTap: (available && onSelectSlashCommand != null)
          ? () => onSelectSlashCommand!(cmd)
          : null,
      child: Container(
        width: double.infinity,
        padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 9),
        decoration: BoxDecoration(
          color: available ? const Color(0x00000000) : t.sidebar,
          border: Border(bottom: BorderSide(color: t.borderSubtle)),
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: <Widget>[
            Row(
              children: <Widget>[
                Text(
                  cmd.displaySlashName,
                  style: TextStyle(
                    fontSize: 13,
                    fontFamily: 'monospace',
                    fontWeight: FontWeight.w700,
                    color: available ? t.emphasis : t.mutedForeground,
                  ),
                ),
                if (cmd.usage.trim().isNotEmpty) ...<Widget>[
                  const SizedBox(width: 6),
                  Expanded(
                    child: Text(
                      cmd.usage.trim(),
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                      style: TextStyle(
                        fontSize: 11.5,
                        fontFamily: 'monospace',
                        color: t.mutedForeground,
                      ),
                    ),
                  ),
                ] else
                  const Spacer(),
                if (!available)
                  Container(
                    padding: const EdgeInsets.symmetric(
                      horizontal: 6,
                      vertical: 2,
                    ),
                    decoration: BoxDecoration(
                      color: t.secondary,
                      borderRadius: BorderRadius.circular(MobileRadii.micro),
                    ),
                    child: Text(
                      reason,
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                      style: TextStyle(
                        fontSize: 10.5,
                        color: t.mutedForeground,
                      ),
                    ),
                  ),
              ],
            ),
            if (cmd.description.trim().isNotEmpty) ...<Widget>[
              const SizedBox(height: 3),
              Text(
                cmd.description.trim(),
                maxLines: 2,
                overflow: TextOverflow.ellipsis,
                style: TextStyle(
                  fontSize: 12,
                  color: available
                      ? t.foreground
                      : t.mutedForeground.withValues(alpha: 0.75),
                ),
              ),
            ],
          ],
        ),
      ),
    );
  }
}
