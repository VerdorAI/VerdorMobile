/// 插件宿主写操作审批卡片渲染器（纯 `package:flutter/widgets.dart`，跨三端 100% 一致）。
///
/// 依据 `design/0083`、`design/0096`、`spec/0005` 与 `spec/0007`：
/// - 消费纯 Dart 领域模型 [PendingPluginApproval]，以自然中文呈现插件名称、写操作分类、
///   目标路径摘要与可选原因说明，严禁裸露内部动作枚举码；
/// - 当附带 `previewDiff` 时提供可展开/收起的单栏 Unified Diff 代码块（`+` 新增绿 / `-` 删除红）；
/// - 结合 [PendingPluginApproval.isActionableAt] 自动收敛已批准、已拒绝、已撤销或已过期回执。
library;

import 'package:flutter/widgets.dart';
import 'package:verdor_mobile/domain/approval/plugin_approval_models.dart';
import 'package:verdor_mobile/ui/icons/verdor_icons.dart';
import 'package:verdor_mobile/ui/theme/paper_ink_tokens.dart';

/// 插件写操作审批交互卡片组件。
///
/// 要求父级布局提供有限水平宽度约束；内部仅维护 `previewDiff` 代码预览展开状态。
class PluginApprovalCardRenderer extends StatefulWidget {
  /// 构造插件宿主写操作审批卡。
  const PluginApprovalCardRenderer({
    super.key,
    required this.tokens,
    required this.approval,
    this.nowMs,
    this.onDecide,
  });

  /// 当前生效的双配色四态主题令牌。
  final PaperInkTokens tokens;

  /// 待展示的插件写操作审批模型。
  final PendingPluginApproval approval;

  /// 可选当前毫秒时间戳（供确定性过期判定与组件测试注入）。
  final int? nowMs;

  /// 用户点击「批准执行」或「拒绝」时的回调。
  final void Function(
    String approvalId, {
    required bool approve,
    String reason,
  })?
  onDecide;

  @override
  State<PluginApprovalCardRenderer> createState() =>
      _PluginApprovalCardRendererState();
}

// ==============================
// 私有插件审批卡折叠状态与 Diff 构建
// ==============================

class _PluginApprovalCardRendererState
    extends State<PluginApprovalCardRenderer> {
  bool _diffExpanded = true;

  @override
  Widget build(BuildContext context) {
    final t = widget.tokens;
    final item = widget.approval;
    final actionable = item.isActionableAt(nowMs: widget.nowMs);
    final pluginTitle = item.pluginDisplayName.trim().isNotEmpty
        ? item.pluginDisplayName.trim()
        : '扩展能力';

    return Container(
      key: ValueKey<String>('plugin_approval_card_${item.approvalId}'),
      padding: const EdgeInsets.all(15),
      decoration: BoxDecoration(
        color: t.card,
        borderRadius: BorderRadius.circular(MobileRadii.card),
        border: Border.all(color: actionable ? t.amberBorder : t.border),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: <Widget>[
          Row(
            children: <Widget>[
              VerdorIcon(
                VerdorIconKind.shield,
                size: 14.5,
                color: actionable ? t.amber : t.mutedForeground,
              ),
              const SizedBox(width: 6),
              Expanded(
                child: Text(
                  '扩展请求 · $pluginTitle',
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                  style: TextStyle(
                    fontSize: 12,
                    fontWeight: FontWeight.w600,
                    color: t.mutedForeground,
                  ),
                ),
              ),
              Container(
                padding: const EdgeInsets.symmetric(
                  horizontal: 7,
                  vertical: 2.5,
                ),
                decoration: BoxDecoration(
                  color: t.lapisSoft,
                  borderRadius: BorderRadius.circular(MobileRadii.micro),
                ),
                child: Text(
                  item.actionKindLabel,
                  style: TextStyle(
                    fontSize: 10.5,
                    fontWeight: FontWeight.w600,
                    color: t.lapis,
                  ),
                ),
              ),
            ],
          ),
          const SizedBox(height: 8),
          Text(
            '请求${item.actionKindLabel}',
            style: TextStyle(
              fontSize: 15,
              fontWeight: FontWeight.w600,
              color: t.foreground,
            ),
          ),
          if (item.targetSummary.trim().isNotEmpty) ...<Widget>[
            const SizedBox(height: 8),
            Container(
              width: double.infinity,
              padding: const EdgeInsets.symmetric(horizontal: 11, vertical: 8),
              decoration: BoxDecoration(
                color: t.sidebar,
                borderRadius: BorderRadius.circular(MobileRadii.ctrl - 2),
                border: Border.all(color: t.border),
              ),
              child: Text(
                item.targetSummary.trim(),
                style: TextStyle(
                  fontSize: 12,
                  fontFamily: 'monospace',
                  color: t.foreground,
                ),
              ),
            ),
          ],
          if (item.reason.trim().isNotEmpty) ...<Widget>[
            const SizedBox(height: 7),
            Text(
              item.reason.trim(),
              style: TextStyle(
                fontSize: 12.5,
                height: 1.45,
                color: t.mutedForeground,
              ),
            ),
          ],
          if (item.hasPreviewDiff) ...<Widget>[
            const SizedBox(height: 10),
            _buildDiffPreviewSection(t, item.previewDiff),
          ],
          const SizedBox(height: 12),
          if (actionable)
            Row(
              children: <Widget>[
                Expanded(
                  child: GestureDetector(
                    key: ValueKey<String>(
                      'plugin_approval_deny_${item.approvalId}',
                    ),
                    onTap: widget.onDecide == null
                        ? null
                        : () => widget.onDecide!(
                            item.approvalId,
                            approve: false,
                            reason: '用户已拒绝该扩展写入请求',
                          ),
                    child: Container(
                      height: 38,
                      alignment: Alignment.center,
                      decoration: BoxDecoration(
                        color: t.destructiveSoft,
                        borderRadius: BorderRadius.circular(MobileRadii.pill),
                      ),
                      child: Text(
                        '拒绝',
                        style: TextStyle(
                          fontSize: 13,
                          fontWeight: FontWeight.w600,
                          color: t.destructive,
                        ),
                      ),
                    ),
                  ),
                ),
                const SizedBox(width: 8),
                Expanded(
                  flex: 2,
                  child: GestureDetector(
                    key: ValueKey<String>(
                      'plugin_approval_approve_${item.approvalId}',
                    ),
                    onTap: widget.onDecide == null
                        ? null
                        : () =>
                              widget.onDecide!(item.approvalId, approve: true),
                    child: Container(
                      height: 38,
                      alignment: Alignment.center,
                      decoration: BoxDecoration(
                        color: t.primary,
                        borderRadius: BorderRadius.circular(MobileRadii.pill),
                      ),
                      child: Text(
                        '批准执行',
                        style: TextStyle(
                          fontSize: 13.5,
                          fontWeight: FontWeight.w600,
                          color: t.primaryForeground,
                        ),
                      ),
                    ),
                  ),
                ),
              ],
            )
          else
            _buildStatusReceipt(t, item),
        ],
      ),
    );
  }

  Widget _buildDiffPreviewSection(PaperInkTokens t, String rawDiff) {
    final lines = rawDiff.trimRight().split('\n');
    return Container(
      width: double.infinity,
      decoration: BoxDecoration(
        color: t.sidebar,
        borderRadius: BorderRadius.circular(MobileRadii.ctrl),
        border: Border.all(color: t.border),
      ),
      clipBehavior: Clip.antiAlias,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: <Widget>[
          GestureDetector(
            behavior: HitTestBehavior.opaque,
            onTap: () => setState(() => _diffExpanded = !_diffExpanded),
            child: Padding(
              padding: const EdgeInsets.symmetric(horizontal: 11, vertical: 8),
              child: Row(
                children: <Widget>[
                  VerdorIcon(
                    VerdorIconKind.fileCode,
                    size: 13.5,
                    color: t.emphasis,
                  ),
                  const SizedBox(width: 6),
                  Expanded(
                    child: Text(
                      _diffExpanded ? '收起变更预览' : '展开变更预览',
                      style: TextStyle(
                        fontSize: 12,
                        fontWeight: FontWeight.w600,
                        color: t.emphasis,
                      ),
                    ),
                  ),
                  VerdorIcon(
                    _diffExpanded
                        ? VerdorIconKind.chevronUp
                        : VerdorIconKind.chevronDown,
                    size: 13.5,
                    color: t.mutedForeground,
                  ),
                ],
              ),
            ),
          ),
          if (_diffExpanded) ...<Widget>[
            Container(height: 1, color: t.border),
            ConstrainedBox(
              constraints: const BoxConstraints(maxHeight: 200),
              child: SingleChildScrollView(
                child: SingleChildScrollView(
                  scrollDirection: Axis.horizontal,
                  child: Padding(
                    padding: const EdgeInsets.symmetric(vertical: 6),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: lines
                          .map((line) {
                            final isAdd =
                                line.startsWith('+') && !line.startsWith('+++');
                            final isDel =
                                line.startsWith('-') && !line.startsWith('---');
                            final isHunk = line.startsWith('@@');
                            final bg = isAdd
                                ? t.diffAddBg
                                : (isDel
                                      ? t.diffDelBg
                                      : const Color(0x00000000));
                            final fg = isAdd
                                ? t.diffAddFg
                                : (isDel
                                      ? t.diffDelFg
                                      : (isHunk
                                            ? t.mutedForeground
                                            : t.foreground));
                            return Container(
                              color: bg,
                              padding: const EdgeInsets.symmetric(
                                horizontal: 11,
                                vertical: 1.5,
                              ),
                              child: Text(
                                line,
                                style: TextStyle(
                                  fontSize: 11.5,
                                  height: 1.5,
                                  fontFamily: 'monospace',
                                  color: fg,
                                ),
                              ),
                            );
                          })
                          .toList(growable: false),
                    ),
                  ),
                ),
              ),
            ),
          ],
        ],
      ),
    );
  }

  Widget _buildStatusReceipt(PaperInkTokens t, PendingPluginApproval item) {
    final (icon, text, color) = switch (item.lifecycle) {
      PluginApprovalLifecycle.approved => (
        VerdorIconKind.check,
        '已批准执行',
        t.done,
      ),
      PluginApprovalLifecycle.denied => (
        VerdorIconKind.close,
        '已拒绝该扩展操作',
        t.destructive,
      ),
      PluginApprovalLifecycle.revoked => (
        VerdorIconKind.close,
        '该扩展请求已撤销',
        t.mutedForeground,
      ),
      PluginApprovalLifecycle.expired || PluginApprovalLifecycle.pending => (
        VerdorIconKind.shield,
        '该审批请求已过期',
        t.amber,
      ),
    };
    return Row(
      children: <Widget>[
        VerdorIcon(icon, size: 14, color: color),
        const SizedBox(width: 6),
        Expanded(
          child: Text(
            text,
            style: TextStyle(
              fontSize: 12.5,
              fontWeight: FontWeight.w600,
              color: color,
            ),
          ),
        ),
      ],
    );
  }
}
