/// 外部子代理只读独立轨迹抽屉渲染器（纯 `package:flutter/widgets.dart`，跨三端 100% 一致）。
///
/// 依据 `design/0038`、`design/0083`、`design/0096` 与 `spec/0007`：
/// - 消费隔离归约出的 [SubagentThreadSnapshot]，以自然中文徽标展示子代理状态、所用模型、
///   任务说明、可折叠思考摘要与协作通信记录；
/// - 复用 [MarkdownRenderer]、[ProcessTraceRenderer] 与 [NativeToolCardRenderer] 呈现子代理内部轨迹；
/// - 当子代理处于活跃运行中且服务端标记 `canCancel == true` 时提供「停止该子代理」控制入口。
library;

import 'package:flutter/widgets.dart';
import 'package:verdor_mobile/domain/session/subagent_models.dart';
import 'package:verdor_mobile/domain/timeline/timeline_models.dart';
import 'package:verdor_mobile/ui/icons/verdor_icons.dart';
import 'package:verdor_mobile/ui/renderers/composer_attachment_strip.dart';
import 'package:verdor_mobile/ui/renderers/markdown_renderer.dart';
import 'package:verdor_mobile/ui/renderers/native_tool_card_renderer.dart';
import 'package:verdor_mobile/ui/renderers/process_trace_renderer.dart';
import 'package:verdor_mobile/ui/renderers/quick_shell_card_renderer.dart';
import 'package:verdor_mobile/ui/theme/paper_ink_tokens.dart';

/// 外部子代理只读轨迹抽屉组件。
///
/// 采用 `MainAxisSize.min` 与 `Flexible` 内部滚动容器，可安全挂载于有界高度抽屉或自适应浮层中。
class SubagentInspectorRenderer extends StatelessWidget {
  /// 构造只读子代理轨迹抽屉。
  const SubagentInspectorRenderer({
    super.key,
    required this.tokens,
    required this.thread,
    this.isCancelling = false,
    this.onCancelSubagent,
    required this.onClose,
  });

  /// 当前生效的双配色四态主题令牌。
  final PaperInkTokens tokens;

  /// 待检视的子代理独立轨迹快照。
  final SubagentThreadSnapshot thread;

  /// 是否正在请求停止该子代理。
  final bool isCancelling;

  /// 点击「停止该子代理」时触发的回调（参数为 `thread.subagentId`）。
  final ValueChanged<String>? onCancelSubagent;

  /// 点击右上角关闭抽屉时的回调。
  final VoidCallback onClose;

  @override
  Widget build(BuildContext context) {
    final t = tokens;
    final canStop =
        thread.isRunning && thread.canCancel && onCancelSubagent != null;

    return Container(
      key: ValueKey<String>('subagent_inspector_${thread.subagentId}'),
      padding: const EdgeInsets.fromLTRB(16, 14, 16, 16),
      decoration: BoxDecoration(
        color: t.card,
        borderRadius: const BorderRadius.vertical(
          top: Radius.circular(MobileRadii.sheet),
        ),
        border: Border.all(color: t.border),
      ),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        crossAxisAlignment: CrossAxisAlignment.start,
        children: <Widget>[
          Row(
            children: <Widget>[
              VerdorIcon(VerdorIconKind.bot, size: 17, color: t.emphasis),
              const SizedBox(width: 8),
              Expanded(
                child: Text(
                  thread.displayTitle,
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                  style: TextStyle(
                    fontSize: 15.5,
                    fontWeight: FontWeight.w700,
                    color: t.foreground,
                  ),
                ),
              ),
              const SizedBox(width: 8),
              _buildStatusBadge(t),
              const SizedBox(width: 10),
              GestureDetector(
                key: const ValueKey<String>('subagent_inspector_close'),
                behavior: HitTestBehavior.opaque,
                onTap: onClose,
                child: Container(
                  width: 28,
                  height: 28,
                  alignment: Alignment.center,
                  decoration: BoxDecoration(
                    color: t.secondary,
                    shape: BoxShape.circle,
                  ),
                  child: VerdorIcon(
                    VerdorIconKind.close,
                    size: 13.5,
                    color: t.foreground,
                  ),
                ),
              ),
            ],
          ),
          if (thread.modelLabel.trim().isNotEmpty ||
              thread.description.trim().isNotEmpty) ...<Widget>[
            const SizedBox(height: 8),
            Wrap(
              spacing: 6,
              runSpacing: 4,
              children: <Widget>[
                if (thread.modelLabel.trim().isNotEmpty)
                  Container(
                    padding: const EdgeInsets.symmetric(
                      horizontal: 8,
                      vertical: 2.5,
                    ),
                    decoration: BoxDecoration(
                      color: t.secondary,
                      borderRadius: BorderRadius.circular(MobileRadii.micro),
                    ),
                    child: Text(
                      thread.modelLabel.trim(),
                      style: TextStyle(
                        fontSize: 11,
                        fontFamily: 'monospace',
                        color: t.mutedForeground,
                      ),
                    ),
                  ),
              ],
            ),
            if (thread.description.trim().isNotEmpty) ...<Widget>[
              const SizedBox(height: 6),
              Text(
                thread.description.trim(),
                style: TextStyle(
                  fontSize: 12.5,
                  height: 1.45,
                  color: t.mutedForeground,
                ),
              ),
            ],
          ],
          const SizedBox(height: 10),
          Container(height: 1, color: t.border),
          const SizedBox(height: 10),
          Flexible(
            child: SingleChildScrollView(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: <Widget>[
                  if (thread.thinkingPreview.trim().isNotEmpty) ...<Widget>[
                    _CollapsibleThinkingSection(
                      tokens: t,
                      thinkingText: thread.thinkingPreview.trim(),
                    ),
                    const SizedBox(height: 10),
                  ],
                  if (thread.messages.isNotEmpty) ...<Widget>[
                    _buildCollaborationMessages(t, thread.messages),
                    const SizedBox(height: 12),
                  ],
                  if (thread.items.isEmpty &&
                      thread.messages.isEmpty &&
                      thread.thinkingPreview.trim().isEmpty)
                    Padding(
                      padding: const EdgeInsets.symmetric(vertical: 20),
                      child: Center(
                        child: Text(
                          thread.isRunning ? '子代理正在准备执行步骤…' : '该子代理暂无详细输出记录',
                          style: TextStyle(
                            fontSize: 13,
                            color: t.mutedForeground,
                          ),
                        ),
                      ),
                    )
                  else
                    ...thread.items.map(
                      (item) => Padding(
                        padding: const EdgeInsets.only(bottom: 10),
                        child: _buildTimelineNode(t, item),
                      ),
                    ),
                ],
              ),
            ),
          ),
          if (canStop) ...<Widget>[
            const SizedBox(height: 12),
            GestureDetector(
              key: ValueKey<String>('cancel_subagent_${thread.subagentId}'),
              onTap: isCancelling
                  ? null
                  : () => onCancelSubagent!(thread.subagentId),
              child: Container(
                width: double.infinity,
                height: 38,
                alignment: Alignment.center,
                decoration: BoxDecoration(
                  color: t.destructiveSoft,
                  borderRadius: BorderRadius.circular(MobileRadii.pill),
                ),
                child: Row(
                  mainAxisSize: MainAxisSize.min,
                  children: <Widget>[
                    VerdorIcon(
                      VerdorIconKind.stop,
                      size: 13,
                      color: isCancelling ? t.mutedForeground : t.destructive,
                    ),
                    const SizedBox(width: 6),
                    Text(
                      isCancelling ? '正在停止子代理…' : '停止该子代理',
                      style: TextStyle(
                        fontSize: 13,
                        fontWeight: FontWeight.w600,
                        color: isCancelling ? t.mutedForeground : t.destructive,
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ],
        ],
      ),
    );
  }

  // ==============================
  // 私有状态徽标、协作消息与时间线节点复用构建
  // ==============================

  Widget _buildStatusBadge(PaperInkTokens t) {
    final s = thread.state.trim().toLowerCase();
    final (label, bg, fg) = switch (s) {
      'running' ||
      'in_progress' ||
      'active' => ('运行中', t.emphasisSoft, t.emphasis),
      'completed' || 'succeeded' || 'done' => ('已完成', t.doneSoft, t.done),
      'failed' || 'error' => ('执行失败', t.destructiveSoft, t.destructive),
      'cancelled' ||
      'canceled' ||
      'aborted' => ('已停止', t.secondary, t.mutedForeground),
      _ => (thread.statusLabel, t.secondary, t.mutedForeground),
    };
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 3),
      decoration: BoxDecoration(
        color: bg,
        borderRadius: BorderRadius.circular(MobileRadii.pill),
      ),
      child: Text(
        label,
        style: TextStyle(fontSize: 11, fontWeight: FontWeight.w600, color: fg),
      ),
    );
  }

  Widget _buildCollaborationMessages(
    PaperInkTokens t,
    List<SubagentMessageRecord> messages,
  ) {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(11),
      decoration: BoxDecoration(
        color: t.sidebar,
        borderRadius: BorderRadius.circular(MobileRadii.ctrl),
        border: Border.all(color: t.border),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: <Widget>[
          Text(
            '协作通信记录 · ${messages.length} 条',
            style: TextStyle(
              fontSize: 11.5,
              fontWeight: FontWeight.w600,
              color: t.mutedForeground,
            ),
          ),
          const SizedBox(height: 6),
          ...List<Widget>.generate(messages.length, (idx) {
            final msg = messages[idx];
            final isOutgoing = msg.senderSubagentId == thread.subagentId;
            final directionLabel = isOutgoing ? '汇报进展' : '接收任务指示';
            return Padding(
              padding: EdgeInsets.only(
                bottom: idx == messages.length - 1 ? 0 : 7,
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: <Widget>[
                  Text(
                    directionLabel,
                    style: TextStyle(
                      fontSize: 11,
                      fontWeight: FontWeight.w600,
                      color: isOutgoing ? t.emphasis : t.lapis,
                    ),
                  ),
                  const SizedBox(height: 2),
                  Text(
                    msg.content.trim(),
                    style: TextStyle(
                      fontSize: 12.5,
                      height: 1.45,
                      color: t.foreground,
                    ),
                  ),
                ],
              ),
            );
          }),
        ],
      ),
    );
  }

  Widget _buildTimelineNode(PaperInkTokens t, TimelineItem item) {
    return switch (item) {
      AssistantMarkdownItem(:final markdown) => MarkdownRenderer(
        tokens: t,
        markdown: markdown,
      ),
      ProcessTraceGroupItem(
        :final summary,
        :final steps,
        :final diffAdditions,
        :final diffDeletions,
        :final checkpointLabel,
        :final checkpointHash,
      ) =>
        ProcessTraceRenderer(
          tokens: t,
          summary: summary,
          steps: steps,
          diffAdditions: diffAdditions,
          diffDeletions: diffDeletions,
          checkpointLabel: checkpointLabel,
          checkpointHash: checkpointHash,
        ),
      final NativeToolCardItem cardItem => NativeToolCardRenderer(
        tokens: t,
        item: cardItem,
      ),
      final QuickShellTimelineItem qsItem => QuickShellCardRenderer(
        tokens: t,
        item: qsItem,
      ),
      UserMessageItem(:final text, :final attachments) => Container(
        width: double.infinity,
        padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 9),
        decoration: BoxDecoration(
          color: t.secondary,
          borderRadius: BorderRadius.circular(MobileRadii.ctrl),
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: <Widget>[
            if (attachments.isNotEmpty) ...<Widget>[
              TimelineAttachmentStrip(tokens: t, attachments: attachments),
              const SizedBox(height: 6),
            ],
            Text(
              text,
              style: TextStyle(
                fontSize: 13.5,
                height: 1.5,
                color: t.foreground,
              ),
            ),
          ],
        ),
      ),
      SlashOutputTimelineItem(:final command, :final output, :final isError) =>
        Container(
          width: double.infinity,
          padding: const EdgeInsets.symmetric(horizontal: 11, vertical: 8),
          decoration: BoxDecoration(
            color: t.sidebar,
            borderRadius: BorderRadius.circular(MobileRadii.ctrl),
            border: Border.all(color: isError ? t.destructive : t.border),
          ),
          child: Text(
            '/$command\n$output'.trim(),
            style: TextStyle(
              fontSize: 12,
              fontFamily: 'monospace',
              color: isError ? t.destructive : t.mutedForeground,
            ),
          ),
        ),
    };
  }
}

// ==============================
// 私有可折叠思考摘要子组件
// ==============================

class _CollapsibleThinkingSection extends StatefulWidget {
  const _CollapsibleThinkingSection({
    required this.tokens,
    required this.thinkingText,
  });

  final PaperInkTokens tokens; // 当前双配色四态主题令牌。
  final String thinkingText; // 子代理最新思考摘要片段。

  @override
  State<_CollapsibleThinkingSection> createState() =>
      _CollapsibleThinkingSectionState();
}

class _CollapsibleThinkingSectionState
    extends State<_CollapsibleThinkingSection> {
  bool _expanded = false;

  @override
  Widget build(BuildContext context) {
    final t = widget.tokens;
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.symmetric(horizontal: 11, vertical: 8),
      decoration: BoxDecoration(
        color: t.sidebar,
        borderRadius: BorderRadius.circular(MobileRadii.ctrl),
        border: Border.all(color: t.border),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: <Widget>[
          GestureDetector(
            behavior: HitTestBehavior.opaque,
            onTap: () => setState(() => _expanded = !_expanded),
            child: Row(
              children: <Widget>[
                VerdorIcon(
                  VerdorIconKind.sparkles,
                  size: 13,
                  color: t.mutedForeground,
                ),
                const SizedBox(width: 6),
                Expanded(
                  child: Text(
                    _expanded ? '收起思考过程' : '查看思考摘要',
                    style: TextStyle(
                      fontSize: 12,
                      fontWeight: FontWeight.w600,
                      color: t.mutedForeground,
                    ),
                  ),
                ),
                VerdorIcon(
                  _expanded
                      ? VerdorIconKind.chevronUp
                      : VerdorIconKind.chevronDown,
                  size: 13,
                  color: t.mutedForeground,
                ),
              ],
            ),
          ),
          if (_expanded) ...<Widget>[
            const SizedBox(height: 6),
            Text(
              widget.thinkingText,
              style: TextStyle(
                fontSize: 12,
                height: 1.5,
                color: t.mutedForeground,
              ),
            ),
          ],
        ],
      ),
    );
  }
}
