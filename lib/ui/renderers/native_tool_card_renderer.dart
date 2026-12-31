/// 幽篁移动端原生内置工具与开放插件强类型微卡渲染器（纯 `package:flutter/widgets.dart`，跨三端 100% 一致）。
///
/// 依据 `design/0093`、`design/0097`、`design/0062`、`design/0083`、`spec/0007` 与 `spec/0015`：
/// - 严格仅依赖轻量 `package:flutter/widgets.dart` 与双配色四态令牌 [VerdorThemeTokens]
///   （琴漆朱批 × 月下竹影明暗四态，零硬编码裸色、零 `material_ui` / `cupertino_ui` / WebView）；
/// - 通过 Dart 3 穷举 `switch` 按 [NativeToolCardModel] 精确呈现产物（含 `preparing` 占位、
///   恢复、删除与冲突）、浏览器（含 `temporary_release` 琥珀人工协助提示条与截屏摘要）、
///   评论、C5 脱敏桌面控制、协作子会话、开放插件强类型动作卡（[PluginNativeToolCard]，含语义头、
///   徽标、键值摘要、默认折叠的只读紧凑 SDUI 详情区与受控动作胶囊按钮）与通用扩展微卡。
library;

import 'package:flutter/widgets.dart';
import 'package:verdor_mobile/domain/sdui/plugin_window_models.dart';
import 'package:verdor_mobile/domain/timeline/timeline_models.dart';
import 'package:verdor_mobile/ui/icons/verdor_icons.dart';
import 'package:verdor_mobile/ui/renderers/sdui_card_renderer.dart';
import 'package:verdor_mobile/ui/theme/paper_ink_tokens.dart';

/// 移动端高信号原生内置工具微卡组件。
///
/// 消费纯 Dart 领域节点 [NativeToolCardItem]，所有交互均通过可选回调向外委托，
/// 保持纯展示组件零业务状态耦合。
class NativeToolCardRenderer extends StatelessWidget {
  /// 构造原生内置工具微卡渲染器。
  const NativeToolCardRenderer({
    super.key,
    required this.tokens,
    required this.item,
    this.onTapArtifact,
    this.onTapBrowser,
    this.onTapComment,
    this.onTapSubsession,
    this.onTapPluginAction,
  });

  /// 当前生效的双配色四态主题令牌（`design/0083`）。
  final VerdorThemeTokens tokens;

  /// 待渲染的原生内置工具时间线节点。
  final NativeToolCardItem item;

  /// 点击已就绪产物微卡时的回调（`preparing` 或已删除状态下自动禁用）。
  final ValueChanged<ArtifactNativeToolCard>? onTapArtifact;

  /// 点击浏览器微卡时的回调。
  final ValueChanged<BrowserNativeToolCard>? onTapBrowser;

  /// 点击评论微卡时的回调。
  final ValueChanged<CommentNativeToolCard>? onTapComment;

  /// 点击可跳转协作子会话微卡时的回调。
  final ValueChanged<SubsessionNativeToolCard>? onTapSubsession;

  /// 点击开放插件强类型动作卡受控按钮时的纯展示委托回调（缺省时动作胶囊降级为只读态）。
  final void Function(
    PluginNativeToolCard card,
    PluginToolActionModel action,
  )?
  onTapPluginAction;

  @override
  Widget build(BuildContext context) {
    final t = tokens;
    return switch (item.card) {
      final ArtifactNativeToolCard card => _buildArtifactCard(t, card),
      final BrowserNativeToolCard card => _buildBrowserCard(t, card),
      final CommentNativeToolCard card => _buildCommentCard(t, card),
      final ComputerNativeToolCard card => _buildComputerCard(t, card),
      final SubsessionNativeToolCard card => _buildSubsessionCard(t, card),
      final PluginNativeToolCard card => _buildPluginCard(t, card),
      final GenericNativeToolCard card => _buildGenericCard(t, card),
    };
  }

  // ==============================
  // 私有各领域微卡构建方法
  // ==============================

  Widget _buildArtifactCard(VerdorThemeTokens t, ArtifactNativeToolCard card) {
    final isPreparing =
        card.phase == NativeToolPhase.preparing ||
        (!card.isInteractiveReady && !card.deleted && !card.phase.isTerminal);
    final canTap = card.isInteractiveReady && onTapArtifact != null;
    final actionHeading = _artifactActionLabel(card);
    final titleText = card.title.trim().isNotEmpty
        ? card.title.trim()
        : '未命名产物';

    final metaParts = <String>[
      if (card.version > 0) 'v${card.version}',
      if (card.changedPathsCount > 0)
        '变更 ${card.changedPathsCount} 个文件'
      else if (card.fileCount > 0)
        '${card.fileCount} 个文件',
      if (card.note.isNotEmpty) card.note,
    ];

    final cardBody = _buildCardShell(
      t,
      highlightAmber:
          card.conflict || card.phase == NativeToolPhase.waitingApproval,
      highlightDestructive:
          card.phase == NativeToolPhase.failed ||
          card.phase == NativeToolPhase.denied,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: <Widget>[
          _buildHeaderRow(
            t,
            icon: card.fileCount > 1
                ? VerdorIconKind.layers
                : VerdorIconKind.fileCode,
            iconColor: card.conflict
                ? t.amber
                : (card.deleted ? t.mutedForeground : t.emphasis),
            label: actionHeading,
            phase: card.phase,
            trailingChevron: canTap,
          ),
          const SizedBox(height: 6),
          Row(
            children: <Widget>[
              Expanded(
                child: Text(
                  titleText,
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                  style: TextStyle(
                    fontSize: 13.5,
                    fontWeight: FontWeight.w600,
                    color: card.deleted ? t.mutedForeground : t.foreground,
                    decoration: card.deleted
                        ? TextDecoration.lineThrough
                        : TextDecoration.none,
                    decorationColor: t.mutedForeground,
                  ),
                ),
              ),
              if (card.typeName.isNotEmpty) ...<Widget>[
                const SizedBox(width: 8),
                _buildPill(
                  label: card.typeName,
                  background: t.lapisSoft,
                  foreground: t.lapis,
                ),
              ],
            ],
          ),
          if (metaParts.isNotEmpty) ...<Widget>[
            const SizedBox(height: 5),
            Text(
              metaParts.join(' · '),
              maxLines: 2,
              overflow: TextOverflow.ellipsis,
              style: TextStyle(
                fontSize: 11.5,
                height: 1.4,
                color: t.mutedForeground,
              ),
            ),
          ],
          if (isPreparing) ...<Widget>[
            const SizedBox(height: 6),
            Text(
              '正在生成产物内容，完成后即可查看',
              style: TextStyle(fontSize: 11.5, color: t.emphasis),
            ),
          ],
          if (card.conflict) ...<Widget>[
            const SizedBox(height: 7),
            Container(
              key: ValueKey<String>('artifact_conflict_banner_${item.id}'),
              width: double.infinity,
              padding: const EdgeInsets.symmetric(horizontal: 9, vertical: 7),
              decoration: BoxDecoration(
                color: t.amberSoft,
                borderRadius: BorderRadius.circular(MobileRadii.ctrl - 2),
                border: Border.all(color: t.amberBorder),
              ),
              child: Text(
                card.latestVersion > 0
                    ? '检测到版本冲突，当前最新版本为 v${card.latestVersion}，请先同步最新内容。'
                    : '检测到版本冲突，请先同步最新内容后再继续更新。',
                style: TextStyle(
                  fontSize: 11.5,
                  height: 1.4,
                  fontWeight: FontWeight.w500,
                  color: t.amber,
                ),
              ),
            ),
          ],
        ],
      ),
    );

    if (!canTap) {
      return cardBody;
    }
    return GestureDetector(
      behavior: HitTestBehavior.opaque,
      onTap: () => onTapArtifact!(card),
      child: cardBody,
    );
  }

  Widget _buildBrowserCard(VerdorThemeTokens t, BrowserNativeToolCard card) {
    final waitingHuman = card.isWaitingHuman;
    final isError =
        card.phase == NativeToolPhase.failed ||
        card.phase == NativeToolPhase.denied;
    final canTap = onTapBrowser != null;

    final primarySummary = card.pageTitle.isNotEmpty
        ? card.pageTitle
        : (card.urlSummary.isNotEmpty ? card.urlSummary : card.targetLabel);

    final body = _buildCardShell(
      t,
      highlightAmber:
          waitingHuman || card.phase == NativeToolPhase.waitingApproval,
      highlightDestructive: isError,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: <Widget>[
          _buildHeaderRow(
            t,
            icon: VerdorIconKind.globe,
            iconColor: waitingHuman
                ? t.amber
                : (isError ? t.destructive : t.emphasis),
            label: _browserActionLabel(card),
            phase: card.phase,
            trailingChevron: canTap,
          ),
          if (card.displayHost.isNotEmpty ||
              card.previewOnly ||
              card.hasScreenshot) ...<Widget>[
            const SizedBox(height: 6),
            Wrap(
              spacing: 6,
              runSpacing: 4,
              children: <Widget>[
                if (card.displayHost.isNotEmpty)
                  _buildPill(
                    label: card.displayHost,
                    background: t.emphasisSoft,
                    foreground: t.emphasis,
                  ),
                if (card.previewOnly)
                  _buildPill(
                    label: '仅预览',
                    background: t.secondary,
                    foreground: t.mutedForeground,
                  ),
                if (card.hasScreenshot)
                  _buildPill(
                    label: '已截屏',
                    background: t.doneSoft,
                    foreground: t.done,
                  ),
              ],
            ),
          ],
          if (primarySummary.isNotEmpty) ...<Widget>[
            const SizedBox(height: 5),
            Text(
              primarySummary,
              maxLines: 2,
              overflow: TextOverflow.ellipsis,
              style: TextStyle(
                fontSize: 12.5,
                height: 1.4,
                color: t.foreground,
              ),
            ),
          ],
          if (waitingHuman) ...<Widget>[
            const SizedBox(height: 8),
            Container(
              key: ValueKey<String>('browser_waiting_human_${item.id}'),
              width: double.infinity,
              padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 8),
              decoration: BoxDecoration(
                color: t.amberSoft,
                borderRadius: BorderRadius.circular(MobileRadii.ctrl - 2),
                border: Border.all(color: t.amberBorder),
              ),
              child: Row(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: <Widget>[
                  Padding(
                    padding: const EdgeInsets.only(top: 1.5),
                    child: VerdorIcon(
                      VerdorIconKind.shield,
                      size: 13.5,
                      color: t.amber,
                    ),
                  ),
                  const SizedBox(width: 7),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: <Widget>[
                        Text(
                          '需要你在电脑端浏览器协助',
                          style: TextStyle(
                            fontSize: 12,
                            fontWeight: FontWeight.w600,
                            color: t.amber,
                          ),
                        ),
                        const SizedBox(height: 2),
                        Text(
                          card.releaseReason.isNotEmpty
                              ? card.releaseReason
                              : '请在已连接的电脑端浏览器完成验证或操作，完成后幽篁将自动继续。',
                          style: TextStyle(
                            fontSize: 11.5,
                            height: 1.4,
                            color: t.foreground,
                          ),
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            ),
          ],
          if (isError && !waitingHuman) ...<Widget>[
            const SizedBox(height: 6),
            Text(
              card.phase == NativeToolPhase.denied
                  ? '该浏览器操作未获授权，已停止执行。'
                  : '浏览器操作未能完成，可重试或前往电脑端查看页面状态。',
              style: TextStyle(
                fontSize: 11.5,
                height: 1.4,
                color: t.destructive,
              ),
            ),
          ],
        ],
      ),
    );

    if (!canTap) {
      return body;
    }
    return GestureDetector(
      behavior: HitTestBehavior.opaque,
      onTap: () => onTapBrowser!(card),
      child: body,
    );
  }

  Widget _buildCommentCard(VerdorThemeTokens t, CommentNativeToolCard card) {
    final canTap = onTapComment != null;
    final label = switch (card.action) {
      NativeToolCommentAction.reply =>
        card.phase.isTerminal ? '已回复评论' : '正在回复评论',
      NativeToolCommentAction.resolve => card.resolved ? '已解决评论讨论' : '更新评论状态',
      NativeToolCommentAction.read => '查看评论',
      NativeToolCommentAction.unknown => '评论操作',
    };
    final location = card.filePath.isNotEmpty
        ? (card.lineNumber > 0
              ? '${card.filePath}:${card.lineNumber}'
              : card.filePath)
        : (card.commentCount > 0 ? '共 ${card.commentCount} 条评论' : '会话评论记录');

    final body = _buildCardShell(
      t,
      highlightAmber: card.phase == NativeToolPhase.waitingApproval,
      highlightDestructive:
          card.phase == NativeToolPhase.failed ||
          card.phase == NativeToolPhase.denied,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: <Widget>[
          _buildHeaderRow(
            t,
            icon: VerdorIconKind.compose,
            iconColor: t.emphasis,
            label: label,
            phase: card.phase,
            trailingChevron: canTap,
          ),
          const SizedBox(height: 5),
          Text(
            location,
            maxLines: 1,
            overflow: TextOverflow.ellipsis,
            style: TextStyle(fontSize: 12.5, color: t.foreground),
          ),
        ],
      ),
    );

    if (!canTap) {
      return body;
    }
    return GestureDetector(
      behavior: HitTestBehavior.opaque,
      onTap: () => onTapComment!(card),
      child: body,
    );
  }

  Widget _buildComputerCard(VerdorThemeTokens t, ComputerNativeToolCard card) {
    final actionTitle = switch (card.action) {
      NativeToolComputerAction.status => '检查桌面控制状态',
      NativeToolComputerAction.listWindows => '查看桌面应用窗口',
      NativeToolComputerAction.selectWindow => '切换桌面应用窗口',
      NativeToolComputerAction.openApp => '打开桌面应用',
      NativeToolComputerAction.observe => '观察桌面应用界面',
      NativeToolComputerAction.act => '执行桌面界面操作',
      NativeToolComputerAction.release => '结束桌面窗口控制',
      NativeToolComputerAction.unknown => '桌面窗口操作',
    };
    final detailParts = <String>[
      if (card.appDisplayName.isNotEmpty) '应用「${card.appDisplayName}」',
      if (card.actCategory.isNotEmpty) _computerActLabel(card.actCategory),
    ];

    return _buildCardShell(
      t,
      highlightAmber: card.phase == NativeToolPhase.waitingApproval,
      highlightDestructive:
          card.phase == NativeToolPhase.failed ||
          card.phase == NativeToolPhase.denied,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: <Widget>[
          _buildHeaderRow(
            t,
            icon: VerdorIconKind.laptop,
            iconColor: t.lapis,
            label: actionTitle,
            phase: card.phase,
            trailingChevron: false,
          ),
          const SizedBox(height: 6),
          Row(
            children: <Widget>[
              Container(
                key: ValueKey<String>('computer_c5_badge_${item.id}'),
                padding: const EdgeInsets.symmetric(
                  horizontal: 7,
                  vertical: 2.5,
                ),
                decoration: BoxDecoration(
                  color: t.lapisSoft,
                  borderRadius: BorderRadius.circular(MobileRadii.micro),
                ),
                child: Row(
                  mainAxisSize: MainAxisSize.min,
                  children: <Widget>[
                    VerdorIcon(VerdorIconKind.shield, size: 11, color: t.lapis),
                    const SizedBox(width: 4),
                    Text(
                      '已脱敏',
                      style: TextStyle(
                        fontSize: 10.5,
                        fontWeight: FontWeight.w600,
                        color: t.lapis,
                      ),
                    ),
                  ],
                ),
              ),
              if (detailParts.isNotEmpty) ...<Widget>[
                const SizedBox(width: 8),
                Expanded(
                  child: Text(
                    detailParts.join(' · '),
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                    style: TextStyle(fontSize: 12, color: t.foreground),
                  ),
                ),
              ],
            ],
          ),
          const SizedBox(height: 4),
          Text(
            '屏幕文本、坐标与输入内容已按隐私规范隐藏',
            style: TextStyle(fontSize: 11, color: t.mutedForeground),
          ),
        ],
      ),
    );
  }

  Widget _buildSubsessionCard(
    VerdorThemeTokens t,
    SubsessionNativeToolCard card,
  ) {
    final isHandover =
        card.handoverToUser || card.action.toLowerCase() == 'create_session';
    final canTap = card.targetSessionId.isNotEmpty && onTapSubsession != null;
    final heading = isHandover
        ? (card.phase.isTerminal ? '已创建新对话' : '正在创建新对话')
        : (card.phase.isTerminal ? '已派发协作子会话' : '正在派发协作子会话');
    final titleText = card.title.isNotEmpty ? card.title : '协作任务';

    final body = _buildCardShell(
      t,
      highlightAmber: card.phase == NativeToolPhase.waitingApproval,
      highlightDestructive:
          card.phase == NativeToolPhase.failed ||
          card.phase == NativeToolPhase.denied,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: <Widget>[
          _buildHeaderRow(
            t,
            icon: VerdorIconKind.layers,
            iconColor: t.emphasis,
            label: heading,
            phase: card.phase,
            trailingChevron: canTap,
          ),
          const SizedBox(height: 5),
          Text(
            titleText,
            maxLines: 1,
            overflow: TextOverflow.ellipsis,
            style: TextStyle(
              fontSize: 13,
              fontWeight: FontWeight.w600,
              color: t.foreground,
            ),
          ),
          if (card.isolatedWorktree || card.modelId.isNotEmpty) ...<Widget>[
            const SizedBox(height: 6),
            Wrap(
              spacing: 6,
              runSpacing: 4,
              children: <Widget>[
                if (card.isolatedWorktree)
                  _buildPill(
                    label: '独立工作目录',
                    background: t.emphasisSoft,
                    foreground: t.emphasis,
                  ),
                if (card.modelId.isNotEmpty)
                  _buildPill(
                    label: card.modelId,
                    background: t.secondary,
                    foreground: t.mutedForeground,
                  ),
              ],
            ),
          ],
        ],
      ),
    );

    if (!canTap) {
      return body;
    }
    return GestureDetector(
      behavior: HitTestBehavior.opaque,
      onTap: () => onTapSubsession!(card),
      child: body,
    );
  }

  Widget _buildPluginCard(VerdorThemeTokens t, PluginNativeToolCard card) {
    final isError =
        card.phase == NativeToolPhase.failed ||
        card.phase == NativeToolPhase.denied ||
        card.tone == 'destructive';
    final isAmber =
        !isError &&
        (card.phase == NativeToolPhase.waitingApproval ||
            card.phase == NativeToolPhase.waitingHuman ||
            card.tone == 'amber');
    return _buildCardShell(
      t,
      highlightAmber: isAmber,
      highlightDestructive: isError,
      child: _PluginNativeToolCardBody(
        key: ValueKey<String>('plugin_card_body_${item.id}'),
        tokens: t,
        itemId: item.id,
        card: card,
        phasePill: _buildPhasePill(t, card.phase),
        onTapPluginAction: onTapPluginAction,
      ),
    );
  }

  Widget _buildGenericCard(VerdorThemeTokens t, GenericNativeToolCard card) {
    final icon = switch (card.domain) {
      NativeToolDomainKind.workspaceMount => VerdorIconKind.folder,
      NativeToolDomainKind.automation => VerdorIconKind.sparkles,
      NativeToolDomainKind.skill => VerdorIconKind.sparkles,
      NativeToolDomainKind.sessionMeta => VerdorIconKind.settings,
      NativeToolDomainKind.quickShell => VerdorIconKind.terminal,
      NativeToolDomainKind.plugin => VerdorIconKind.layers,
      NativeToolDomainKind.externalMcp => VerdorIconKind.server,
      _ => VerdorIconKind.sparkles,
    };

    return _buildCardShell(
      t,
      highlightAmber:
          card.phase == NativeToolPhase.waitingApproval ||
          card.phase == NativeToolPhase.waitingHuman,
      highlightDestructive:
          card.phase == NativeToolPhase.failed ||
          card.phase == NativeToolPhase.denied,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: <Widget>[
          _buildHeaderRow(
            t,
            icon: icon,
            iconColor: t.emphasis,
            label: card.title.isNotEmpty ? card.title : '内置能力调用',
            phase: card.phase,
            trailingChevron: false,
          ),
          if (card.summary.isNotEmpty ||
              card.badgeLabel.isNotEmpty) ...<Widget>[
            const SizedBox(height: 5),
            Row(
              children: <Widget>[
                if (card.summary.isNotEmpty)
                  Expanded(
                    child: Text(
                      card.summary,
                      maxLines: 2,
                      overflow: TextOverflow.ellipsis,
                      style: TextStyle(
                        fontSize: 12,
                        height: 1.4,
                        color: t.mutedForeground,
                      ),
                    ),
                  ),
                if (card.badgeLabel.isNotEmpty) ...<Widget>[
                  if (card.summary.isNotEmpty) const SizedBox(width: 8),
                  _buildPill(
                    label: card.badgeLabel,
                    background: t.emphasisSoft,
                    foreground: t.emphasis,
                  ),
                ],
              ],
            ),
          ],
        ],
      ),
    );
  }

  // ==============================
  // 私有公共容器、阶段胶囊与文案辅助
  // ==============================

  Widget _buildCardShell(
    VerdorThemeTokens t, {
    required Widget child,
    bool highlightAmber = false,
    bool highlightDestructive = false,
  }) {
    final borderColor = highlightAmber
        ? t.amberBorder
        : (highlightDestructive
              ? t.destructive.withValues(alpha: 0.36)
              : t.border);
    return Container(
      key: ValueKey<String>('native_tool_card_${item.id}'),
      width: double.infinity,
      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 10),
      decoration: BoxDecoration(
        color: t.card,
        borderRadius: BorderRadius.circular(MobileRadii.card),
        border: Border.all(color: borderColor),
      ),
      child: child,
    );
  }

  Widget _buildHeaderRow(
    VerdorThemeTokens t, {
    required VerdorIconKind icon,
    required Color iconColor,
    required String label,
    required NativeToolPhase phase,
    required bool trailingChevron,
  }) {
    return Row(
      children: <Widget>[
        VerdorIcon(icon, size: 14.5, color: iconColor),
        const SizedBox(width: 7),
        Expanded(
          child: Text(
            label,
            maxLines: 1,
            overflow: TextOverflow.ellipsis,
            style: TextStyle(
              fontSize: 12.5,
              fontWeight: FontWeight.w600,
              color: t.foreground,
            ),
          ),
        ),
        const SizedBox(width: 6),
        _buildPhasePill(t, phase),
        if (trailingChevron) ...<Widget>[
          const SizedBox(width: 4),
          VerdorIcon(
            VerdorIconKind.chevronRight,
            size: 13.5,
            color: t.mutedForeground,
          ),
        ],
      ],
    );
  }

  // 依据 design/0083 §2：运行中胶囊消费强调色 emphasisSoft/emphasis，避免漆夜下浅底象牙白低对比度。
  Widget _buildPhasePill(VerdorThemeTokens t, NativeToolPhase phase) {
    final (label, bg, fg) = switch (phase) {
      NativeToolPhase.preparing => ('准备中', t.emphasisSoft, t.emphasis),
      NativeToolPhase.running => ('执行中', t.emphasisSoft, t.emphasis),
      NativeToolPhase.waitingApproval => ('待确认', t.amberSoft, t.amber),
      NativeToolPhase.waitingHuman => ('待协助', t.amberSoft, t.amber),
      NativeToolPhase.succeeded => ('已完成', t.doneSoft, t.done),
      NativeToolPhase.failed => ('失败', t.destructiveSoft, t.destructive),
      NativeToolPhase.denied => ('已拒绝', t.destructiveSoft, t.destructive),
      NativeToolPhase.cancelled => ('已取消', t.secondary, t.mutedForeground),
    };
    return _buildPill(label: label, background: bg, foreground: fg);
  }

  Widget _buildPill({
    required String label,
    required Color background,
    required Color foreground,
  }) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 7, vertical: 2.5),
      decoration: BoxDecoration(
        color: background,
        borderRadius: BorderRadius.circular(MobileRadii.micro),
      ),
      child: Text(
        label,
        maxLines: 1,
        overflow: TextOverflow.ellipsis,
        style: TextStyle(
          fontSize: 10.5,
          fontWeight: FontWeight.w600,
          color: foreground,
        ),
      ),
    );
  }
}

String _artifactActionLabel(ArtifactNativeToolCard card) {
  final inProgress =
      card.phase == NativeToolPhase.preparing ||
      card.phase == NativeToolPhase.running;
  return switch (card.action) {
    NativeToolArtifactAction.create => inProgress ? '正在创建产物' : '已创建产物',
    NativeToolArtifactAction.update => inProgress ? '正在更新产物' : '已更新产物',
    NativeToolArtifactAction.import =>
      inProgress ? '正在导入产物' : (card.isNewArtifact ? '已导入新产物' : '已导入并更新产物'),
    NativeToolArtifactAction.restore =>
      card.restoredFromVersion > 0 && card.version > 0
          ? '已从 v${card.restoredFromVersion} 恢复至 v${card.version}'
          : (inProgress ? '正在恢复产物版本' : '已恢复产物版本'),
    NativeToolArtifactAction.delete => inProgress ? '正在删除产物' : '已删除产物',
    _ => '会话产物',
  };
}

String _browserActionLabel(BrowserNativeToolCard card) {
  return switch (card.action) {
    NativeToolBrowserAction.open => card.previewOnly ? '打开预览网页' : '打开网页',
    NativeToolBrowserAction.navigate => switch (card.subAction.toLowerCase()) {
      'back' => '返回上一页',
      'forward' => '前往下一页',
      'reload' => '刷新当前网页',
      _ => '前往网页',
    },
    NativeToolBrowserAction.screenshot => '截取页面画面',
    NativeToolBrowserAction.temporaryRelease =>
      card.phase == NativeToolPhase.waitingHuman
          ? '等待人工协助操作浏览器'
          : (card.phase == NativeToolPhase.succeeded
                ? '已完成浏览器人工协助'
                : '准备切换人工协助'),
    NativeToolBrowserAction.evaluate => '执行页面脚本',
    NativeToolBrowserAction.cdpCommand => '高级页面调试',
    _ => '浏览器操作',
  };
}

String _computerActLabel(String actCategory) {
  return switch (actCategory.trim().toLowerCase()) {
    'click' => '点击操作',
    'press' => '按键操作',
    'type' || 'set_value' => '输入操作',
    'key' => '快捷键操作',
    'scroll' => '滚动操作',
    _ => '界面操作',
  };
}

// ==============================
// 私有开放插件强类型动作卡内容区与折叠 SDUI 状态
// ==============================

class _PluginNativeToolCardBody extends StatefulWidget {
  const _PluginNativeToolCardBody({
    super.key,
    required this.tokens,
    required this.itemId,
    required this.card,
    required this.phasePill,
    this.onTapPluginAction,
  });

  final VerdorThemeTokens tokens;
  final String itemId;
  final PluginNativeToolCard card;
  final Widget phasePill;
  final void Function(
    PluginNativeToolCard card,
    PluginToolActionModel action,
  )?
  onTapPluginAction;

  @override
  State<_PluginNativeToolCardBody> createState() =>
      _PluginNativeToolCardBodyState();
}

class _PluginNativeToolCardBodyState extends State<_PluginNativeToolCardBody> {
  bool _sduiExpanded = false;

  @override
  Widget build(BuildContext context) {
    final t = widget.tokens;
    final card = widget.card;
    final iconKind = resolvePluginTimelineIcon(card.icon);
    final iconColor = _resolvePluginIconColor(t, card);
    final heading = _resolvePluginCardHeading(card);
    final compactNodes = _parseCompactNodes(card.compactSduiJson);
    final showPluginAttribution =
        card.pluginDisplayName.isNotEmpty &&
        !heading.contains(card.pluginDisplayName);

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: <Widget>[
        Row(
          children: <Widget>[
            VerdorIcon(iconKind, size: 14.5, color: iconColor),
            const SizedBox(width: 7),
            Expanded(
              child: Text(
                heading,
                maxLines: 2,
                overflow: TextOverflow.ellipsis,
                style: TextStyle(
                  fontSize: 12.5,
                  fontWeight: FontWeight.w600,
                  color: t.foreground,
                ),
              ),
            ),
            const SizedBox(width: 6),
            widget.phasePill,
          ],
        ),
        if (card.subtitle.isNotEmpty || showPluginAttribution) ...<Widget>[
          const SizedBox(height: 5),
          Row(
            children: <Widget>[
              if (card.subtitle.isNotEmpty)
                Expanded(
                  child: Text(
                    card.subtitle,
                    maxLines: 2,
                    overflow: TextOverflow.ellipsis,
                    style: TextStyle(
                      fontSize: 11.5,
                      height: 1.4,
                      color: t.mutedForeground,
                    ),
                  ),
                ),
              if (showPluginAttribution) ...<Widget>[
                if (card.subtitle.isNotEmpty) const SizedBox(width: 8),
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
                    card.pluginDisplayName,
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                    style: TextStyle(
                      fontSize: 10.5,
                      fontWeight: FontWeight.w500,
                      color: t.mutedForeground,
                    ),
                  ),
                ),
              ],
            ],
          ),
        ],
        if (card.badges.isNotEmpty) ...<Widget>[
          const SizedBox(height: 6),
          Wrap(
            spacing: 6,
            runSpacing: 4,
            children: card.badges
                .map((badge) => _buildToneBadge(t, badge.label, badge.tone))
                .toList(growable: false),
          ),
        ],
        if (card.fields.isNotEmpty) ...<Widget>[
          const SizedBox(height: 7),
          Container(
            width: double.infinity,
            padding: const EdgeInsets.symmetric(horizontal: 9, vertical: 7),
            decoration: BoxDecoration(
              color: t.sidebar,
              borderRadius: BorderRadius.circular(MobileRadii.ctrl - 2),
              border: Border.all(color: t.borderSubtle),
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: <Widget>[
                for (var i = 0; i < card.fields.length; i++) ...<Widget>[
                  if (i > 0) const SizedBox(height: 4),
                  _buildFieldRow(t, card.fields[i]),
                ],
              ],
            ),
          ),
        ],
        if (compactNodes.isNotEmpty) ...<Widget>[
          const SizedBox(height: 7),
          _buildCompactSduiDisclosure(t, card, compactNodes),
        ],
        if (card.actions.isNotEmpty) ...<Widget>[
          const SizedBox(height: 8),
          Wrap(
            spacing: 6,
            runSpacing: 6,
            children: card.actions
                .map((action) => _buildActionCapsule(t, card, action))
                .toList(growable: false),
          ),
        ],
      ],
    );
  }

  List<SduiViewNodeModel> _parseCompactNodes(String rawJson) {
    if (rawJson.trim().isEmpty) {
      return const <SduiViewNodeModel>[];
    }
    return parseCompactTimelineSduiNodes(rawJson);
  }

  Widget _buildToneBadge(VerdorThemeTokens t, String label, String tone) {
    final (bg, fg) = _resolvePluginTonePillColors(t, tone);
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 7, vertical: 2.5),
      decoration: BoxDecoration(
        color: bg,
        borderRadius: BorderRadius.circular(MobileRadii.micro),
      ),
      child: Text(
        label,
        maxLines: 1,
        overflow: TextOverflow.ellipsis,
        style: TextStyle(fontSize: 10.5, fontWeight: FontWeight.w600, color: fg),
      ),
    );
  }

  Widget _buildFieldRow(VerdorThemeTokens t, PluginToolFieldModel field) {
    final valueColor = _resolvePluginToneTextColor(t, field.tone);
    return Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: <Widget>[
        if (field.label.isNotEmpty) ...<Widget>[
          Text(
            field.label,
            style: TextStyle(fontSize: 11.5, color: t.mutedForeground),
          ),
          const SizedBox(width: 8),
        ],
        Expanded(
          child: Text(
            field.value,
            textAlign: field.label.isNotEmpty
                ? TextAlign.right
                : TextAlign.left,
            maxLines: 2,
            overflow: TextOverflow.ellipsis,
            style: TextStyle(
              fontSize: 11.5,
              fontFamily: field.monospace ? 'monospace' : null,
              fontWeight: FontWeight.w500,
              color: valueColor,
            ),
          ),
        ),
      ],
    );
  }

  Widget _buildCompactSduiDisclosure(
    VerdorThemeTokens t,
    PluginNativeToolCard card,
    List<SduiViewNodeModel> compactNodes,
  ) {
    final title = card.compactSduiTitle.isNotEmpty
        ? card.compactSduiTitle
        : '查看详情';
    return Container(
      width: double.infinity,
      decoration: BoxDecoration(
        color: t.sidebar,
        borderRadius: BorderRadius.circular(MobileRadii.ctrl - 2),
        border: Border.all(color: t.borderSubtle),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: <Widget>[
          GestureDetector(
            key: ValueKey<String>('plugin_card_sdui_toggle_${widget.itemId}'),
            behavior: HitTestBehavior.opaque,
            onTap: () => setState(() => _sduiExpanded = !_sduiExpanded),
            child: Padding(
              padding: const EdgeInsets.symmetric(horizontal: 9, vertical: 7),
              child: Row(
                children: <Widget>[
                  Expanded(
                    child: Text(
                      title,
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                      style: TextStyle(
                        fontSize: 11.5,
                        fontWeight: FontWeight.w600,
                        color: t.foreground,
                      ),
                    ),
                  ),
                  const SizedBox(width: 6),
                  VerdorIcon(
                    _sduiExpanded
                        ? VerdorIconKind.chevronUp
                        : VerdorIconKind.chevronDown,
                    size: 13,
                    color: t.mutedForeground,
                  ),
                ],
              ),
            ),
          ),
          if (_sduiExpanded) ...<Widget>[
            Container(height: 1, color: t.borderSubtle),
            Padding(
              key: ValueKey<String>(
                'plugin_card_sdui_content_${widget.itemId}',
              ),
              padding: const EdgeInsets.all(9),
              child: CompactTimelineSduiRenderer(
                tokens: t,
                nodes: compactNodes,
              ),
            ),
          ],
        ],
      ),
    );
  }

  Widget _buildActionCapsule(
    VerdorThemeTokens t,
    PluginNativeToolCard card,
    PluginToolActionModel action,
  ) {
    final interactive = widget.onTapPluginAction != null;
    final (bg, fg, borderColor) = interactive
        ? _resolveActionCapsuleColors(t, action.tone)
        : (t.secondary, t.mutedForeground, t.borderSubtle);

    final capsule = Container(
      key: ValueKey<String>(
        'plugin_card_action_${widget.itemId}_${action.id.isNotEmpty ? action.id : action.label}',
      ),
      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 6),
      decoration: BoxDecoration(
        color: bg,
        borderRadius: BorderRadius.circular(MobileRadii.pill),
        border: Border.all(color: borderColor),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: <Widget>[
          if (action.icon.isNotEmpty) ...<Widget>[
            VerdorIcon(
              resolvePluginTimelineIcon(action.icon),
              size: 12.5,
              color: fg,
            ),
            const SizedBox(width: 5),
          ],
          Text(
            action.label,
            maxLines: 1,
            overflow: TextOverflow.ellipsis,
            style: TextStyle(
              fontSize: 11.5,
              fontWeight: FontWeight.w600,
              color: fg,
            ),
          ),
        ],
      ),
    );

    if (!interactive) {
      return capsule;
    }
    return GestureDetector(
      behavior: HitTestBehavior.opaque,
      onTap: () => widget.onTapPluginAction!(card, action),
      child: capsule,
    );
  }

  Color _resolvePluginIconColor(VerdorThemeTokens t, PluginNativeToolCard c) {
    if (c.phase == NativeToolPhase.failed ||
        c.phase == NativeToolPhase.denied ||
        c.tone == 'destructive') {
      return t.destructive;
    }
    if (c.phase == NativeToolPhase.waitingApproval ||
        c.phase == NativeToolPhase.waitingHuman ||
        c.tone == 'amber') {
      return t.amber;
    }
    if (c.tone == 'done') {
      return t.done;
    }
    return t.emphasis;
  }

  String _resolvePluginCardHeading(PluginNativeToolCard card) {
    if (card.title.isNotEmpty) {
      return card.title;
    }
    final name = card.effectivePluginName;
    final tool = card.toolName.isNotEmpty ? card.toolName : card.actionKey;
    if (tool.isNotEmpty) {
      return '$name · $tool';
    }
    return '扩展「$name」';
  }

  (Color background, Color foreground) _resolvePluginTonePillColors(
    VerdorThemeTokens t,
    String tone,
  ) {
    return switch (tone.trim().toLowerCase()) {
      'primary' => (t.emphasisSoft, t.emphasis),
      'amber' => (t.amberSoft, t.amber),
      'done' => (t.doneSoft, t.done),
      'destructive' => (t.destructiveSoft, t.destructive),
      'muted' => (t.secondary, t.mutedForeground),
      _ => (t.secondary, t.foreground),
    };
  }

  Color _resolvePluginToneTextColor(VerdorThemeTokens t, String tone) {
    return switch (tone.trim().toLowerCase()) {
      'primary' => t.emphasis,
      'amber' => t.amber,
      'done' => t.done,
      'destructive' => t.destructive,
      'muted' => t.mutedForeground,
      _ => t.foreground,
    };
  }

  (Color background, Color foreground, Color borderColor)
  _resolveActionCapsuleColors(VerdorThemeTokens t, String tone) {
    return switch (tone.trim().toLowerCase()) {
      'primary' => (t.primary, t.primaryForeground, t.primary),
      'destructive' => (
        t.destructiveSoft,
        t.destructive,
        t.destructive.withValues(alpha: 0.36),
      ),
      'amber' => (t.amberSoft, t.amber, t.amberBorder),
      'done' => (t.doneSoft, t.done, t.done.withValues(alpha: 0.32)),
      _ => (t.secondary, t.foreground, t.border),
    };
  }
}
