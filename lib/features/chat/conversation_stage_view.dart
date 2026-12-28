/// 进机沉浸对话中屏视图、顶沿融合托盘与素笺输入舱（纯 `package:flutter/widgets.dart`）。
///
/// 依据 `design/0018`、`design/0043`、`design/0052`、`design/0075`、`design/0083` 与 `spec/0007`：
/// - 顶栏提供侧栏开关（含待确认琥珀微点）、会话标题操作菜单与右侧 Diff 增删徽标入口；
/// - 正文区承载右对齐素纸用户消息（长按或点击回退唤起三模态回退器）、语义时间线左轨与
///   无气泡流式 Markdown（点击文件引用芯片直跳全屏工作区 Diff）；
/// - 底部停靠无缝融合式 [DockedRimTray]（待审批卡 / 计划步骤）、同引擎实时配置胶囊、
///   发送/中断按钮及底沿项目与上下文占用环（无真实总容量时绝不捏造分母）。
library;

import 'dart:async';
import 'dart:math' as math;

import 'package:flutter/widgets.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:verdor_mobile/core/gen/verdor/core/v1/common.pb.dart'
    as commonpb;
import 'package:verdor_mobile/data/mobile_repositories.dart';
import 'package:verdor_mobile/domain/approval/approval_models.dart';
import 'package:verdor_mobile/domain/timeline/plan_extractor.dart';
import 'package:verdor_mobile/domain/timeline/timeline_models.dart';
import 'package:verdor_mobile/features/workspace_state.dart';
import 'package:verdor_mobile/ui/icons/verdor_icons.dart';
import 'package:verdor_mobile/ui/overlays/headless_popover.dart';
import 'package:verdor_mobile/ui/renderers/docked_rim_tray.dart';
import 'package:verdor_mobile/ui/renderers/markdown_renderer.dart';
import 'package:verdor_mobile/ui/renderers/native_tool_card_renderer.dart';
import 'package:verdor_mobile/ui/renderers/process_trace_renderer.dart';
import 'package:verdor_mobile/ui/renderers/rollback_selector_renderer.dart';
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
// 私有对话舞台状态、消息项与上下文环绘制器
// ==============================

enum _SessionMenuAction { newChat, togglePin, rollback, openWorkspace }

enum _ChatPlusAction { openWorkspace, rollback }

class _ConversationStageViewState extends ConsumerState<ConversationStageView> {
  final TextEditingController _promptCtrl = TextEditingController();
  final FocusNode _promptFocusNode = FocusNode();
  final ScrollController _scrollCtrl = ScrollController();

  @override
  void initState() {
    super.initState();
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
    if (oldWidget.sessionId != widget.sessionId &&
        widget.sessionId.isNotEmpty) {
      WidgetsBinding.instance.addPostFrameCallback((_) {
        if (mounted) {
          unawaited(
            ref
                .read(mobileWorkspaceProvider.notifier)
                .markSessionRead(widget.sessionId),
          );
          _scrollToBottom(jump: true);
        }
      });
    }
  }

  @override
  void dispose() {
    _promptCtrl.dispose();
    _promptFocusNode.dispose();
    _scrollCtrl.dispose();
    super.dispose();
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

  Future<void> _handleSend() async {
    final text = _promptCtrl.text.trim();
    if (text.isEmpty) {
      return;
    }
    _promptCtrl.clear();
    await ref.read(mobileWorkspaceProvider.notifier).sendUserMessage(text);
    if (mounted) {
      WidgetsBinding.instance.addPostFrameCallback((_) => _scrollToBottom());
    }
  }

  Future<void> _openSessionTitleMenu(
    PaperInkTokens t,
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
          label: '三模态回退',
          subtitle: '按需恢复对话记录或代码文件至上一检查点',
          icon: VerdorIconKind.rollback,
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
      case _SessionMenuAction.openWorkspace:
        widget.onOpenWorkspace();
    }
  }

  Future<void> _openPlusMenu(
    PaperInkTokens t,
    MobileWorkspaceNotifier notifier,
  ) async {
    final selected = await showAdaptiveContextMenu<_ChatPlusAction>(
      context: context,
      tokens: t,
      headerLabel: '快捷操作',
      actions: const <HeadlessMenuAction<_ChatPlusAction>>[
        HeadlessMenuAction<_ChatPlusAction>(
          value: _ChatPlusAction.openWorkspace,
          label: '工作区',
          subtitle: '查看代码改动、浏览文件与交互终端',
          icon: VerdorIconKind.panelRight,
        ),
        HeadlessMenuAction<_ChatPlusAction>(
          value: _ChatPlusAction.rollback,
          label: '三模态回退',
          subtitle: '选择回退对话、恢复文件或两者同步回退',
          icon: VerdorIconKind.rollback,
        ),
      ],
    );
    if (!mounted || selected == null) {
      return;
    }
    switch (selected) {
      case _ChatPlusAction.openWorkspace:
        widget.onOpenWorkspace();
      case _ChatPlusAction.rollback:
        await _openRollbackPopover(t, notifier);
    }
  }

  Future<void> _openRollbackPopover(
    PaperInkTokens t,
    MobileWorkspaceNotifier notifier,
  ) async {
    await showHeadlessPopover<void>(
      context: context,
      tokens: t,
      builder: (ctx) => RollbackSelectorRenderer(
        tokens: t,
        onConfirm: (mode) {
          Navigator.of(ctx).pop();
          unawaited(notifier.rollbackSession(mode));
        },
      ),
    );
  }

  Future<void> _openConfigOptionMenu(
    PaperInkTokens t,
    commonpb.SessionConfigOption option,
    MobileWorkspaceNotifier notifier,
  ) async {
    if (option.choices.isEmpty) {
      return;
    }
    final picked = await showAdaptiveContextMenu<String>(
      context: context,
      tokens: t,
      headerLabel: option.name.isNotEmpty ? option.name : option.id,
      actions: option.choices
          .map(
            (c) => HeadlessMenuAction<String>(
              value: c.value,
              label: c.label.isNotEmpty ? c.label : c.value,
              subtitle: c.description.isNotEmpty ? c.description : null,
              selected: c.value == option.currentValue,
            ),
          )
          .toList(growable: false),
    );
    if (!mounted || picked == null || picked == option.currentValue) {
      return;
    }
    await notifier.setSessionConfigOption(
      optionId: option.id,
      value: picked,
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
    final pct = ctxWindow.percent;
    await showHeadlessPopover<void>(
      context: context,
      tokens: t,
      builder: (_) => Padding(
        padding: const EdgeInsets.all(6),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: <Widget>[
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: <Widget>[
                Text(
                  '对话上下文容量',
                  style: TextStyle(
                    fontSize: 15,
                    fontWeight: FontWeight.w700,
                    color: t.foreground,
                  ),
                ),
                if (pct != null)
                  Text(
                    '$pct%',
                    style: TextStyle(
                      fontSize: 13.5,
                      fontFamily: 'monospace',
                      fontWeight: FontWeight.w700,
                      color: _contextRingColor(t, pct),
                    ),
                  ),
              ],
            ),
            const SizedBox(height: 8),
            Text(
              '当前已使用 ${_formatTokenCount(ctxWindow.usedTokens)} Token，'
              '总容量 ${_formatTokenCount(ctxWindow.contextWindowTokens)} Token。',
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

  SessionSummary? _resolveSession(MobileWorkspaceState state) {
    for (final s in state.sessions) {
      if (s.sessionId == widget.sessionId) {
        return s;
      }
    }
    return state.activeSession;
  }

  PendingApproval? _resolveRimApproval(MobileWorkspaceState state) {
    PendingApproval? sessionDecided;
    PendingApproval? fallbackPending;
    for (final a in state.approvals) {
      final matchesSession = a.sessionId == widget.sessionId;
      if (matchesSession && a.state == ApprovalDecisionState.pending) {
        return a;
      }
      if (matchesSession && sessionDecided == null) {
        sessionDecided = a;
      }
      if (a.state == ApprovalDecisionState.pending && fallbackPending == null) {
        fallbackPending = a;
      }
    }
    return sessionDecided ?? fallbackPending;
  }

  @override
  Widget build(BuildContext context) {
    final t = widget.tokens;
    final state = ref.watch(mobileWorkspaceProvider);
    final notifier = ref.read(mobileWorkspaceProvider.notifier);
    final session = _resolveSession(state);
    final rimApproval = _resolveRimApproval(state);

    ref.listen<int>(
      mobileWorkspaceProvider.select((s) => s.timeline.length),
      (prev, next) {
        if (prev != null && next > prev && _scrollCtrl.hasClients) {
          final pos = _scrollCtrl.position;
          if (pos.maxScrollExtent - pos.pixels < 180) {
            WidgetsBinding.instance.addPostFrameCallback(
              (_) => _scrollToBottom(),
            );
          }
        }
      },
    );

    final topPad = MediaQuery.paddingOf(context).top;
    final safeBottom = MediaQuery.paddingOf(context).bottom;
    final viewInsetsBottom = MediaQuery.viewInsetsOf(context).bottom;
    final bottomPad = math.max(safeBottom, viewInsetsBottom) + 8;

    return ColoredBox(
      color: t.background,
      child: Column(
        children: <Widget>[
          _buildTopBar(t, state, session, notifier, topPad),
          if (state.lastRecoveryBanner != null)
            _buildRecoveryBanner(t, state.lastRecoveryBanner!, notifier),
          if (state.connectionError != null)
            _buildErrorBanner(t, state.connectionError!, notifier),
          Expanded(
            child: state.timeline.isEmpty
                ? _buildEmptyTimeline(t, session)
                : ListView.builder(
                    controller: _scrollCtrl,
                    padding: const EdgeInsets.fromLTRB(16, 16, 16, 20),
                    itemCount: state.timeline.length,
                    itemBuilder: (_, index) => _buildTimelineEntry(
                      t,
                      state.timeline[index],
                      notifier,
                    ),
                  ),
          ),
          Padding(
            padding: EdgeInsets.fromLTRB(10, 0, 10, bottomPad),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: <Widget>[
                DockedRimTray(
                  tokens: t,
                  pendingApproval: rimApproval,
                  activePlan: state.activePlan,
                  planSteps: state.planSteps,
                  onDecideApproval: (
                    id, {
                    required bool allow,
                    bool allowAlways = false,
                  }) {
                    unawaited(
                      notifier.decideApproval(
                        id,
                        allow: allow,
                        allowAlways: allowAlways,
                      ),
                    );
                  },
                ),
                _buildComposer(t, state, session, notifier),
                _buildBottomMetaStrip(t, state, session),
              ],
            ),
          ),
        ],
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
    final hasPending = state.pendingApprovalCount > 0;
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
                onTap: () => _openSessionTitleMenu(t, session, notifier),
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
              style: TextStyle(
                fontSize: 12,
                height: 1.4,
                color: t.destructive,
              ),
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
    MobileWorkspaceNotifier notifier,
  ) {
    return switch (item) {
      UserMessageItem() => _buildUserMessage(t, item, notifier),
      ProcessTraceGroupItem() => Padding(
        padding: const EdgeInsets.only(bottom: 12),
        child: ProcessTraceRenderer(
          tokens: t,
          summary: item.summary,
          steps: item.steps,
          diffAdditions: item.diffAdditions,
          diffDeletions: item.diffDeletions,
          checkpointLabel: item.checkpointLabel,
          checkpointHash: item.checkpointHash,
          onTapCheckpoint: widget.onOpenWorkspace,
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
              ),
            if (item.codeSnippet != null && item.codeSnippet!.isNotEmpty)
              MarkdownRenderer(
                tokens: t,
                markdown:
                    '```${item.codeTitle ?? ''}\n${item.codeSnippet!}\n```',
                onTapFileChip: widget.onOpenWorkspaceFile,
              ),
          ],
        ),
      ),
    };
  }

  Widget _buildUserMessage(
    PaperInkTokens t,
    UserMessageItem item,
    MobileWorkspaceNotifier notifier,
  ) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 14),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.end,
        children: <Widget>[
          GestureDetector(
            onLongPress: () => _openRollbackPopover(t, notifier),
            child: ConstrainedBox(
              constraints: BoxConstraints(
                maxWidth: MediaQuery.sizeOf(context).width * 0.82,
              ),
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
                  style: TextStyle(
                    fontSize: 11,
                    color: t.mutedForeground,
                  ),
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

  Widget _buildComposer(
    PaperInkTokens t,
    MobileWorkspaceState state,
    SessionSummary? session,
    MobileWorkspaceNotifier notifier,
  ) {
    final configurableOptions = state.configOptions
        .where((opt) => opt.choices.isNotEmpty)
        .toList(growable: false);

    return Container(
      padding: const EdgeInsets.fromLTRB(14, 11, 10, 9),
      decoration: BoxDecoration(
        color: t.card,
        borderRadius: BorderRadius.circular(MobileRadii.float),
        border: Border.all(color: t.border),
        boxShadow: t.composerShadow,
      ),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: <Widget>[
          GestureDetector(
            behavior: HitTestBehavior.opaque,
            onTap: () => _promptFocusNode.requestFocus(),
            child: ConstrainedBox(
              constraints: const BoxConstraints(minHeight: 34, maxHeight: 112),
              child: Stack(
                alignment: Alignment.topLeft,
                children: <Widget>[
                  ValueListenableBuilder<TextEditingValue>(
                    valueListenable: _promptCtrl,
                    builder: (_, value, _) {
                      if (value.text.isNotEmpty) {
                        return const SizedBox.shrink();
                      }
                      return Padding(
                        padding: const EdgeInsets.only(top: 1),
                        child: Text(
                          '继续交代任务，或补充说明...',
                          style: TextStyle(
                            fontSize: 14.5,
                            height: 1.5,
                            color: t.mutedForeground.withValues(alpha: 0.72),
                          ),
                        ),
                      );
                    },
                  ),
                  EditableText(
                    controller: _promptCtrl,
                    focusNode: _promptFocusNode,
                    maxLines: 5,
                    minLines: 1,
                    keyboardType: TextInputType.multiline,
                    style: TextStyle(
                      fontSize: 14.5,
                      height: 1.5,
                      color: t.foreground,
                    ),
                    cursorColor: t.primary,
                    backgroundCursorColor: t.border,
                    selectionColor: t.emphasisSoft,
                  ),
                ],
              ),
            ),
          ),
          const SizedBox(height: 9),
          Row(
            children: <Widget>[
              GestureDetector(
                behavior: HitTestBehavior.opaque,
                onTap: () => _openPlusMenu(t, notifier),
                child: Container(
                  width: 30,
                  height: 30,
                  alignment: Alignment.center,
                  decoration: BoxDecoration(
                    color: t.secondary,
                    borderRadius: BorderRadius.circular(MobileRadii.pill),
                  ),
                  child: VerdorIcon(
                    VerdorIconKind.plus,
                    size: 15,
                    color: t.foreground,
                  ),
                ),
              ),
              const SizedBox(width: 6),
              Expanded(
                child: SingleChildScrollView(
                  scrollDirection: Axis.horizontal,
                  child: Row(
                    children: <Widget>[
                      for (final opt in configurableOptions)
                        Padding(
                          padding: const EdgeInsets.only(right: 6),
                          child: _buildConfigOptionPill(t, opt, notifier),
                        ),
                      if (configurableOptions.isEmpty &&
                          session != null &&
                          session.modelId.isNotEmpty)
                        Container(
                          height: 28,
                          padding: const EdgeInsets.symmetric(horizontal: 10),
                          alignment: Alignment.center,
                          decoration: BoxDecoration(
                            color: t.secondary,
                            borderRadius: BorderRadius.circular(
                              MobileRadii.pill,
                            ),
                          ),
                          child: Row(
                            mainAxisSize: MainAxisSize.min,
                            children: <Widget>[
                              VerdorBrandBadge(
                                kind: session.agentKind,
                                size: 13,
                              ),
                              const SizedBox(width: 5),
                              Text(
                                session.modelId,
                                style: TextStyle(
                                  fontSize: 11.5,
                                  color: t.mutedForeground,
                                ),
                              ),
                            ],
                          ),
                        ),
                    ],
                  ),
                ),
              ),
              const SizedBox(width: 8),
              if (state.activeTurnRunning)
                GestureDetector(
                  key: const ValueKey<String>('chat_stop_button'),
                  behavior: HitTestBehavior.opaque,
                  onTap: () => unawaited(notifier.interruptActiveTurn()),
                  child: Container(
                    width: 34,
                    height: 34,
                    alignment: Alignment.center,
                    decoration: BoxDecoration(
                      color: t.destructiveSoft,
                      shape: BoxShape.circle,
                    ),
                    child: VerdorIcon(
                      VerdorIconKind.stop,
                      size: 15,
                      color: t.destructive,
                    ),
                  ),
                )
              else
                ValueListenableBuilder<TextEditingValue>(
                  valueListenable: _promptCtrl,
                  builder: (_, value, _) {
                    final canSend =
                        value.text.trim().isNotEmpty && !state.isSendingPrompt;
                    return GestureDetector(
                      key: const ValueKey<String>('chat_send_button'),
                      behavior: HitTestBehavior.opaque,
                      onTap: canSend ? _handleSend : null,
                      child: Container(
                        width: 34,
                        height: 34,
                        alignment: Alignment.center,
                        decoration: BoxDecoration(
                          color: canSend ? t.primary : t.secondary,
                          shape: BoxShape.circle,
                        ),
                        child: VerdorIcon(
                          VerdorIconKind.arrowUp,
                          size: 16,
                          color: canSend
                              ? t.primaryForeground
                              : t.mutedForeground,
                        ),
                      ),
                    );
                  },
                ),
            ],
          ),
        ],
      ),
    );
  }

  Widget _buildConfigOptionPill(
    PaperInkTokens t,
    commonpb.SessionConfigOption option,
    MobileWorkspaceNotifier notifier,
  ) {
    final activeChoice = option.choices
        .where((c) => c.value == option.currentValue)
        .firstOrNull;
    final label = activeChoice != null && activeChoice.label.isNotEmpty
        ? activeChoice.label
        : (option.currentValue.isNotEmpty ? option.currentValue : option.name);

    return GestureDetector(
      behavior: HitTestBehavior.opaque,
      onTap: () => _openConfigOptionMenu(t, option, notifier),
      child: Container(
        height: 30,
        padding: const EdgeInsets.symmetric(horizontal: 10),
        alignment: Alignment.center,
        decoration: BoxDecoration(
          color: t.secondary,
          borderRadius: BorderRadius.circular(MobileRadii.pill),
        ),
        child: Row(
          mainAxisSize: MainAxisSize.min,
          children: <Widget>[
            Text(
              label,
              style: TextStyle(
                fontSize: 12,
                fontWeight: FontWeight.w500,
                color: t.foreground,
              ),
            ),
            const SizedBox(width: 3),
            VerdorIcon(
              VerdorIconKind.chevronDown,
              size: 12,
              color: t.mutedForeground,
            ),
          ],
        ),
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
              style: TextStyle(
                fontSize: 11.5,
                color: t.mutedForeground,
              ),
            ),
          ),
          if (ctxWindow != null &&
              ctxWindow.hasKnownWindow &&
              ctxWindow.ratio != null &&
              ctxWindow.percent != null)
            GestureDetector(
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
          else if (ctxWindow != null && ctxWindow.usedTokens > 0)
            Text(
              '已用 ${_formatTokenCount(ctxWindow.usedTokens)} Token',
              style: TextStyle(
                fontSize: 11,
                fontFamily: 'monospace',
                color: t.mutedForeground,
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

String _formatTokenCount(int tokens) {
  if (tokens >= 1000000) {
    return '${(tokens / 1000000).toStringAsFixed(1)}M';
  }
  if (tokens >= 1000) {
    return '${(tokens / 1000).toStringAsFixed(1)}K';
  }
  return '$tokens';
}
