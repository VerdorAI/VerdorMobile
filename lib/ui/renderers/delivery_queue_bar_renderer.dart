/// 运行中会话双车道待发消息队列管理条渲染器（纯 `package:flutter/widgets.dart`）。
///
/// 依据 `design/0054`、`design/0083`、`design/0096` 与 `spec/0007`：
/// - 消费 [DeliveryQueueSnapshot]，当队列无待发项、无异常且未处于暂停态时自动返回 `SizedBox.shrink()`；
/// - 展开后分为「插队纠偏」与「排队待发」双栏，顶部提供全队列级「暂停队列 / 继续发送」与「清空队列」；
/// - 严格执行宿主托管边界：对 `!item.isHostManaged`（`deliveryId == null` 的引擎内生项）
///   仅展示「引擎处理中」静态徽标，严禁渲染撤回、移至队首或立即插队操作按钮。
library;

import 'package:flutter/widgets.dart';
import 'package:verdor_mobile/domain/session/delivery_queue_models.dart';
import 'package:verdor_mobile/ui/icons/verdor_icons.dart';
import 'package:verdor_mobile/ui/theme/paper_ink_tokens.dart';

/// 双车道待发队列状态与操作面板组件。
///
/// 适用于停靠在输入舱上方，要求父级提供有限水平宽度约束。
class DeliveryQueueBarRenderer extends StatefulWidget {
  /// 构造双车道队列管理条。
  const DeliveryQueueBarRenderer({
    super.key,
    required this.tokens,
    required this.queue,
    this.isMutating = false,
    this.onTogglePause,
    this.onWithdraw,
    this.onPromote,
    this.onInsertNow,
    this.onDispatchNow,
    this.onAcknowledgeIssue,
    this.onClearAll,
  });

  /// 当前生效的双配色四态主题令牌。
  final PaperInkTokens tokens;

  /// 当前会话权威双车道待发队列快照。
  final DeliveryQueueSnapshot queue;

  /// 是否正在提交队列变更命令（为 `true` 时锁定按钮防止并发乐观锁冲突）。
  final bool isMutating;

  /// 切换全队列暂停或继续发送的回调。
  final VoidCallback? onTogglePause;

  /// 撤回单条宿主托管待发消息并恢复至输入草稿的回调。
  final ValueChanged<MobileQueuedDelivery>? onWithdraw;

  /// 将指定 `deliveryId` 移至当前车道队首的回调。
  final ValueChanged<String>? onPromote;

  /// 将指定 `deliveryId` 转为当前回合立即插队的回调。
  final ValueChanged<String>? onInsertNow;

  /// 立即派发指定 `deliveryId` 的可选回调。
  final ValueChanged<String>? onDispatchNow;

  /// 确认并消解指定 `deliveryId` 异常提示的回调。
  final ValueChanged<String>? onAcknowledgeIssue;

  /// 清空全部宿主待发消息队列的回调。
  final VoidCallback? onClearAll;

  @override
  State<DeliveryQueueBarRenderer> createState() =>
      _DeliveryQueueBarRendererState();
}

// ==============================
// 私有双车道折叠状态与单条托管门控构建
// ==============================

class _DeliveryQueueBarRendererState extends State<DeliveryQueueBarRenderer> {
  bool _expanded = true;

  @override
  Widget build(BuildContext context) {
    final q = widget.queue;
    final hasPendingItems = q.steering.isNotEmpty || q.followUp.isNotEmpty;
    if (!hasPendingItems && q.issues.isEmpty && !q.paused) {
      return const SizedBox.shrink();
    }

    final t = widget.tokens;
    final headerTitle = q.paused
        ? (hasPendingItems ? '队列已暂停 · 共 ${q.totalCount} 条待发' : '队列已暂停')
        : (hasPendingItems
              ? '待发队列 · 共 ${q.totalCount} 条'
              : '发送提醒 · ${q.issues.length} 条');

    return Container(
      key: const ValueKey<String>('delivery_queue_bar_root'),
      margin: const EdgeInsets.symmetric(horizontal: 10),
      padding: const EdgeInsets.fromLTRB(12, 9, 12, 9),
      decoration: BoxDecoration(
        color: t.card,
        borderRadius: BorderRadius.circular(MobileRadii.card),
        border: Border.all(
          color: q.paused || q.issues.isNotEmpty ? t.amberBorder : t.border,
        ),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        mainAxisSize: MainAxisSize.min,
        children: <Widget>[
          Row(
            children: <Widget>[
              Expanded(
                child: GestureDetector(
                  key: const ValueKey<String>('delivery_queue_toggle_expand'),
                  behavior: HitTestBehavior.opaque,
                  onTap: () => setState(() => _expanded = !_expanded),
                  child: Row(
                    children: <Widget>[
                      VerdorIcon(
                        q.paused ? VerdorIconKind.pause : VerdorIconKind.layers,
                        size: 13.5,
                        color: q.paused ? t.amber : t.emphasis,
                      ),
                      const SizedBox(width: 6),
                      Flexible(
                        child: Text(
                          headerTitle,
                          maxLines: 1,
                          overflow: TextOverflow.ellipsis,
                          style: TextStyle(
                            fontSize: 12.5,
                            fontWeight: FontWeight.w600,
                            color: q.paused ? t.amber : t.foreground,
                          ),
                        ),
                      ),
                      const SizedBox(width: 4),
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
              ),
              if (widget.onTogglePause != null) ...<Widget>[
                const SizedBox(width: 6),
                _buildActionChip(
                  t,
                  key: const ValueKey<String>('delivery_queue_pause_resume'),
                  icon: q.paused ? VerdorIconKind.play : VerdorIconKind.pause,
                  label: q.paused ? '继续发送' : '暂停队列',
                  highlight: q.paused,
                  onTap: widget.isMutating ? null : widget.onTogglePause,
                ),
              ],
              if (hasPendingItems && widget.onClearAll != null) ...<Widget>[
                const SizedBox(width: 6),
                _buildActionChip(
                  t,
                  key: const ValueKey<String>('delivery_queue_clear_all'),
                  label: '清空队列',
                  destructive: true,
                  onTap: widget.isMutating ? null : widget.onClearAll,
                ),
              ],
            ],
          ),
          if (_expanded) ...<Widget>[
            const SizedBox(height: 8),
            ConstrainedBox(
              constraints: const BoxConstraints(maxHeight: 220),
              child: SingleChildScrollView(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: <Widget>[
                    if (q.issues.isNotEmpty) ...<Widget>[
                      ...q.issues.map((issue) => _buildIssueRow(t, issue)),
                      if (hasPendingItems) const SizedBox(height: 6),
                    ],
                    _buildLaneSection(
                      t,
                      title: '插队纠偏',
                      emptyHint: '暂无插队消息',
                      items: q.steering,
                    ),
                    const SizedBox(height: 8),
                    _buildLaneSection(
                      t,
                      title: '排队待发',
                      emptyHint: '暂无排队消息',
                      items: q.followUp,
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

  Widget _buildIssueRow(PaperInkTokens t, MobileDeliveryIssue issue) {
    return Container(
      margin: const EdgeInsets.only(bottom: 6),
      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 7),
      decoration: BoxDecoration(
        color: t.amberSoft,
        borderRadius: BorderRadius.circular(MobileRadii.ctrl - 2),
        border: Border.all(color: t.amberBorder),
      ),
      child: Row(
        children: <Widget>[
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: <Widget>[
                Text(
                  issue.text.trim().isNotEmpty ? issue.text.trim() : '待发消息投递受阻',
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                  style: TextStyle(
                    fontSize: 12,
                    fontWeight: FontWeight.w600,
                    color: t.amber,
                  ),
                ),
                if (issue.state.trim().isNotEmpty) ...<Widget>[
                  const SizedBox(height: 2),
                  Text(
                    issue.state.trim(),
                    maxLines: 2,
                    overflow: TextOverflow.ellipsis,
                    style: TextStyle(fontSize: 11, color: t.foreground),
                  ),
                ],
              ],
            ),
          ),
          if (widget.onAcknowledgeIssue != null) ...<Widget>[
            const SizedBox(width: 8),
            _buildActionChip(
              t,
              key: ValueKey<String>('ack_issue_${issue.deliveryId}'),
              label: '知道了',
              onTap: widget.isMutating
                  ? null
                  : () => widget.onAcknowledgeIssue!(issue.deliveryId),
            ),
          ],
        ],
      ),
    );
  }

  Widget _buildLaneSection(
    PaperInkTokens t, {
    required String title,
    required String emptyHint,
    required List<MobileQueuedDelivery> items,
  }) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: <Widget>[
        Row(
          children: <Widget>[
            Text(
              title,
              style: TextStyle(
                fontSize: 11.5,
                fontWeight: FontWeight.w600,
                color: t.mutedForeground,
              ),
            ),
            const SizedBox(width: 6),
            Text(
              '${items.length}',
              style: TextStyle(
                fontSize: 11,
                fontFamily: 'monospace',
                color: t.mutedForeground,
              ),
            ),
          ],
        ),
        const SizedBox(height: 4),
        if (items.isEmpty)
          Text(
            emptyHint,
            style: TextStyle(fontSize: 11.5, color: t.mutedForeground),
          )
        else
          ...List<Widget>.generate(items.length, (idx) {
            return Padding(
              padding: EdgeInsets.only(bottom: idx == items.length - 1 ? 0 : 6),
              child: _buildQueueItemTile(t, items[idx], idx),
            );
          }),
      ],
    );
  }

  Widget _buildQueueItemTile(
    PaperInkTokens t,
    MobileQueuedDelivery item,
    int index,
  ) {
    final hostManaged = item.isHostManaged;
    final deliveryId = item.deliveryId ?? '';
    final attachmentCount = item.localAttachmentCount;

    return Container(
      key: ValueKey<String>(
        hostManaged
            ? 'queued_item_$deliveryId'
            : 'queued_engine_item_${item.lane}_$index',
      ),
      width: double.infinity,
      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 8),
      decoration: BoxDecoration(
        color: t.sidebar,
        borderRadius: BorderRadius.circular(MobileRadii.ctrl - 2),
        border: Border.all(color: t.border),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: <Widget>[
          Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: <Widget>[
              Expanded(
                child: Text(
                  item.prompt.trim().isNotEmpty
                      ? item.prompt.trim()
                      : '（附带媒体消息）',
                  maxLines: 2,
                  overflow: TextOverflow.ellipsis,
                  style: TextStyle(
                    fontSize: 12.5,
                    height: 1.4,
                    color: t.foreground,
                  ),
                ),
              ),
              if (attachmentCount != null && attachmentCount > 0) ...<Widget>[
                const SizedBox(width: 6),
                Container(
                  padding: const EdgeInsets.symmetric(
                    horizontal: 6,
                    vertical: 2,
                  ),
                  decoration: BoxDecoration(
                    color: t.lapisSoft,
                    borderRadius: BorderRadius.circular(MobileRadii.micro),
                  ),
                  child: Text(
                    '$attachmentCount 个附件',
                    style: TextStyle(
                      fontSize: 10.5,
                      fontWeight: FontWeight.w600,
                      color: t.lapis,
                    ),
                  ),
                ),
              ],
              if (!hostManaged) ...<Widget>[
                const SizedBox(width: 6),
                Container(
                  padding: const EdgeInsets.symmetric(
                    horizontal: 7,
                    vertical: 2.5,
                  ),
                  decoration: BoxDecoration(
                    color: t.emphasisSoft,
                    borderRadius: BorderRadius.circular(MobileRadii.micro),
                  ),
                  child: Text(
                    '引擎处理中',
                    style: TextStyle(
                      fontSize: 10.5,
                      fontWeight: FontWeight.w600,
                      color: t.emphasis,
                    ),
                  ),
                ),
              ],
            ],
          ),
          // 铁律：仅宿主托管项（isHostManaged == true）可渲染单条操控按钮；无 ID 引擎内生项严禁展示操作按钮。
          if (hostManaged) ...<Widget>[
            const SizedBox(height: 7),
            Wrap(
              spacing: 6,
              runSpacing: 6,
              children: <Widget>[
                _buildActionChip(
                  t,
                  key: ValueKey<String>('queue_insert_now_$deliveryId'),
                  label: '立即插队',
                  highlight: true,
                  onTap: widget.isMutating || widget.onInsertNow == null
                      ? null
                      : () => widget.onInsertNow!(deliveryId),
                ),
                _buildActionChip(
                  t,
                  key: ValueKey<String>('queue_promote_$deliveryId'),
                  label: '移至队首',
                  onTap: widget.isMutating || widget.onPromote == null
                      ? null
                      : () => widget.onPromote!(deliveryId),
                ),
                if (widget.onDispatchNow != null)
                  _buildActionChip(
                    t,
                    key: ValueKey<String>('queue_dispatch_now_$deliveryId'),
                    label: '立即发送',
                    onTap: widget.isMutating
                        ? null
                        : () => widget.onDispatchNow!(deliveryId),
                  ),
                _buildActionChip(
                  t,
                  key: ValueKey<String>('queue_withdraw_$deliveryId'),
                  label: '撤回修改',
                  onTap: widget.isMutating || widget.onWithdraw == null
                      ? null
                      : () => widget.onWithdraw!(item),
                ),
              ],
            ),
          ],
        ],
      ),
    );
  }

  Widget _buildActionChip(
    PaperInkTokens t, {
    Key? key,
    VerdorIconKind? icon,
    required String label,
    VoidCallback? onTap,
    bool highlight = false,
    bool destructive = false,
  }) {
    final enabled = onTap != null;
    final bg = destructive
        ? t.destructiveSoft
        : (highlight ? t.emphasisSoft : t.secondary);
    final fg = !enabled
        ? t.mutedForeground
        : (destructive
              ? t.destructive
              : (highlight ? t.emphasis : t.foreground));

    return GestureDetector(
      key: key,
      onTap: onTap,
      child: Container(
        padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
        decoration: BoxDecoration(
          color: bg,
          borderRadius: BorderRadius.circular(MobileRadii.micro),
        ),
        child: Row(
          mainAxisSize: MainAxisSize.min,
          children: <Widget>[
            if (icon != null) ...<Widget>[
              VerdorIcon(icon, size: 11, color: fg),
              const SizedBox(width: 4),
            ],
            Text(
              label,
              style: TextStyle(
                fontSize: 11,
                fontWeight: FontWeight.w600,
                color: fg,
              ),
            ),
          ],
        ),
      ),
    );
  }
}
