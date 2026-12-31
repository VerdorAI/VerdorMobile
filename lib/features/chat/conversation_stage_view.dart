/// 进机沉浸对话中屏视图、零像素跳动双向上下分页、顶沿融合托盘与独立输入舱接线（纯 `package:flutter/widgets.dart`）。
///
/// 依据 `design/0018`、`design/0038`、`design/0043`、`design/0044`、`design/0052`、
/// `design/0075`、`design/0083`、`design/0093`、`design/0096` 与 `spec/0007`：
/// - 顶栏提供侧栏开关（含总待处理琥珀微点）、会话标题操作菜单（支持两阶段检查点回退与恢复上次回退）、
///   右侧 Diff 增删徽标入口，以及顶栏下方的 [SubSessionControlBanner] 与活跃子代理快览条；
/// - 正文区采用 `CustomScrollView(center:)` 双方向 Sliver 架构：顶侧反向 Sliver 承载 `olderTimeline`
///   向上分页历史，实现绝对 `0.0 px` 零跳动续页；中心正向 Sliver 承载右对齐多模态用户消息
///   （点按图片唤起按需加载高清原图的 [MediaLightboxViewer]）、折叠过程轨与关联子代理胶囊、
///   内置工具原生微卡（[NativeToolCardRenderer]）及无气泡流式 Markdown；
/// - 底部停靠融合式 [DockedRimTray]（全量接入双轨交互提问与插件写操作审批）、独立 [ChatComposerBar]
///   及底沿工作区与上下文构成环（[ContextCompositionDetailsRenderer]）。
library;

import 'dart:async';
import 'dart:convert';
import 'dart:math' as math;

import 'package:flutter/widgets.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:verdor_mobile/data/mobile_repositories.dart';
import 'package:verdor_mobile/domain/approval/approval_models.dart';
import 'package:verdor_mobile/domain/sdui/sdui_models.dart';
import 'package:verdor_mobile/domain/session/subagent_models.dart';
import 'package:verdor_mobile/domain/timeline/plan_extractor.dart';
import 'package:verdor_mobile/domain/timeline/timeline_models.dart';
import 'package:verdor_mobile/features/chat/chat_composer_bar.dart';
import 'package:verdor_mobile/features/chat/quick_shell_confirm_sheet.dart';
import 'package:verdor_mobile/features/chat/subsession_control_banner.dart';
import 'package:verdor_mobile/features/state/plugin_windows_state.dart';
import 'package:verdor_mobile/features/state/subagent_inspector_state.dart';
import 'package:verdor_mobile/features/workspace_state.dart';
import 'package:verdor_mobile/ui/icons/verdor_icons.dart';
import 'package:verdor_mobile/ui/overlays/headless_popover.dart';
import 'package:verdor_mobile/ui/renderers/composer_attachment_strip.dart';
import 'package:verdor_mobile/ui/renderers/context_composition_renderer.dart';
import 'package:verdor_mobile/ui/renderers/docked_rim_tray.dart';
import 'package:verdor_mobile/ui/renderers/markdown_renderer.dart';
import 'package:verdor_mobile/ui/renderers/media_lightbox_viewer.dart';
import 'package:verdor_mobile/ui/renderers/native_tool_card_renderer.dart';
import 'package:verdor_mobile/ui/renderers/process_trace_renderer.dart';
import 'package:verdor_mobile/ui/renderers/quick_shell_card_renderer.dart';
import 'package:verdor_mobile/ui/renderers/rollback_selector_renderer.dart';
import 'package:verdor_mobile/ui/renderers/subagent_inspector_renderer.dart';
import 'package:verdor_mobile/ui/theme/paper_ink_tokens.dart';

/// 进机沉浸对话舞台与顶沿融合托盘。
///
/// 需放置在具有明确宽高约束的三栏中屏容器内，并处于 `ProviderScope` 祖先树之下。
/// 当 [sessionId] 变化时自动标记新会话已读并重置滚动锚点。
class ConversationStageView extends ConsumerStatefulWidget {
  /// 构造沉浸对话视图。
  const ConversationStageView({
    super.key,
    required this.tokens,
    required this.sessionId,
    required this.onOpenSidebar,
    required this.onOpenWorkspace,
    required this.onOpenWorkspaceFile,
    required this.onStartWelcome,
  });

  /// 当前双配色四态主题令牌（`design/0083`）。
  final PaperInkTokens tokens;

  /// 当前会话唯一标识。
  final String sessionId;

  /// 展开左翼侧栏回调。
  final VoidCallback onOpenSidebar;

  /// 平推进入右翼 100% 全屏工作区回调。
  final VoidCallback onOpenWorkspace;

  /// 点击行内文件引用芯片后定位 Diff 并平推右翼工作区回调。
  final ValueChanged<String> onOpenWorkspaceFile;

  /// 新建对话并退回欢迎舞台回调。
  final VoidCallback onStartWelcome;

  @override
  ConsumerState<ConversationStageView> createState() =>
      _ConversationStageViewState();
}

// ==============================
// 私有对话舞台状态、零跳动分页列表、子代理抽屉与上下文环绘制器
// ==============================

enum _SessionMenuAction { newChat, togglePin, rollback, redo, openWorkspace }

class _ConversationStageViewState extends ConsumerState<ConversationStageView> {
  static const Key _centerAnchorKey = ValueKey<String>(
    'chat_timeline_center_anchor',
  );

  final ScrollController _scrollCtrl = ScrollController();
  bool _isSubagentSheetShowing = false;
  String _anchoredSessionId = '';
  bool _anchoringPostFrameScheduled = false;

  @override
  void initState() {
    super.initState();
    _scrollCtrl.addListener(_handleScrollPagination);
    WidgetsBinding.instance.addPostFrameCallback((_) {
      if (mounted && widget.sessionId.isNotEmpty) {
        unawaited(
          ref
              .read(mobileWorkspaceProvider.notifier)
              .markSessionRead(widget.sessionId),
        );
      }
    });
  }

  @override
  void didUpdateWidget(covariant ConversationStageView oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (oldWidget.sessionId != widget.sessionId) {
      _anchoredSessionId = '';
      _anchoringPostFrameScheduled = false;
      if (widget.sessionId.isNotEmpty) {
        WidgetsBinding.instance.addPostFrameCallback((_) {
          if (mounted) {
            unawaited(
              ref
                  .read(mobileWorkspaceProvider.notifier)
                  .markSessionRead(widget.sessionId),
            );
          }
        });
      }
    }
  }

  @override
  void dispose() {
    _scrollCtrl.removeListener(_handleScrollPagination);
    _scrollCtrl.dispose();
    super.dispose();
  }

  void _handleScrollPagination() {
    if (!_scrollCtrl.hasClients ||
        !mounted ||
        _anchoredSessionId != widget.sessionId) {
      return;
    }
    final pos = _scrollCtrl.position;
    if (pos.pixels <= pos.minScrollExtent + 120) {
      final state = ref.read(mobileWorkspaceProvider);
      if (state.hasMoreHistory && !state.isLoadingOlderMessages) {
        unawaited(
          ref.read(mobileWorkspaceProvider.notifier).loadOlderMessages(),
        );
      }
    }
  }

  void _scrollToBottom({bool jump = false}) {
    if (!_scrollCtrl.hasClients) {
      return;
    }
    final maxExtent = _scrollCtrl.position.maxScrollExtent;
    if (jump) {
      _scrollCtrl.jumpTo(maxExtent);
    } else {
      unawaited(
        _scrollCtrl.animateTo(
          maxExtent,
          duration: const Duration(milliseconds: 220),
          curve: Curves.easeOutCubic,
        ),
      );
    }
  }

  Future<void> _openSessionTitleMenu(
    PaperInkTokens t,
    MobileWorkspaceState state,
    SessionSummary? session,
    MobileWorkspaceNotifier notifier,
  ) async {
    final pinned = session?.pinned ?? false;
    final selected = await showAdaptiveContextMenu<_SessionMenuAction>(
      context: context,
      tokens: t,
      headerLabel: session?.title ?? '当前对话',
      actions: <HeadlessMenuAction<_SessionMenuAction>>[
        const HeadlessMenuAction<_SessionMenuAction>(
          value: _SessionMenuAction.newChat,
          label: '新建对话',
          subtitle: '返回欢迎舞台发起新的任务',
          icon: VerdorIconKind.compose,
        ),
        HeadlessMenuAction<_SessionMenuAction>(
          value: _SessionMenuAction.togglePin,
          label: pinned ? '取消置顶' : '置顶对话',
          subtitle: pinned ? '从侧栏置顶分组移回常规列表' : '固定在左侧会话列表顶部',
          icon: VerdorIconKind.pin,
        ),
        const HeadlessMenuAction<_SessionMenuAction>(
          value: _SessionMenuAction.rollback,
          label: '回退检查点',
          subtitle: '按回合与文件差异恢复对话记录或代码改动',
          icon: VerdorIconKind.rollback,
        ),
        if (state.redoCount > 0)
          HeadlessMenuAction<_SessionMenuAction>(
            value: _SessionMenuAction.redo,
            label: '恢复上次回退',
            subtitle: '还原刚才回退的对话与代码（可恢复 ${state.redoCount} 步）',
            icon: VerdorIconKind.redo,
          ),
        const HeadlessMenuAction<_SessionMenuAction>(
          value: _SessionMenuAction.openWorkspace,
          label: '查看工作区',
          subtitle: '打开全屏代码变更、文件目录与远端终端',
          icon: VerdorIconKind.panelRight,
        ),
      ],
    );
    if (!mounted || selected == null) {
      return;
    }
    switch (selected) {
      case _SessionMenuAction.newChat:
        widget.onStartWelcome();
      case _SessionMenuAction.togglePin:
        await notifier.toggleSessionPinned(widget.sessionId);
      case _SessionMenuAction.rollback:
        await _openRollbackPopover(t, notifier);
      case _SessionMenuAction.redo:
        await notifier.redoLastRollback();
      case _SessionMenuAction.openWorkspace:
        widget.onOpenWorkspace();
    }
  }

  Future<void> _openRollbackPopover(
    PaperInkTokens t,
    MobileWorkspaceNotifier notifier,
  ) async {
    unawaited(notifier.inspectActiveCheckpoints());
    await showHeadlessPopover<void>(
      context: context,
      tokens: t,
      themedBuilder: (ctx, liveTokens) => Consumer(
        builder: (_, modalRef, _) {
          final liveWs = modalRef.watch(mobileWorkspaceProvider);
          return RollbackSelectorRenderer(
            tokens: liveTokens,
            checkpointsSnapshot: liveWs.checkpointsSnapshot,
            isLoadingCheckpoints: liveWs.isLoadingCheckpoints,
            diffPreviews: liveWs.checkpointDiffPreviews,
            redoCount: liveWs.redoCount,
            onLoadFileDiff: (turnId, mountKey, relativePath) =>
                notifier.loadCheckpointFileDiff(
                  turnId: turnId,
                  mountKey: mountKey,
                  relativePath: relativePath,
                ),
            onConfirm: (mode) {
              Navigator.of(ctx).pop();
              unawaited(notifier.rollbackSession(mode));
            },
            onConfirmCheckpoint:
                ({
                  required String targetTurnId,
                  required RollbackMode mode,
                  required bool force,
                }) {
                  Navigator.of(ctx).pop();
                  unawaited(
                    notifier.rollbackToCheckpoint(
                      targetTurnId: targetTurnId,
                      mode: mode,
                      force: force,
                    ),
                  );
                },
            onRedo: () {
              Navigator.of(ctx).pop();
              unawaited(notifier.redoLastRollback());
            },
          );
        },
      ),
    );
  }

  Future<void> _presentSubagentSheet(
    PaperInkTokens t,
    String subagentId,
  ) async {
    if (_isSubagentSheetShowing || !mounted) {
      return;
    }
    _isSubagentSheetShowing = true;
    try {
      await showHeadlessPopover<void>(
        context: context,
        tokens: t,
        themedBuilder: (dialogCtx, liveTokens) => Consumer(
          builder: (_, modalRef, _) {
            final subState = modalRef.watch(subagentInspectorProvider);
            final thread =
                subState.threadsBySession[widget.sessionId]?[subagentId] ??
                subState.inspectedThread ??
                SubagentThreadSnapshot(subagentId: subagentId);
            return SubagentInspectorRenderer(
              tokens: liveTokens,
              thread: thread,
              isCancelling: subState.isCancellingSubagent,
              onCancelSubagent: (id) => unawaited(
                modalRef
                    .read(subagentInspectorProvider.notifier)
                    .cancelSubagent(id),
              ),
              onClose: () {
                modalRef
                    .read(subagentInspectorProvider.notifier)
                    .closeSubagentInspector();
                Navigator.of(dialogCtx).maybePop();
              },
            );
          },
        ),
      );
    } finally {
      _isSubagentSheetShowing = false;
      if (mounted) {
        ref.read(subagentInspectorProvider.notifier).closeSubagentInspector();
      }
    }
  }

  Future<void> _openTimelineAttachmentLightbox(
    PaperInkTokens t,
    List<TimelineAttachmentDescriptor> attachments,
    int tappedIndex,
    MobileWorkspaceNotifier notifier,
  ) async {
    if (tappedIndex < 0 || tappedIndex >= attachments.length) {
      return;
    }
    final tapped = attachments[tappedIndex];
    if (!tapped.isImage) {
      return;
    }
    final images = attachments.where((a) => a.isImage).toList(growable: false);
    var initialIdx = 0;
    var imageCursor = 0;
    for (var i = 0; i < attachments.length; i++) {
      if (attachments[i].isImage) {
        if (i == tappedIndex) {
          initialIdx = imageCursor;
          break;
        }
        imageCursor++;
      }
    }
    final entries = images
        .map(
          (a) => LightboxMediaEntry(
            name: a.name,
            mimeType: a.mimeType,
            thumbnailBytes: a.thumbnailBytes,
            localPath: a.localPath,
            sizeBytes: a.sizeBytes,
          ),
        )
        .toList(growable: false);

    await showGeneralDialog<void>(
      context: context,
      barrierDismissible: true,
      barrierLabel: '关闭图片预览',
      barrierColor: const Color(0x00000000),
      transitionDuration: const Duration(milliseconds: 180),
      pageBuilder: (dialogCtx, _, _) {
        final liveTokens = VerdorThemeScope.maybeOf(dialogCtx, fallback: t);
        return SizedBox.expand(
          child: MediaLightboxViewer(
            tokens: liveTokens,
            entries: entries,
            initialIndex: initialIdx,
            loadHighResBytes: notifier.loadExternalImageBytes,
            onClose: () => Navigator.of(dialogCtx).maybePop(),
          ),
        );
      },
    );
  }

  Future<void> _openArtifactCardPopover(
    PaperInkTokens t,
    ArtifactNativeToolCard card,
  ) async {
    final title = card.title.trim().isNotEmpty ? card.title.trim() : '会话产物';
    final detailLines = <String>[
      if (card.typeName.isNotEmpty) '类型：${card.typeName}',
      if (card.version > 0) '当前版本：v${card.version}',
      if (card.fileCount > 0) '文件数量：${card.fileCount} 个',
      if (card.changedPathsCount > 0) '本次改动：${card.changedPathsCount} 个文件',
      if (card.note.isNotEmpty) '说明：${card.note}',
    ];
    await showHeadlessPopover<void>(
      context: context,
      tokens: t,
      builder: (ctx) => Padding(
        padding: const EdgeInsets.all(6),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: <Widget>[
            Text(
              title,
              style: TextStyle(
                fontSize: 15,
                fontWeight: FontWeight.w700,
                color: t.foreground,
              ),
            ),
            if (detailLines.isNotEmpty) ...<Widget>[
              const SizedBox(height: 8),
              Text(
                detailLines.join('\n'),
                style: TextStyle(
                  fontSize: 12.5,
                  height: 1.55,
                  color: t.mutedForeground,
                ),
              ),
            ],
            const SizedBox(height: 10),
            if (card.linkedRelativePath.isNotEmpty)
              GestureDetector(
                behavior: HitTestBehavior.opaque,
                onTap: () {
                  Navigator.of(ctx).pop();
                  widget.onOpenWorkspaceFile(card.linkedRelativePath);
                },
                child: Container(
                  width: double.infinity,
                  height: 36,
                  alignment: Alignment.center,
                  decoration: BoxDecoration(
                    color: t.primary,
                    borderRadius: BorderRadius.circular(MobileRadii.ctrl),
                  ),
                  child: Text(
                    '在工作区查看关联文件',
                    style: TextStyle(
                      fontSize: 13,
                      fontWeight: FontWeight.w600,
                      color: t.primaryForeground,
                    ),
                  ),
                ),
              )
            else
              Text(
                '完整产物预览请在已连接的电脑端工作台打开查看。',
                style: TextStyle(
                  fontSize: 12,
                  height: 1.45,
                  color: t.mutedForeground,
                ),
              ),
          ],
        ),
      ),
    );
  }

  Future<void> _openBrowserCardPopover(
    PaperInkTokens t,
    BrowserNativeToolCard card,
  ) async {
    final heading = card.isWaitingHuman
        ? '请在电脑端浏览器完成协助'
        : (card.pageTitle.isNotEmpty
              ? card.pageTitle
              : (card.displayHost.isNotEmpty ? card.displayHost : '浏览器操作'));
    final body = card.isWaitingHuman
        ? (card.releaseReason.isNotEmpty
              ? '${card.releaseReason}\n\n完成电脑端浏览器操作后，幽篁将自动接续执行。'
              : '请在已连接的电脑端浏览器窗口中完成验证或人工操作，完成后幽篁将自动接续执行。')
        : (card.urlSummary.isNotEmpty
              ? '当前页面地址：${card.urlSummary}\n\n移动端暂不内置网页视图，可在电脑端浏览器中查看实时画面。'
              : '可在已连接的电脑端浏览器中查看该网页标签的实时状态。');
    await showHeadlessPopover<void>(
      context: context,
      tokens: t,
      builder: (_) => Padding(
        padding: const EdgeInsets.all(6),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: <Widget>[
            Text(
              heading,
              style: TextStyle(
                fontSize: 15,
                fontWeight: FontWeight.w700,
                color: card.isWaitingHuman ? t.amber : t.foreground,
              ),
            ),
            const SizedBox(height: 8),
            Text(
              body,
              style: TextStyle(
                fontSize: 12.5,
                height: 1.55,
                color: t.mutedForeground,
              ),
            ),
          ],
        ),
      ),
    );
  }

  Future<void> _openCommentCardPopover(
    PaperInkTokens t,
    CommentNativeToolCard card,
  ) async {
    await showHeadlessPopover<void>(
      context: context,
      tokens: t,
      builder: (_) => Padding(
        padding: const EdgeInsets.all(6),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: <Widget>[
            Text(
              card.resolved ? '评论讨论已解决' : '评论记录',
              style: TextStyle(
                fontSize: 15,
                fontWeight: FontWeight.w700,
                color: t.foreground,
              ),
            ),
            const SizedBox(height: 8),
            Text(
              card.filePath.isNotEmpty
                  ? '关联位置：${card.filePath}${card.lineNumber > 0 ? ':${card.lineNumber}' : ''}'
                  : '该评论关联到当前会话产物，可在电脑端产物面板查看完整上下文。',
              style: TextStyle(
                fontSize: 12.5,
                height: 1.55,
                color: t.mutedForeground,
              ),
            ),
          ],
        ),
      ),
    );
  }

  Future<void> _openContextWindowDetails(
    PaperInkTokens t,
    ContextWindowSnapshot ctxWindow,
  ) async {
    await showHeadlessPopover<void>(
      context: context,
      tokens: t,
      themedBuilder: (_, liveTokens) => ContextCompositionDetailsRenderer(
        tokens: liveTokens,
        snapshot: ctxWindow,
      ),
    );
  }

  Future<void> _showPluginActionNotice(
    PaperInkTokens t, {
    required String title,
    required String message,
  }) async {
    if (!mounted) {
      return;
    }
    await showHeadlessPopover<void>(
      context: context,
      tokens: t,
      builder: (dialogCtx) => Padding(
        padding: const EdgeInsets.all(6),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: <Widget>[
            Text(
              title,
              style: TextStyle(
                fontSize: 15,
                fontWeight: FontWeight.w700,
                color: t.foreground,
              ),
            ),
            const SizedBox(height: 8),
            Text(
              message,
              style: TextStyle(
                fontSize: 12.5,
                height: 1.55,
                color: t.mutedForeground,
              ),
            ),
          ],
        ),
      ),
    );
  }

  Future<bool> _confirmPluginAction(
    PaperInkTokens t, {
    required String pluginDisplayName,
    required PluginToolActionModel action,
  }) async {
    final isDestructive = action.tone == 'destructive';
    final confirmed = await showHeadlessPopover<bool>(
      context: context,
      tokens: t,
      centered: true,
      builder: (dialogCtx) => Padding(
        padding: const EdgeInsets.all(6),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: <Widget>[
            Text(
              '确认执行「${action.label}」',
              style: TextStyle(
                fontSize: 15,
                fontWeight: FontWeight.w700,
                color: t.foreground,
              ),
            ),
            const SizedBox(height: 8),
            Text(
              '即将向扩展「$pluginDisplayName」发起该操作，请确认是否继续。',
              style: TextStyle(
                fontSize: 12.5,
                height: 1.55,
                color: t.mutedForeground,
              ),
            ),
            const SizedBox(height: 14),
            Row(
              children: <Widget>[
                Expanded(
                  child: GestureDetector(
                    key: const ValueKey<String>(
                      'plugin_action_confirm_cancel',
                    ),
                    behavior: HitTestBehavior.opaque,
                    onTap: () => Navigator.of(dialogCtx).pop(false),
                    child: Container(
                      height: 38,
                      alignment: Alignment.center,
                      decoration: BoxDecoration(
                        color: t.secondary,
                        borderRadius: BorderRadius.circular(MobileRadii.ctrl),
                        border: Border.all(color: t.border),
                      ),
                      child: Text(
                        '取消',
                        style: TextStyle(
                          fontSize: 13,
                          fontWeight: FontWeight.w600,
                          color: t.foreground,
                        ),
                      ),
                    ),
                  ),
                ),
                const SizedBox(width: 10),
                Expanded(
                  child: GestureDetector(
                    key: const ValueKey<String>(
                      'plugin_action_confirm_accept',
                    ),
                    behavior: HitTestBehavior.opaque,
                    onTap: () => Navigator.of(dialogCtx).pop(true),
                    child: Container(
                      height: 38,
                      alignment: Alignment.center,
                      decoration: BoxDecoration(
                        color: isDestructive ? t.destructiveSoft : t.primary,
                        borderRadius: BorderRadius.circular(MobileRadii.ctrl),
                        border: Border.all(
                          color: isDestructive ? t.destructive : t.primary,
                        ),
                      ),
                      child: Text(
                        '确认执行',
                        style: TextStyle(
                          fontSize: 13,
                          fontWeight: FontWeight.w600,
                          color: isDestructive
                              ? t.destructive
                              : t.primaryForeground,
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

  Future<void> _handlePluginToolAction(
    PaperInkTokens t,
    PluginNativeToolCard card,
    PluginToolActionModel action,
  ) async {
    if (action.kind == PluginToolActionKindModel.unknown) {
      return;
    }
    final wsState = ref.read(mobileWorkspaceProvider);
    final daemonId = wsState.activeDeviceId;
    final workspaceRoot = wsState.activeWorkspaceRoot;
    final sessionId = widget.sessionId.isNotEmpty
        ? widget.sessionId
        : wsState.activeSessionId;

    if (daemonId.isEmpty || card.pluginId.trim().isEmpty) {
      await _showPluginActionNotice(
        t,
        title: '无法执行扩展操作',
        message: '当前尚未连接到归属远端电脑，请连接后再试。',
      );
      return;
    }

    final normalizedRoot = workspaceRoot.trim();
    final pluginCtrl = ref.read(pluginWindowsProvider.notifier);
    final currentPluginState = ref.read(pluginWindowsProvider);
    if (!currentPluginState.pluginsByDevice.containsKey(daemonId) ||
        currentPluginState.syncedWorkspaceRootByDevice[daemonId] !=
            normalizedRoot) {
      await pluginCtrl.syncPluginsForDevice(
        daemonId: daemonId,
        workspaceRoot: normalizedRoot,
      );
      if (!mounted) {
        return;
      }
    }

    final syncedPluginState = ref.read(pluginWindowsProvider);
    if (!syncedPluginState.pluginsByDevice.containsKey(daemonId) ||
        syncedPluginState.syncedWorkspaceRootByDevice[daemonId] !=
            normalizedRoot) {
      await _showPluginActionNotice(
        t,
        title: '无法校验扩展状态',
        message: '未能同步当前工作区的扩展配置，请检查网络连接后重试。',
      );
      return;
    }

    final plugin = pluginCtrl.findPlugin(
      daemonId: daemonId,
      pluginId: card.pluginId,
    );
    if (plugin == null || !plugin.isActionable) {
      await _showPluginActionNotice(
        t,
        title: '扩展当前不可用',
        message:
            '扩展「${card.effectivePluginName}」未启用、尚未信任、待复核权限或处于异常状态，无法执行此操作。',
      );
      return;
    }

    if (action.requiresConfirmation) {
      final confirmed = await _confirmPluginAction(
        t,
        pluginDisplayName: plugin.displayName,
        action: action,
      );
      if (!confirmed || !mounted) {
        return;
      }
    }

    switch (action.kind) {
      case PluginToolActionKindModel.openView:
        final targetViewId = action.targetId.trim();
        final matched = plugin.matchRegisteredView(targetViewId);
        if (!plugin.hasRightSideAbility || matched == null) {
          await _showPluginActionNotice(
            t,
            title: '暂无法打开该视图',
            message: '扩展「${plugin.displayName}」未声明匹配此详情页的注册视图。',
          );
          return;
        }
        final payload = _tryDecodeJsonMap(action.payloadJson);
        final openSheet =
            payload['openSheet'] == true || payload['open_sheet'] == true;
        final optimisticTitle = _readPayloadString(
          payload,
          'optimisticTitle',
          'optimistic_title',
        );
        final rawInitial = payload['initialState'] ?? payload['initial_state'];
        final initialState = rawInitial is Map<dynamic, dynamic>
            ? rawInitial.map<String, Object?>(
                (k, v) => MapEntry<String, Object?>(k.toString(), v),
              )
            : const <String, Object?>{};
        final resolvedSlot = (openSheet || matched.slot == 'sheet')
            ? 'sheet'
            : (matched.slot.isNotEmpty ? matched.slot : 'compact');
        final opened = await pluginCtrl.openPluginViewPanel(
          daemonId: daemonId,
          pluginId: plugin.pluginId,
          viewId: targetViewId,
          workspaceRoot: normalizedRoot,
          sessionId: sessionId,
          title: optimisticTitle.isNotEmpty ? optimisticTitle : null,
          slot: resolvedSlot,
          initialState: initialState,
        );
        if (opened == null && mounted) {
          await _showPluginActionNotice(
            t,
            title: '已达扩展面板数量上限',
            message: '请先关闭部分已打开的扩展面板后再试。',
          );
        }

      case PluginToolActionKindModel.openWindow:
        final targetKey = action.targetId.trim();
        final bp = plugin.findWindowBlueprint(targetKey);
        if (!plugin.hasWindowAbility || bp == null || !bp.isMobileVisible) {
          await _showPluginActionNotice(
            t,
            title: '暂无法打开扩展窗口',
            message: '扩展「${plugin.displayName}」未在当前设备提供该独立窗口。',
          );
          return;
        }
        final opened = await pluginCtrl.openRegisteredWindow(
          daemonId: daemonId,
          pluginId: plugin.pluginId,
          windowKey: bp.windowKey,
          workspaceRoot: normalizedRoot,
          sessionId: sessionId,
        );
        if (opened == null && mounted) {
          await _showPluginActionNotice(
            t,
            title: '已达扩展面板数量上限',
            message: '请先关闭部分已打开的扩展面板后再试。',
          );
        }

      case PluginToolActionKindModel.invokeAction:
        final actionId = action.targetId.trim();
        if (!plugin.hasSduiAbility || actionId.isEmpty) {
          await _showPluginActionNotice(
            t,
            title: '暂不支持此扩展动作',
            message: '扩展「${plugin.displayName}」未提供可执行的声明式动作能力。',
          );
          return;
        }
        try {
          final result = await pluginCtrl.invokeTimelinePluginAction(
            daemonId: daemonId,
            pluginId: plugin.pluginId,
            workspaceRoot: normalizedRoot,
            sessionId: sessionId,
            actionId: actionId,
            payloadJson: action.payloadJson,
          );
          if (!mounted) {
            return;
          }
          if (result == null || !result.ok) {
            await _showPluginActionNotice(
              t,
              title: '扩展操作未完成',
              message:
                  (result != null && result.errorMessage.trim().isNotEmpty)
                      ? result.errorMessage.trim()
                      : '执行扩展操作未完成，请稍后重试。',
            );
          }
        } catch (_) {
          if (mounted) {
            await _showPluginActionNotice(
              t,
              title: '扩展操作执行失败',
              message: '与远端电脑通信失败，请检查网络连接后重试。',
            );
          }
        }

      case PluginToolActionKindModel.navigateTarget:
        if (!plugin.hasPermission('ui:navigate')) {
          await _showPluginActionNotice(
            t,
            title: '未获工作区跳转权限',
            message: '扩展「${plugin.displayName}」未被授予工作区定位权限，已阻止跳转。',
          );
          return;
        }
        final payload = _tryDecodeJsonMap(action.payloadJson);
        final module = _readPayloadString(payload, 'module').toLowerCase();
        final mountId = _readPayloadString(payload, 'mountId', 'mount_id');
        final validModule = module == 'files' || module == 'git';
        if (!validModule || mountId.isEmpty) {
          await _showPluginActionNotice(
            t,
            title: '无法定位目标文件',
            message: '该跳转目标缺少有效工作区范围或模块标识，已阻止打开。',
          );
          return;
        }
        final rawRelValue =
            payload['relativePath'] ??
            payload['relative_path'] ??
            payload['path'];
        if (rawRelValue != null && rawRelValue is! String) {
          await _showPluginActionNotice(
            t,
            title: '无法定位目标文件',
            message: '该跳转目标文件路径不合法，已阻止打开。',
          );
          return;
        }
        final rawRelPath = rawRelValue is String ? rawRelValue.trim() : '';
        if (rawRelPath.isEmpty) {
          widget.onOpenWorkspace();
          return;
        }
        final safePath = _sanitizeWorkspaceNavigatePath(rawRelPath);
        if (safePath == null) {
          await _showPluginActionNotice(
            t,
            title: '无法定位目标文件',
            message: '该跳转目标缺少有效工作区范围或路径不合法，已阻止打开。',
          );
          return;
        }
        widget.onOpenWorkspaceFile(safePath);

      case PluginToolActionKindModel.unknown:
        break;
    }
  }

  bool _isPluginActionInteractive(
    PluginWindowsState pluginState,
    String daemonId,
    String workspaceRoot,
    NativeToolCardModel card,
  ) {
    if (card is! PluginNativeToolCard || card.actions.isEmpty) {
      return false;
    }
    final normalizedRoot = workspaceRoot.trim();
    if (daemonId.isEmpty ||
        !pluginState.pluginsByDevice.containsKey(daemonId) ||
        pluginState.syncedWorkspaceRootByDevice[daemonId] != normalizedRoot) {
      return true;
    }
    final activePlugins = pluginState.pluginsByDevice[daemonId]!;
    return activePlugins.any(
      (p) => p.pluginId == card.pluginId && p.isActionable,
    );
  }

  Future<void> _handleRunShellCodeBlock(
    PaperInkTokens t, {
    required String command,
    required String language,
    required String sourceMessageId,
    required int blockIndex,
  }) async {
    final normalizedLang = language.trim().toLowerCase();
    final effectiveCommand =
        normalizedLang == 'console' || normalizedLang == 'terminal'
        ? stripConsolePromptLines(command)
        : command.trim();
    if (effectiveCommand.isEmpty) {
      return;
    }
    final assessment = assessQuickShellCommandRisk(
      effectiveCommand,
      language: normalizedLang,
    );
    if (assessment.requiresConfirmation) {
      final confirmed = await showQuickShellConfirmSheet(
        context: context,
        tokens: t,
        command: effectiveCommand,
        assessment: assessment,
      );
      if (!confirmed || !mounted) {
        return;
      }
    }
    final taskId = await ref
        .read(mobileWorkspaceProvider.notifier)
        .runQuickShellFromCodeBlock(
          command: effectiveCommand,
          shellHint: normalizedLang,
          sourceMessageId: sourceMessageId,
          sourceBlockIndex: blockIndex,
        );
    if (mounted && taskId != null && taskId.isNotEmpty) {
      widget.onOpenWorkspace();
    }
  }

  SessionSummary? _resolveSession(MobileWorkspaceState state) {
    for (final s in state.sessions) {
      if (s.sessionId == widget.sessionId) {
        return s;
      }
    }
    return state.activeSession;
  }

  List<PendingApproval> _resolveSessionApprovals(MobileWorkspaceState state) {
    final activeSid = widget.sessionId.isNotEmpty
        ? widget.sessionId
        : state.activeSessionId;
    if (activeSid.isEmpty) {
      return const <PendingApproval>[];
    }
    final matchingPending = <PendingApproval>[];
    PendingApproval? sessionDecided;

    for (final a in state.approvals) {
      final isDelegatedChild =
          state.sessions.any(
            (s) => s.sessionId == a.sessionId && s.parentSessionId == activeSid,
          ) ||
          (a.originSessionId.isNotEmpty &&
              state.sessions.any(
                (s) =>
                    s.sessionId == a.originSessionId &&
                    s.parentSessionId == activeSid,
              ));
      final matchesSession =
          a.sessionId == activeSid ||
          (a.originSessionId.isNotEmpty && a.originSessionId == activeSid) ||
          isDelegatedChild;
      if (!matchesSession) {
        continue;
      }
      if (a.state == ApprovalDecisionState.pending) {
        matchingPending.add(a);
      } else {
        sessionDecided ??= a;
      }
    }

    if (matchingPending.isNotEmpty) {
      return matchingPending;
    }
    if (sessionDecided != null) {
      return <PendingApproval>[sessionDecided];
    }
    return const <PendingApproval>[];
  }

  @override
  Widget build(BuildContext context) {
    final t = widget.tokens;
    final state = ref.watch(mobileWorkspaceProvider);
    final notifier = ref.read(mobileWorkspaceProvider.notifier);
    final subagentState = ref.watch(subagentInspectorProvider);
    final pluginState = ref.watch(pluginWindowsProvider);
    final session = _resolveSession(state);
    final rimApprovals = _resolveSessionApprovals(state);
    final primaryRimApproval = rimApprovals.firstOrNull;
    final activeSubagents = subagentState.activeSessionSubagents;
    final sessionThreads =
        subagentState.threadsBySession[widget.sessionId] ??
        const <String, SubagentThreadSnapshot>{};

    if (widget.sessionId.isNotEmpty &&
        state.activeSessionId == widget.sessionId &&
        state.timeline.isNotEmpty &&
        _anchoredSessionId != widget.sessionId &&
        !_anchoringPostFrameScheduled) {
      _anchoringPostFrameScheduled = true;
      WidgetsBinding.instance.addPostFrameCallback((_) {
        _anchoringPostFrameScheduled = false;
        if (!mounted ||
            widget.sessionId.isEmpty ||
            _anchoredSessionId == widget.sessionId ||
            !_scrollCtrl.hasClients) {
          return;
        }
        final latest = ref.read(mobileWorkspaceProvider);
        if (latest.activeSessionId == widget.sessionId &&
            latest.timeline.isNotEmpty) {
          _scrollToBottom(jump: true);
          _anchoredSessionId = widget.sessionId;
        }
      });
    }

    ref.listen<(int, int, int)>(
      mobileWorkspaceProvider.select((s) {
        final last = s.timeline.lastOrNull;
        final tailMarkdownLen = last is AssistantMarkdownItem
            ? last.markdown.length
            : 0;
        return (s.timeline.length, last?.seq ?? 0, tailMarkdownLen);
      }),
      (prev, next) {
        if (prev == null || _anchoredSessionId != widget.sessionId) {
          return;
        }
        final grew =
            next.$1 > prev.$1 ||
            next.$2 > prev.$2 ||
            (next.$1 == prev.$1 && next.$3 > prev.$3);
        if (grew && _scrollCtrl.hasClients) {
          final pos = _scrollCtrl.position;
          if (pos.maxScrollExtent - pos.pixels <= 120) {
            WidgetsBinding.instance.addPostFrameCallback((_) {
              if (mounted) {
                _scrollToBottom();
              }
            });
          }
        }
      },
    );

    ref.listen<String?>(
      subagentInspectorProvider.select((s) => s.inspectedSubagentId),
      (prev, next) {
        if (next != null && next.isNotEmpty && !_isSubagentSheetShowing) {
          unawaited(_presentSubagentSheet(t, next));
        }
      },
    );

    final topPad = MediaQuery.paddingOf(context).top;
    final safeBottom = MediaQuery.paddingOf(context).bottom;
    final viewInsetsBottom = MediaQuery.viewInsetsOf(context).bottom;
    final bottomPad = math.max(safeBottom, viewInsetsBottom) + 8;
    final isTimelineCompletelyEmpty =
        state.timeline.isEmpty &&
        state.olderTimeline.isEmpty &&
        !state.activeTurnRunning;

    return ColoredBox(
      color: t.background,
      child: Column(
        children: <Widget>[
          _buildTopBar(t, state, session, notifier, topPad),
          SubSessionControlBanner(tokens: t),
          if (activeSubagents.isNotEmpty)
            _buildActiveSubagentsStrip(t, activeSubagents),
          if (state.lastRecoveryBanner != null)
            _buildRecoveryBanner(t, state.lastRecoveryBanner!, notifier),
          if (state.connectionError != null)
            _buildErrorBanner(t, state.connectionError!, notifier),
          Expanded(
            child: isTimelineCompletelyEmpty
                ? _buildEmptyTimeline(t, session)
                : _buildAnchoredScrollView(
                    t,
                    state,
                    notifier,
                    sessionThreads,
                    pluginState,
                  ),
          ),
          Padding(
            padding: EdgeInsets.fromLTRB(10, 0, 10, bottomPad),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: <Widget>[
                DockedRimTray(
                  tokens: t,
                  pendingApproval: primaryRimApproval,
                  pendingApprovals: rimApprovals,
                  pendingTurnQuestion: state.pendingTurnQuestion,
                  pendingPluginApprovals: state.activeSessionPluginApprovals,
                  activePlan: state.activePlan,
                  planSteps: state.planSteps,
                  onDecideApproval:
                      (id, {required bool allow, bool allowAlways = false}) {
                        unawaited(
                          notifier.decideApproval(
                            id,
                            allow: allow,
                            allowAlways: allowAlways,
                          ),
                        );
                      },
                  onResolveStructuredApproval: (id, resolution) {
                    unawaited(
                      notifier.submitStructuredApproval(id, resolution),
                    );
                  },
                  onOpenExternalUrl: notifier.openElicitationExternalUrl,
                  onReplyTurnQuestion: (question, submission) {
                    unawaited(
                      notifier.submitTurnQuestionReply(
                        question: question,
                        submission: submission,
                      ),
                    );
                  },
                  onDecidePluginApproval:
                      (id, {required bool approve, String reason = ''}) {
                        unawaited(
                          notifier.decidePluginApproval(
                            id,
                            approve: approve,
                            reason: reason,
                          ),
                        );
                      },
                ),
                ChatComposerBar(
                  tokens: t,
                  sessionId: widget.sessionId,
                  onOpenWorkspace: widget.onOpenWorkspace,
                  onOpenRollback: () =>
                      unawaited(_openRollbackPopover(t, notifier)),
                  onSubmittedScrollToBottom: _scrollToBottom,
                ),
                _buildBottomMetaStrip(t, state, session),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildAnchoredScrollView(
    PaperInkTokens t,
    MobileWorkspaceState state,
    MobileWorkspaceNotifier notifier,
    Map<String, SubagentThreadSnapshot> sessionThreads,
    PluginWindowsState pluginState,
  ) {
    final older = state.olderTimeline;
    final showOlderHeader =
        state.hasMoreHistory ||
        state.isLoadingOlderMessages ||
        older.isNotEmpty;
    final upwardCount = older.length + (showOlderHeader ? 1 : 0);
    final mainCount = state.timeline.length + (state.activeTurnRunning ? 1 : 0);

    return NotificationListener<ScrollNotification>(
      onNotification: (notification) {
        if (_anchoredSessionId == widget.sessionId &&
            (notification is ScrollUpdateNotification ||
                notification is OverscrollNotification)) {
          final metrics = notification.metrics;
          if (metrics.pixels <= metrics.minScrollExtent + 120 &&
              state.hasMoreHistory &&
              !state.isLoadingOlderMessages) {
            unawaited(notifier.loadOlderMessages());
          }
        }
        return false;
      },
      child: CustomScrollView(
        key: const ValueKey<String>('chat_timeline_scroll_view'),
        controller: _scrollCtrl,
        center: _centerAnchorKey,
        slivers: <Widget>[
          if (upwardCount > 0)
            SliverList(
              delegate: SliverChildBuilderDelegate((_, index) {
                if (index == older.length) {
                  return _buildOlderHistoryHeader(t, state, notifier);
                }
                final reversedIdx = older.length - 1 - index;
                final item = older[reversedIdx];
                return Padding(
                  key: item.id.isNotEmpty
                      ? ValueKey<String>('older_tl_${item.id}')
                      : null,
                  padding: const EdgeInsets.symmetric(horizontal: 16),
                  child: _buildTimelineEntry(
                    t,
                    item,
                    state,
                    notifier,
                    sessionThreads,
                    pluginState,
                    isStreamingItem: false,
                  ),
                );
              }, childCount: upwardCount),
            ),
          SliverList(
            key: _centerAnchorKey,
            delegate: SliverChildBuilderDelegate((_, index) {
              final isFirstMain = index == 0 && upwardCount == 0;
              if (index >= state.timeline.length) {
                return Padding(
                  padding: EdgeInsets.fromLTRB(
                    16,
                    isFirstMain ? 16 : 2,
                    16,
                    20,
                  ),
                  child: _buildRunningPulseIndicator(t),
                );
              }
              final isLastMain =
                  index == state.timeline.length - 1 &&
                  !state.activeTurnRunning;
              final isStreamingTail =
                  index == state.timeline.length - 1 && state.activeTurnRunning;
              final item = state.timeline[index];
              return Padding(
                key: item.id.isNotEmpty
                    ? ValueKey<String>('main_tl_${item.id}')
                    : null,
                padding: EdgeInsets.fromLTRB(
                  16,
                  isFirstMain ? 16 : 0,
                  16,
                  isLastMain ? 20 : 0,
                ),
                child: _buildTimelineEntry(
                  t,
                  item,
                  state,
                  notifier,
                  sessionThreads,
                  pluginState,
                  isStreamingItem: isStreamingTail,
                ),
              );
            }, childCount: mainCount),
          ),
        ],
      ),
    );
  }

  Widget _buildOlderHistoryHeader(
    PaperInkTokens t,
    MobileWorkspaceState state,
    MobileWorkspaceNotifier notifier,
  ) {
    final String label;
    if (state.isLoadingOlderMessages) {
      label = '正在加载更早对话记录…';
    } else if (state.hasMoreHistory) {
      label = '点击或继续上滑加载更早记录';
    } else {
      label = '已到对话起点';
    }

    return Padding(
      padding: const EdgeInsets.fromLTRB(16, 14, 16, 12),
      child: Center(
        child: GestureDetector(
          key: const ValueKey<String>('chat_load_older_indicator'),
          behavior: HitTestBehavior.opaque,
          onTap: state.hasMoreHistory && !state.isLoadingOlderMessages
              ? () => unawaited(notifier.loadOlderMessages())
              : null,
          child: Container(
            padding: const EdgeInsets.symmetric(horizontal: 11, vertical: 5),
            decoration: BoxDecoration(
              color: t.sidebar,
              borderRadius: BorderRadius.circular(MobileRadii.pill),
              border: Border.all(color: t.borderSubtle),
            ),
            child: Text(
              label,
              style: TextStyle(fontSize: 11.5, color: t.mutedForeground),
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildRunningPulseIndicator(PaperInkTokens t) {
    return Row(
      mainAxisSize: MainAxisSize.min,
      children: <Widget>[
        Container(
          width: 7,
          height: 7,
          decoration: BoxDecoration(color: t.primary, shape: BoxShape.circle),
        ),
        const SizedBox(width: 8),
        Text(
          '幽篁正在思考与执行…',
          style: TextStyle(
            fontSize: 12.5,
            fontWeight: FontWeight.w500,
            color: t.mutedForeground,
          ),
        ),
      ],
    );
  }

  Widget _buildActiveSubagentsStrip(
    PaperInkTokens t,
    List<SubagentThreadSnapshot> subagents,
  ) {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 7),
      decoration: BoxDecoration(
        color: t.sidebar,
        border: Border(bottom: BorderSide(color: t.borderSubtle)),
      ),
      child: SingleChildScrollView(
        scrollDirection: Axis.horizontal,
        child: Row(
          children: <Widget>[
            for (final thread in subagents)
              Padding(
                padding: const EdgeInsets.only(right: 7),
                child: _buildSubagentCapsule(
                  t,
                  subagentId: thread.subagentId,
                  title: thread.displayTitle,
                  statusLabel: thread.statusLabel,
                  isRunning: thread.isRunning,
                  keyPrefix: 'subagent_pill',
                ),
              ),
          ],
        ),
      ),
    );
  }

  Widget _buildSubagentCapsule(
    PaperInkTokens t, {
    required String subagentId,
    required String title,
    required String statusLabel,
    required bool isRunning,
    required String keyPrefix,
  }) {
    return GestureDetector(
      key: ValueKey<String>('${keyPrefix}_$subagentId'),
      behavior: HitTestBehavior.opaque,
      onTap: () => ref
          .read(subagentInspectorProvider.notifier)
          .openSubagentInspector(subagentId),
      child: Container(
        padding: const EdgeInsets.symmetric(horizontal: 9, vertical: 5),
        decoration: BoxDecoration(
          color: isRunning ? t.emphasisSoft : t.card,
          borderRadius: BorderRadius.circular(MobileRadii.pill),
          border: Border.all(
            color: isRunning ? t.emphasis.withValues(alpha: 0.35) : t.border,
          ),
        ),
        child: Row(
          mainAxisSize: MainAxisSize.min,
          children: <Widget>[
            VerdorIcon(
              VerdorIconKind.bot,
              size: 13,
              color: isRunning ? t.emphasis : t.mutedForeground,
            ),
            const SizedBox(width: 5),
            ConstrainedBox(
              constraints: const BoxConstraints(maxWidth: 140),
              child: Text(
                title,
                overflow: TextOverflow.ellipsis,
                style: TextStyle(
                  fontSize: 11.5,
                  fontWeight: FontWeight.w600,
                  color: isRunning ? t.emphasis : t.foreground,
                ),
              ),
            ),
            const SizedBox(width: 5),
            Text(
              statusLabel,
              style: TextStyle(
                fontSize: 10.5,
                color: isRunning ? t.emphasis : t.mutedForeground,
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildTopBar(
    PaperInkTokens t,
    MobileWorkspaceState state,
    SessionSummary? session,
    MobileWorkspaceNotifier notifier,
    double topPad,
  ) {
    final hasPending = state.totalPendingDecisionCount > 0;
    var totalAdd = 0;
    var totalDel = 0;
    for (final f in state.changedFiles) {
      totalAdd += f.additions;
      totalDel += f.deletions;
    }
    final hasDiffStats = totalAdd > 0 || totalDel > 0;

    return Container(
      padding: EdgeInsets.fromLTRB(12, topPad + 6, 12, 8),
      decoration: BoxDecoration(
        color: t.glassBg,
        border: Border(bottom: BorderSide(color: t.border)),
      ),
      child: Row(
        children: <Widget>[
          GestureDetector(
            key: const ValueKey<String>('chat_sidebar_button'),
            behavior: HitTestBehavior.opaque,
            onTap: widget.onOpenSidebar,
            child: Stack(
              clipBehavior: Clip.none,
              children: <Widget>[
                Container(
                  width: 36,
                  height: 36,
                  alignment: Alignment.center,
                  decoration: BoxDecoration(
                    color: t.card,
                    borderRadius: BorderRadius.circular(MobileRadii.ctrl),
                    border: Border.all(color: t.border),
                  ),
                  child: VerdorIcon(
                    VerdorIconKind.sidebar,
                    size: 17,
                    color: t.foreground,
                  ),
                ),
                if (hasPending)
                  Positioned(
                    top: -2,
                    right: -2,
                    child: Container(
                      width: 8,
                      height: 8,
                      decoration: BoxDecoration(
                        color: t.amber,
                        shape: BoxShape.circle,
                        border: Border.all(color: t.background, width: 1.5),
                      ),
                    ),
                  ),
              ],
            ),
          ),
          const SizedBox(width: 8),
          Expanded(
            child: Center(
              child: GestureDetector(
                behavior: HitTestBehavior.opaque,
                onTap: () => _openSessionTitleMenu(t, state, session, notifier),
                child: Container(
                  padding: const EdgeInsets.symmetric(
                    horizontal: 11,
                    vertical: 7,
                  ),
                  decoration: BoxDecoration(
                    color: t.card,
                    borderRadius: BorderRadius.circular(MobileRadii.pill),
                    border: Border.all(color: t.border),
                  ),
                  child: Row(
                    mainAxisSize: MainAxisSize.min,
                    children: <Widget>[
                      Flexible(
                        child: Text(
                          session?.title ?? '新对话',
                          overflow: TextOverflow.ellipsis,
                          style: TextStyle(
                            fontSize: 13.5,
                            fontWeight: FontWeight.w600,
                            color: t.foreground,
                          ),
                        ),
                      ),
                      const SizedBox(width: 4),
                      VerdorIcon(
                        VerdorIconKind.chevronDown,
                        size: 13.5,
                        color: t.mutedForeground,
                      ),
                    ],
                  ),
                ),
              ),
            ),
          ),
          const SizedBox(width: 8),
          GestureDetector(
            key: const ValueKey<String>('chat_workspace_button'),
            behavior: HitTestBehavior.opaque,
            onTap: widget.onOpenWorkspace,
            child: Container(
              height: 36,
              padding: const EdgeInsets.symmetric(horizontal: 10),
              alignment: Alignment.center,
              decoration: BoxDecoration(
                color: t.card,
                borderRadius: BorderRadius.circular(MobileRadii.ctrl),
                border: Border.all(color: t.border),
              ),
              child: Row(
                mainAxisSize: MainAxisSize.min,
                children: <Widget>[
                  if (hasDiffStats) ...<Widget>[
                    Text(
                      '+$totalAdd',
                      style: TextStyle(
                        fontSize: 11.5,
                        fontFamily: 'monospace',
                        fontWeight: FontWeight.w600,
                        color: t.diffAddFg,
                      ),
                    ),
                    const SizedBox(width: 4),
                    Text(
                      '-$totalDel',
                      style: TextStyle(
                        fontSize: 11.5,
                        fontFamily: 'monospace',
                        fontWeight: FontWeight.w600,
                        color: t.diffDelFg,
                      ),
                    ),
                  ] else
                    Text(
                      '工作区',
                      style: TextStyle(
                        fontSize: 12,
                        fontWeight: FontWeight.w600,
                        color: t.foreground,
                      ),
                    ),
                  const SizedBox(width: 5),
                  VerdorIcon(
                    VerdorIconKind.panelRight,
                    size: 15,
                    color: t.foreground,
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildRecoveryBanner(
    PaperInkTokens t,
    String text,
    MobileWorkspaceNotifier notifier,
  ) {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 8),
      decoration: BoxDecoration(
        color: t.emphasisSoft,
        border: Border(bottom: BorderSide(color: t.borderSubtle)),
      ),
      child: Row(
        children: <Widget>[
          VerdorIcon(VerdorIconKind.check, size: 14, color: t.emphasis),
          const SizedBox(width: 7),
          Expanded(
            child: Text(
              text,
              style: TextStyle(
                fontSize: 12,
                fontWeight: FontWeight.w500,
                color: t.emphasis,
              ),
            ),
          ),
          GestureDetector(
            behavior: HitTestBehavior.opaque,
            onTap: notifier.dismissRecoveryBanner,
            child: Padding(
              padding: const EdgeInsets.all(2),
              child: VerdorIcon(
                VerdorIconKind.close,
                size: 13.5,
                color: t.emphasis,
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildErrorBanner(
    PaperInkTokens t,
    String errorText,
    MobileWorkspaceNotifier notifier,
  ) {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 9),
      decoration: BoxDecoration(
        color: t.destructiveSoft,
        border: Border(bottom: BorderSide(color: t.borderSubtle)),
      ),
      child: Row(
        children: <Widget>[
          VerdorIcon(VerdorIconKind.shield, size: 14, color: t.destructive),
          const SizedBox(width: 7),
          Expanded(
            child: Text(
              errorText,
              style: TextStyle(fontSize: 12, height: 1.4, color: t.destructive),
            ),
          ),
          const SizedBox(width: 8),
          GestureDetector(
            behavior: HitTestBehavior.opaque,
            onTap: () => unawaited(notifier.selectSession(widget.sessionId)),
            child: Text(
              '重试',
              style: TextStyle(
                fontSize: 12,
                fontWeight: FontWeight.w600,
                color: t.destructive,
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildEmptyTimeline(PaperInkTokens t, SessionSummary? session) {
    return Center(
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 32),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: <Widget>[
            VerdorBrandBadge(kind: session?.agentKind ?? 'verdor', size: 32),
            const SizedBox(height: 12),
            Text(
              '对话已就绪',
              style: TextStyle(
                fontSize: 15.5,
                fontWeight: FontWeight.w600,
                color: t.foreground,
              ),
            ),
            const SizedBox(height: 5),
            Text(
              '在下方输入你的需求，幽篁将在远端电脑中协作完成并实时同步进度。',
              textAlign: TextAlign.center,
              style: TextStyle(
                fontSize: 13,
                height: 1.55,
                color: t.mutedForeground,
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildTimelineEntry(
    PaperInkTokens t,
    TimelineItem item,
    MobileWorkspaceState state,
    MobileWorkspaceNotifier notifier,
    Map<String, SubagentThreadSnapshot> sessionThreads,
    PluginWindowsState pluginState, {
    required bool isStreamingItem,
  }) {
    final activeDeviceId = state.activeDeviceId;
    final activeWorkspaceRoot = state.activeWorkspaceRoot;
    final session = _resolveSession(state);
    final isAiManaged =
        session?.controlMode == MobileSessionControlMode.aiManaged ||
        state.activeSession?.controlMode == MobileSessionControlMode.aiManaged;
    final canRunCodeBlock = state.supportsQuickShell && !isAiManaged;

    return switch (item) {
      UserMessageItem() => _buildUserMessage(t, item, notifier),
      QuickShellTimelineItem() => Padding(
        padding: const EdgeInsets.only(bottom: 12),
        child: QuickShellCardRenderer(
          tokens: t,
          item: item,
          onContinueWithAssistant: () =>
              unawaited(notifier.continueQuickShell(taskId: item.taskId)),
          onDetachAndContinue: () => unawaited(
            notifier.continueQuickShell(
              taskId: item.taskId,
              detachIfRunning: true,
            ),
          ),
          onOpenInTerminal: () {
            notifier.openQuickShellInTerminal(
              item.taskId,
              command: item.command,
            );
            widget.onOpenWorkspace();
          },
          onStopTask: () => unawaited(notifier.stopQuickShellTask(item.taskId)),
        ),
      ),
      ProcessTraceGroupItem() => Padding(
        padding: const EdgeInsets.only(bottom: 12),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: <Widget>[
            ProcessTraceRenderer(
              tokens: t,
              summary: item.summary,
              steps: item.steps,
              diffAdditions: item.diffAdditions,
              diffDeletions: item.diffDeletions,
              checkpointLabel: item.checkpointLabel,
              checkpointHash: item.checkpointHash,
              onTapCheckpoint: widget.onOpenWorkspace,
            ),
            if (item.linkedSubagentIds.isNotEmpty)
              Padding(
                padding: const EdgeInsets.only(top: 6),
                child: Wrap(
                  spacing: 6,
                  runSpacing: 6,
                  children: <Widget>[
                    for (final subId in item.linkedSubagentIds)
                      _buildLinkedSubagentChip(t, subId, sessionThreads[subId]),
                  ],
                ),
              ),
          ],
        ),
      ),
      NativeToolCardItem() => Padding(
        padding: const EdgeInsets.only(bottom: 12),
        child: NativeToolCardRenderer(
          tokens: t,
          item: item,
          onTapArtifact: (card) => _openArtifactCardPopover(t, card),
          onTapBrowser: (card) => _openBrowserCardPopover(t, card),
          onTapComment: (card) {
            if (card.targetKind == 'workspace_file' &&
                card.filePath.isNotEmpty) {
              widget.onOpenWorkspaceFile(card.filePath);
            } else {
              _openCommentCardPopover(t, card);
            }
          },
          onTapSubsession: (card) {
            if (card.targetSessionId.isNotEmpty) {
              unawaited(notifier.selectSession(card.targetSessionId));
            }
          },
          onTapPluginAction:
              _isPluginActionInteractive(
                pluginState,
                activeDeviceId,
                activeWorkspaceRoot,
                item.card,
              )
              ? (card, action) =>
                    unawaited(_handlePluginToolAction(t, card, action))
              : null,
        ),
      ),
      AssistantMarkdownItem() => Padding(
        padding: const EdgeInsets.only(bottom: 14),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: <Widget>[
            if (item.markdown.isNotEmpty)
              MarkdownRenderer(
                tokens: t,
                markdown: item.markdown,
                onTapFileChip: widget.onOpenWorkspaceFile,
                isStreaming: isStreamingItem,
                canRunShellCodeBlock: canRunCodeBlock,
                onRunShellCodeBlock: (cmd, lang, blockIndex) => unawaited(
                  _handleRunShellCodeBlock(
                    t,
                    command: cmd,
                    language: lang,
                    sourceMessageId: item.id,
                    blockIndex: blockIndex,
                  ),
                ),
              ),
            if (item.codeSnippet != null && item.codeSnippet!.isNotEmpty)
              MarkdownRenderer(
                tokens: t,
                markdown:
                    '```${item.codeTitle ?? ''}\n${item.codeSnippet!}\n```',
                onTapFileChip: widget.onOpenWorkspaceFile,
                isStreaming: isStreamingItem,
                canRunShellCodeBlock: canRunCodeBlock,
                onRunShellCodeBlock: (cmd, lang, blockIndex) => unawaited(
                  _handleRunShellCodeBlock(
                    t,
                    command: cmd,
                    language: lang,
                    sourceMessageId: item.id,
                    blockIndex: blockIndex,
                  ),
                ),
              ),
          ],
        ),
      ),
      SlashOutputTimelineItem() => Padding(
        padding: const EdgeInsets.only(bottom: 12),
        child: Container(
          width: double.infinity,
          padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 10),
          decoration: BoxDecoration(
            color: t.surface,
            borderRadius: BorderRadius.circular(10),
            border: Border.all(
              color: item.isError ? t.destructive : t.borderSubtle,
            ),
          ),
          child: Text(
            '/${item.command}\n${item.output}'.trim(),
            style: TextStyle(
              fontSize: 12.5,
              height: 1.45,
              color: item.isError ? t.destructive : t.mutedForeground,
            ),
          ),
        ),
      ),
    };
  }

  Widget _buildLinkedSubagentChip(
    PaperInkTokens t,
    String subagentId,
    SubagentThreadSnapshot? snapshot,
  ) {
    return _buildSubagentCapsule(
      t,
      subagentId: subagentId,
      title: snapshot?.displayTitle ?? '子代理协作',
      statusLabel: snapshot?.statusLabel ?? '查看轨迹',
      isRunning: snapshot?.isRunning ?? false,
      keyPrefix: 'trace_subagent',
    );
  }

  Widget _buildUserMessage(
    PaperInkTokens t,
    UserMessageItem item,
    MobileWorkspaceNotifier notifier,
  ) {
    final maxBubbleWidth = MediaQuery.sizeOf(context).width * 0.82;

    return Padding(
      padding: const EdgeInsets.only(bottom: 14),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.end,
        children: <Widget>[
          if (item.attachments.isNotEmpty)
            Padding(
              padding: EdgeInsets.only(
                bottom: item.text.trim().isNotEmpty ? 6 : 0,
              ),
              child: ConstrainedBox(
                constraints: BoxConstraints(maxWidth: maxBubbleWidth),
                child: TimelineAttachmentStrip(
                  tokens: t,
                  attachments: item.attachments,
                  onTapAttachment: (idx) => unawaited(
                    _openTimelineAttachmentLightbox(
                      t,
                      item.attachments,
                      idx,
                      notifier,
                    ),
                  ),
                ),
              ),
            ),
          if (item.text.trim().isNotEmpty || item.attachments.isEmpty)
            GestureDetector(
              onLongPress: () => _openRollbackPopover(t, notifier),
              child: ConstrainedBox(
                constraints: BoxConstraints(maxWidth: maxBubbleWidth),
                child: Container(
                  padding: const EdgeInsets.symmetric(
                    horizontal: 14,
                    vertical: 10,
                  ),
                  decoration: BoxDecoration(
                    color: t.secondary,
                    borderRadius: BorderRadius.circular(MobileRadii.card),
                  ),
                  child: Text(
                    item.text,
                    style: TextStyle(
                      fontSize: 14.5,
                      height: 1.55,
                      color: t.foreground,
                    ),
                  ),
                ),
              ),
            ),
          const SizedBox(height: 4),
          Row(
            mainAxisAlignment: MainAxisAlignment.end,
            children: <Widget>[
              if (item.timestampLabel.isNotEmpty) ...<Widget>[
                Text(
                  item.timestampLabel,
                  style: TextStyle(fontSize: 11, color: t.mutedForeground),
                ),
                const SizedBox(width: 8),
              ],
              GestureDetector(
                behavior: HitTestBehavior.opaque,
                onTap: () => _openRollbackPopover(t, notifier),
                child: Padding(
                  padding: const EdgeInsets.symmetric(
                    horizontal: 4,
                    vertical: 2,
                  ),
                  child: Row(
                    mainAxisSize: MainAxisSize.min,
                    children: <Widget>[
                      VerdorIcon(
                        VerdorIconKind.rollback,
                        size: 12,
                        color: t.mutedForeground,
                      ),
                      const SizedBox(width: 3),
                      Text(
                        '回退',
                        style: TextStyle(
                          fontSize: 11,
                          color: t.mutedForeground,
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }

  Widget _buildBottomMetaStrip(
    PaperInkTokens t,
    MobileWorkspaceState state,
    SessionSummary? session,
  ) {
    final projectName = session != null && session.projectName.isNotEmpty
        ? session.projectName
        : '当前工作区';
    final branchName = session != null && session.branchName.isNotEmpty
        ? session.branchName
        : '';
    final ctxWindow = state.contextWindow;

    return Padding(
      padding: const EdgeInsets.fromLTRB(8, 7, 8, 0),
      child: Row(
        children: <Widget>[
          VerdorIcon(
            VerdorIconKind.gitBranch,
            size: 12.5,
            color: t.mutedForeground,
          ),
          const SizedBox(width: 5),
          Expanded(
            child: Text(
              branchName.isNotEmpty
                  ? '$projectName · $branchName'
                  : projectName,
              overflow: TextOverflow.ellipsis,
              style: TextStyle(fontSize: 11.5, color: t.mutedForeground),
            ),
          ),
          if (ctxWindow != null &&
              ctxWindow.hasKnownWindow &&
              ctxWindow.ratio != null &&
              ctxWindow.percent != null)
            GestureDetector(
              key: const ValueKey<String>('chat_context_window_trigger'),
              behavior: HitTestBehavior.opaque,
              onTap: () => _openContextWindowDetails(t, ctxWindow),
              child: Row(
                mainAxisSize: MainAxisSize.min,
                children: <Widget>[
                  SizedBox(
                    width: 14,
                    height: 14,
                    child: CustomPaint(
                      painter: _ContextRingPainter(
                        ratio: ctxWindow.ratio!,
                        trackColor: t.border,
                        arcColor: _contextRingColor(t, ctxWindow.percent!),
                      ),
                    ),
                  ),
                  const SizedBox(width: 5),
                  Text(
                    '${ctxWindow.percent}%',
                    style: TextStyle(
                      fontSize: 11.5,
                      fontFamily: 'monospace',
                      fontWeight: FontWeight.w600,
                      color: t.mutedForeground,
                    ),
                  ),
                ],
              ),
            )
          else if (ctxWindow != null &&
              (ctxWindow.effectiveUsedTokens > 0 || ctxWindow.hasComposition))
            GestureDetector(
              key: const ValueKey<String>('chat_context_window_trigger'),
              behavior: HitTestBehavior.opaque,
              onTap: () => _openContextWindowDetails(t, ctxWindow),
              child: Text(
                ctxWindow.usedTokens > 0
                    ? '已用 ${formatContextTokenCount(ctxWindow.usedTokens)} Token'
                    : '预估 ${formatContextTokenCount(ctxWindow.effectiveUsedTokens)} Token',
                style: TextStyle(
                  fontSize: 11,
                  fontFamily: 'monospace',
                  color: t.mutedForeground,
                ),
              ),
            ),
        ],
      ),
    );
  }
}

class _ContextRingPainter extends CustomPainter {
  const _ContextRingPainter({
    required this.ratio,
    required this.trackColor,
    required this.arcColor,
  });

  final double ratio;
  final Color trackColor;
  final Color arcColor;

  @override
  void paint(Canvas canvas, Size size) {
    final center = Offset(size.width / 2, size.height / 2);
    final radius = (math.min(size.width, size.height) - 2.4) / 2;
    final trackPaint = Paint()
      ..color = trackColor
      ..style = PaintingStyle.stroke
      ..strokeWidth = 2.2;
    final arcPaint = Paint()
      ..color = arcColor
      ..style = PaintingStyle.stroke
      ..strokeWidth = 2.2
      ..strokeCap = StrokeCap.round;

    canvas.drawCircle(center, radius, trackPaint);
    final sweep = (ratio.clamp(0.0, 1.0)) * 2 * math.pi;
    if (sweep > 0) {
      canvas.drawArc(
        Rect.fromCircle(center: center, radius: radius),
        -math.pi / 2,
        sweep,
        false,
        arcPaint,
      );
    }
  }

  @override
  bool shouldRepaint(covariant _ContextRingPainter oldDelegate) =>
      oldDelegate.ratio != ratio ||
      oldDelegate.trackColor != trackColor ||
      oldDelegate.arcColor != arcColor;
}

Color _contextRingColor(PaperInkTokens t, int percent) {
  if (percent >= 92) {
    return t.destructive;
  }
  if (percent >= 80) {
    return t.amber;
  }
  return t.emphasis;
}

Map<String, dynamic> _tryDecodeJsonMap(String rawJson) {
  final trimmed = rawJson.trim();
  if (trimmed.isEmpty) {
    return const <String, dynamic>{};
  }
  try {
    final decoded = jsonDecode(trimmed);
    if (decoded is Map<dynamic, dynamic>) {
      return decoded.map<String, dynamic>(
        (key, value) => MapEntry<String, dynamic>(key.toString(), value),
      );
    }
  } catch (_) {}
  return const <String, dynamic>{};
}

String _readPayloadString(
  Map<String, dynamic> payload,
  String key1, [
  String? key2,
  String? key3,
]) {
  for (final key in <String?>[key1, key2, key3]) {
    if (key == null) {
      continue;
    }
    final value = payload[key];
    if (value is String && value.trim().isNotEmpty) {
      return value.trim();
    }
  }
  return '';
}

final RegExp _navigateVirtualPathRe = RegExp(
  r'(^|/)\.verdor/daemon/p/[0-9a-fA-F]{8,64}(/|$)',
);

String? _sanitizeWorkspaceNavigatePath(String rawPath) {
  final normalized = rawPath.trim().replaceAll(r'\', '/');
  if (normalized.isEmpty ||
      normalized.startsWith('/') ||
      _navigateVirtualPathRe.hasMatch(normalized)) {
    return null;
  }
  final segments = normalized.split('/');
  if (segments.isEmpty || segments.first.contains(':')) {
    return null;
  }
  final clean = <String>[];
  for (final seg in segments) {
    if (seg.isEmpty || seg == '.' || seg == '..' || seg.contains('\u0000')) {
      return null;
    }
    clean.add(seg);
  }
  return clean.isEmpty ? null : clean.join('/');
}
