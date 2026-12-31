/// 独立对话素笺输入舱组件：多模态附件栈、`@`/`/` 候选浮层、双车道队列条与运行中投递控制（纯 `package:flutter/widgets.dart`）。
///
/// 依据 `design/0018`、`design/0022`、`design/0054`、`design/0083`、`design/0086`、
/// `design/0096` 与 `spec/0007`：
/// - 顶沿承接 [DeliveryQueueBarRenderer] 双车道待发队列控制与 [MentionSlashPopoverRenderer]
///   工作区文件引用/斜杠指令候选浮层；
/// - 监听 `restoredDraftRevision` 在撤回排队消息、回退会话或断线对账失败时自动无损回填草稿；
/// - 输入区右侧内嵌 [ComposerAttachmentStrip] 展示多模态待发附件，点按图片唤起全屏 [MediaLightboxViewer]；
/// - 会话运行中支持「排队 / 插队 / 打断重发」三态投递意图快切，同时保留独立「停止」与「发送」按钮。
library;

import 'dart:async';

import 'package:flutter/services.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:verdor_mobile/core/gen/verdor/core/v1/common.pb.dart'
    as commonpb;
import 'package:verdor_mobile/data/mobile_repositories.dart';
import 'package:verdor_mobile/domain/session/delivery_queue_models.dart';
import 'package:verdor_mobile/domain/session/subagent_models.dart';
import 'package:verdor_mobile/domain/timeline/quick_shell_models.dart';
import 'package:verdor_mobile/features/chat/quick_shell_confirm_sheet.dart';
import 'package:verdor_mobile/features/state/session_delivery_state.dart';
import 'package:verdor_mobile/features/state/subagent_inspector_state.dart';
import 'package:verdor_mobile/features/workspace_state.dart';
import 'package:verdor_mobile/platform/platform_ports.dart';
import 'package:verdor_mobile/ui/icons/verdor_icons.dart';
import 'package:verdor_mobile/ui/overlays/headless_popover.dart';
import 'package:verdor_mobile/ui/renderers/composer_attachment_strip.dart';
import 'package:verdor_mobile/ui/renderers/delivery_queue_bar_renderer.dart';
import 'package:verdor_mobile/ui/renderers/media_lightbox_viewer.dart';
import 'package:verdor_mobile/ui/renderers/mention_slash_popover_renderer.dart';
import 'package:verdor_mobile/ui/theme/paper_ink_tokens.dart';

/// 沉浸对话底部独立素笺输入舱组件。
///
/// 订阅 [sessionDeliveryProvider] 与 [mobileWorkspaceProvider]，在内部管理文本输入控制器
/// 与焦点生命周期，并在 `dispose` 中完整释放。
class ChatComposerBar extends ConsumerStatefulWidget {
  /// 构造对话输入舱组件。
  const ChatComposerBar({
    super.key,
    required this.tokens,
    required this.sessionId,
    required this.onOpenWorkspace,
    required this.onOpenRollback,
    this.onSubmittedScrollToBottom,
  });

  /// 当前双配色四态主题令牌。
  final PaperInkTokens tokens;

  /// 当前活跃会话唯一标识。
  final String sessionId;

  /// 打开右翼全屏工作区回调。
  final VoidCallback onOpenWorkspace;

  /// 打开两阶段检查点回退器回调。
  final VoidCallback onOpenRollback;

  /// 消息提交受理后通知舞台滚至底部的可选回调。
  final VoidCallback? onSubmittedScrollToBottom;

  @override
  ConsumerState<ChatComposerBar> createState() => _ChatComposerBarState();
}

// ==============================
// 私有输入舱状态、候选联动、附件预览与快捷菜单
// ==============================

enum _ComposerPlusAction {
  quickShell,
  camera,
  photoLibrary,
  document,
  openWorkspace,
  rollback,
  redo,
}

class _ChatComposerBarState extends ConsumerState<ChatComposerBar> {
  final TextEditingController _promptCtrl = TextEditingController();
  final FocusNode _promptFocusNode = FocusNode();
  final TextEditingController _quickShellCtrl = TextEditingController();
  final FocusNode _quickShellFocusNode = FocusNode();
  bool _suppressTriggerSync = false;
  String _lastRawText = '';
  bool _quickShellMode = false;
  bool _quickShellAutoContinue = true;
  bool _isSubmittingQuickShell = false;

  @override
  void initState() {
    super.initState();
    _promptCtrl.addListener(_handlePromptValueChanged);
    WidgetsBinding.instance.addPostFrameCallback((_) {
      if (mounted) {
        _consumeRestoredDraftIfPresent();
      }
    });
  }

  @override
  void didUpdateWidget(covariant ChatComposerBar oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (oldWidget.sessionId != widget.sessionId && _quickShellMode) {
      setState(() => _quickShellMode = false);
      _quickShellCtrl.clear();
    }
  }

  @override
  void dispose() {
    _promptCtrl.removeListener(_handlePromptValueChanged);
    _promptCtrl.dispose();
    _promptFocusNode.dispose();
    _quickShellCtrl.dispose();
    _quickShellFocusNode.dispose();
    super.dispose();
  }

  bool _isCurrentSessionAiManaged(MobileWorkspaceState wsState) {
    final session = _resolveSession(wsState);
    final effectiveSid = widget.sessionId.isNotEmpty
        ? widget.sessionId
        : wsState.activeSessionId;
    final inspectorState = ref.read(subagentInspectorProvider);
    if (inspectorState.controlBySession.containsKey(effectiveSid)) {
      return inspectorState.activeControlBanner.isAiManaged;
    }
    return inspectorState.activeControlBanner.isAiManaged ||
        wsState.activeSession?.controlMode ==
            MobileSessionControlMode.aiManaged ||
        session?.controlMode == MobileSessionControlMode.aiManaged;
  }

  void _enterQuickShellMode() {
    _applyProgrammaticText('', 0);
    ref.read(sessionDeliveryProvider.notifier).dismissTriggerPopover();
    setState(() => _quickShellMode = true);
    WidgetsBinding.instance.addPostFrameCallback((_) {
      if (mounted && _quickShellMode) {
        _quickShellFocusNode.requestFocus();
      }
    });
  }

  void _exitQuickShellMode() {
    _quickShellCtrl.clear();
    setState(() => _quickShellMode = false);
    WidgetsBinding.instance.addPostFrameCallback((_) {
      if (mounted && !_quickShellMode) {
        _promptFocusNode.requestFocus();
      }
    });
  }

  void _handlePromptValueChanged() {
    if (_suppressTriggerSync || !mounted) {
      return;
    }
    final val = _promptCtrl.value;
    final wsState = ref.read(mobileWorkspaceProvider);
    final deliveryState = ref.read(sessionDeliveryProvider);
    final canEnterQuickShell =
        wsState.supportsQuickShell &&
        deliveryState.attachments.isEmpty &&
        !_isCurrentSessionAiManaged(wsState);

    // P0-09：严格以 `!val.isComposingRangeValid && _lastRawText.isEmpty` 判定，
    // 绝不使用 `val.composing.isCollapsed`（TextRange.empty 会反写死锁），并拒绝多字符粘贴误触。
    if (!val.isComposingRangeValid) {
      final isSingleBang = val.text == '!' || val.text == '！';
      if (canEnterQuickShell && _lastRawText.isEmpty && isSingleBang) {
        _enterQuickShellMode();
        return;
      }
      _lastRawText = val.text;
    }

    ref
        .read(sessionDeliveryProvider.notifier)
        .onComposerTextChanged(val.text, val.selection.baseOffset);
  }

  void _applyProgrammaticText(String nextText, int cursorOffset) {
    final clamped = cursorOffset.clamp(0, nextText.length);
    _suppressTriggerSync = true;
    try {
      _promptCtrl.value = TextEditingValue(
        text: nextText,
        selection: TextSelection.collapsed(offset: clamped),
      );
      _lastRawText = nextText;
    } finally {
      _suppressTriggerSync = false;
    }
  }

  void _consumeRestoredDraftIfPresent() {
    final wsState = ref.read(mobileWorkspaceProvider);
    final restoredPrompt = wsState.restoredComposerPrompt?.trim() ?? '';
    final restoredAtts = wsState.restoredComposerAttachments;
    if (restoredPrompt.isEmpty && restoredAtts.isEmpty) {
      return;
    }
    if (restoredAtts.isNotEmpty) {
      ref
          .read(sessionDeliveryProvider.notifier)
          .restoreAttachments(restoredAtts);
    }
    if (restoredPrompt.isNotEmpty) {
      final existing = _promptCtrl.text.trim();
      final merged = existing.isEmpty
          ? restoredPrompt
          : (existing.contains(restoredPrompt)
                ? existing
                : '$existing\n$restoredPrompt');
      _applyProgrammaticText(merged, merged.length);
    }
    ref.read(mobileWorkspaceProvider.notifier).consumeRestoredComposerDraft();
  }

  Future<void> _handleSend() async {
    final rawText = _promptCtrl.text;
    final hasAttachments = ref
        .read(sessionDeliveryProvider)
        .attachments
        .isNotEmpty;
    if (rawText.trim().isEmpty && !hasAttachments) {
      return;
    }
    final accepted = await ref
        .read(sessionDeliveryProvider.notifier)
        .submitComposerTurn(rawText);
    if (!mounted) {
      return;
    }
    if (accepted) {
      _applyProgrammaticText('', 0);
      widget.onSubmittedScrollToBottom?.call();
    }
  }

  Future<void> _handleQuickShellSubmit() async {
    final cmd = _quickShellCtrl.text.trim();
    if (cmd.isEmpty || _isSubmittingQuickShell) {
      return;
    }
    final assessment = assessQuickShellCommandRisk(cmd);
    if (assessment.requiresConfirmation) {
      final confirmed = await showQuickShellConfirmSheet(
        context: context,
        tokens: widget.tokens,
        command: cmd,
        assessment: assessment,
      );
      if (!confirmed || !mounted) {
        return;
      }
    }
    setState(() => _isSubmittingQuickShell = true);
    try {
      final ok = await ref
          .read(mobileWorkspaceProvider.notifier)
          .runQuickShellFromComposer(
            command: cmd,
            autoContinueAi: _quickShellAutoContinue,
          );
      if (!mounted) {
        return;
      }
      if (ok) {
        _quickShellCtrl.clear();
        setState(() {
          _isSubmittingQuickShell = false;
          _quickShellMode = false;
        });
        widget.onSubmittedScrollToBottom?.call();
        return;
      }
      setState(() => _isSubmittingQuickShell = false);
    } catch (_) {
      if (mounted) {
        setState(() => _isSubmittingQuickShell = false);
      }
    }
  }

  Future<void> _openPlusMenu(
    PaperInkTokens t,
    MobileWorkspaceState wsState,
    MobileWorkspaceNotifier wsNotifier,
    SessionDeliveryController deliveryNotifier, {
    required bool isAiManaged,
  }) async {
    final selected = await showAdaptiveContextMenu<_ComposerPlusAction>(
      context: context,
      tokens: t,
      headerLabel: '添加内容与快捷操作',
      actions: <HeadlessMenuAction<_ComposerPlusAction>>[
        if (!isAiManaged && wsState.supportsQuickShell)
          const HeadlessMenuAction<_ComposerPlusAction>(
            value: _ComposerPlusAction.quickShell,
            label: '终端直跑',
            subtitle: '在远端电脑直接运行单条命令（空框输入 ! 也可进入）',
            icon: VerdorIconKind.terminal,
          ),
        if (!isAiManaged) ...<HeadlessMenuAction<_ComposerPlusAction>>[
          const HeadlessMenuAction<_ComposerPlusAction>(
            value: _ComposerPlusAction.camera,
            label: '拍照',
            subtitle: '调用相机拍摄图片加入本轮提问',
            icon: VerdorIconKind.camera,
          ),
          const HeadlessMenuAction<_ComposerPlusAction>(
            value: _ComposerPlusAction.photoLibrary,
            label: '相册选图',
            subtitle: '从系统相册挑选图片（单张上限 10 MB）',
            icon: VerdorIconKind.image,
          ),
          const HeadlessMenuAction<_ComposerPlusAction>(
            value: _ComposerPlusAction.document,
            label: '添加文档',
            subtitle: '附加代码或参考文本文件（单个上限 4 MB）',
            icon: VerdorIconKind.paperclip,
          ),
        ],
        const HeadlessMenuAction<_ComposerPlusAction>(
          value: _ComposerPlusAction.openWorkspace,
          label: '打开工作区',
          subtitle: '查看代码改动、浏览目录与远端终端',
          icon: VerdorIconKind.panelRight,
        ),
        if (!isAiManaged) ...<HeadlessMenuAction<_ComposerPlusAction>>[
          const HeadlessMenuAction<_ComposerPlusAction>(
            value: _ComposerPlusAction.rollback,
            label: '回退检查点',
            subtitle: '按回合与文件差异回退对话或工作区',
            icon: VerdorIconKind.rollback,
          ),
          if (wsState.redoCount > 0)
            HeadlessMenuAction<_ComposerPlusAction>(
              value: _ComposerPlusAction.redo,
              label: '恢复上次回退',
              subtitle: '还原刚才回退的对话与文件改动（可恢复 ${wsState.redoCount} 步）',
              icon: VerdorIconKind.redo,
            ),
        ],
      ],
    );
    if (!mounted || selected == null) {
      return;
    }
    switch (selected) {
      case _ComposerPlusAction.quickShell:
        _enterQuickShellMode();
      case _ComposerPlusAction.camera:
        await deliveryNotifier.pickAttachments(MobileMediaSource.camera);
      case _ComposerPlusAction.photoLibrary:
        await deliveryNotifier.pickAttachments(MobileMediaSource.photoLibrary);
      case _ComposerPlusAction.document:
        await deliveryNotifier.pickAttachments(MobileMediaSource.document);
      case _ComposerPlusAction.openWorkspace:
        widget.onOpenWorkspace();
      case _ComposerPlusAction.rollback:
        widget.onOpenRollback();
      case _ComposerPlusAction.redo:
        await wsNotifier.redoLastRollback();
    }
  }

  Future<void> _openConfigOptionMenu(
    PaperInkTokens t,
    commonpb.SessionConfigOption option,
    MobileWorkspaceNotifier wsNotifier,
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
    await wsNotifier.setSessionConfigOption(optionId: option.id, value: picked);
  }

  Future<void> _openDraftAttachmentLightbox(
    PaperInkTokens t,
    List<ComposerAttachmentDraft> drafts,
    int tappedIndex,
    MobileWorkspaceNotifier wsNotifier,
  ) async {
    if (tappedIndex < 0 || tappedIndex >= drafts.length) {
      return;
    }
    final tapped = drafts[tappedIndex];
    if (!tapped.isImage) {
      return;
    }
    final imageDrafts = drafts.where((a) => a.isImage).toList(growable: false);
    final initialIdx = imageDrafts.indexWhere((a) => a.id == tapped.id);
    final entries = imageDrafts
        .map(
          (a) => LightboxMediaEntry(
            name: a.name,
            mimeType: a.mimeType,
            inlineBytes: a.bytes,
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
            initialIndex: initialIdx < 0 ? 0 : initialIdx,
            loadHighResBytes: wsNotifier.loadExternalImageBytes,
            onClose: () => Navigator.of(dialogCtx).maybePop(),
          ),
        );
      },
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

  @override
  Widget build(BuildContext context) {
    final t = widget.tokens;
    final wsState = ref.watch(mobileWorkspaceProvider);
    final wsNotifier = ref.read(mobileWorkspaceProvider.notifier);
    final deliveryState = ref.watch(sessionDeliveryProvider);
    final deliveryNotifier = ref.read(sessionDeliveryProvider.notifier);
    final session = _resolveSession(wsState);
    final effectiveSid = widget.sessionId.isNotEmpty
        ? widget.sessionId
        : wsState.activeSessionId;
    final bannerIsAiManaged = ref.watch(
      subagentInspectorProvider.select((s) => s.activeControlBanner.isAiManaged),
    );
    final hasInspectorControlEntry = ref.watch(
      subagentInspectorProvider.select(
        (s) => s.controlBySession.containsKey(effectiveSid),
      ),
    );
    final isControlMutating = ref.watch(
      subagentInspectorProvider.select((s) => s.isControlMutating),
    );
    final isAiManaged = hasInspectorControlEntry
        ? bannerIsAiManaged
        : (bannerIsAiManaged ||
              (wsState.activeSession?.controlMode ==
                      MobileSessionControlMode.aiManaged ||
                  session?.controlMode == MobileSessionControlMode.aiManaged));

    ref.listen<int>(
      mobileWorkspaceProvider.select((s) => s.restoredDraftRevision),
      (prev, next) {
        if (prev != next) {
          _consumeRestoredDraftIfPresent();
        }
      },
    );

    final configurableOptions = wsState.configOptions
        .where((opt) => opt.choices.isNotEmpty)
        .toList(growable: false);
    final showQueueBar =
        !deliveryState.deliveryQueue.isEmpty ||
        deliveryState.deliveryQueue.paused;

    if (isAiManaged) {
      if (_quickShellMode && wsState.supportsQuickShell) {
      return _buildQuickShellComposerBar(t, deliveryState, deliveryNotifier);
    }

    return Column(
        mainAxisSize: MainAxisSize.min,
        children: <Widget>[
          if (deliveryState.feedbackMessage != null &&
              deliveryState.feedbackMessage!.trim().isNotEmpty)
            _buildFeedbackBanner(
              t,
              deliveryState.feedbackMessage!,
              deliveryNotifier.clearFeedback,
            ),
          _buildAiManagedReadOnlyBar(
            t,
            wsState: wsState,
            wsNotifier: wsNotifier,
            deliveryNotifier: deliveryNotifier,
            isControlMutating: isControlMutating,
          ),
        ],
      );
    }

    if (_quickShellMode && wsState.supportsQuickShell) {
      return _buildQuickShellComposerBar(t, deliveryState, deliveryNotifier);
    }

    return Column(
      mainAxisSize: MainAxisSize.min,
      children: <Widget>[
        if (showQueueBar)
          Padding(
            padding: const EdgeInsets.only(bottom: 6),
            child: DeliveryQueueBarRenderer(
              tokens: t,
              queue: deliveryState.deliveryQueue,
              isMutating: deliveryState.isQueueMutating,
              onTogglePause: () =>
                  unawaited(deliveryNotifier.toggleQueuePaused()),
              onWithdraw: (item) =>
                  unawaited(deliveryNotifier.withdrawQueuedDelivery(item)),
              onPromote: (id) =>
                  unawaited(deliveryNotifier.promoteQueuedDelivery(id)),
              onInsertNow: (id) =>
                  unawaited(deliveryNotifier.insertQueuedDeliveryNow(id)),
              onDispatchNow: (id) =>
                  unawaited(deliveryNotifier.dispatchQueuedDeliveryNow(id)),
              onAcknowledgeIssue: (id) =>
                  unawaited(deliveryNotifier.acknowledgeDeliveryIssue(id)),
              onClearAll: () =>
                  unawaited(deliveryNotifier.clearDeliveryQueue()),
            ),
          ),
        if (deliveryState.shouldShowTriggerPopover &&
            deliveryState.activeTrigger != null)
          Padding(
            padding: const EdgeInsets.only(bottom: 6),
            child: MentionSlashPopoverRenderer(
              tokens: t,
              triggerKind: deliveryState.activeTrigger!.kind,
              mentions: deliveryState.mentionCandidates,
              slashCommands: deliveryState.filteredSlashCandidates,
              isLoading: deliveryState.isLoadingCandidates,
              onSelectMention: (candidate) {
                final applied = deliveryNotifier.selectFileMention(
                  currentText: _promptCtrl.text,
                  candidate: candidate,
                );
                _applyProgrammaticText(applied.text, applied.cursorOffset);
                _promptFocusNode.requestFocus();
              },
              onSelectSlashCommand: (candidate) {
                final applied = deliveryNotifier.selectSlashCandidate(
                  currentText: _promptCtrl.text,
                  candidate: candidate,
                );
                _applyProgrammaticText(applied.text, applied.cursorOffset);
                _promptFocusNode.requestFocus();
              },
              onDismiss: deliveryNotifier.dismissTriggerPopover,
            ),
          ),
        if (deliveryState.feedbackMessage != null &&
            deliveryState.feedbackMessage!.trim().isNotEmpty)
          _buildFeedbackBanner(
            t,
            deliveryState.feedbackMessage!,
            deliveryNotifier.clearFeedback,
          ),
        Container(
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
              if (wsState.activeTurnRunning) ...<Widget>[
                _buildRunningIntentBar(
                  t,
                  deliveryState.runningIntent,
                  deliveryNotifier.setRunningIntent,
                ),
                const SizedBox(height: 8),
              ],
              Row(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: <Widget>[
                  Expanded(
                    child: GestureDetector(
                      behavior: HitTestBehavior.opaque,
                      onTap: () => _promptFocusNode.requestFocus(),
                      child: ConstrainedBox(
                        constraints: const BoxConstraints(
                          minHeight: 34,
                          maxHeight: 112,
                        ),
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
                                    wsState.activeTurnRunning
                                        ? '运行中可继续补充（支持 @ 引用文件或 / 指令）…'
                                        : '继续交代任务，输入 @ 引用文件或 / 调用指令…',
                                    style: TextStyle(
                                      fontSize: 14.5,
                                      height: 1.5,
                                      color: t.mutedForeground.withValues(
                                        alpha: 0.72,
                                      ),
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
                  ),
                  if (deliveryState.attachments.isNotEmpty) ...<Widget>[
                    const SizedBox(width: 8),
                    ConstrainedBox(
                      constraints: BoxConstraints(
                        maxWidth: deliveryState.attachments.length == 1
                            ? 88
                            : 148,
                      ),
                      child: ComposerAttachmentStrip(
                        tokens: t,
                        attachments: deliveryState.attachments,
                        onTapAttachment: (idx) => unawaited(
                          _openDraftAttachmentLightbox(
                            t,
                            deliveryState.attachments,
                            idx,
                            wsNotifier,
                          ),
                        ),
                        onRemoveAttachment: deliveryNotifier.removeAttachment,
                      ),
                    ),
                  ],
                ],
              ),
              const SizedBox(height: 9),
              Row(
                children: <Widget>[
                  GestureDetector(
                    key: const ValueKey<String>('chat_plus_button'),
                    behavior: HitTestBehavior.opaque,
                    onTap: () => unawaited(
                      _openPlusMenu(
                        t,
                        wsState,
                        wsNotifier,
                        deliveryNotifier,
                        isAiManaged: false,
                      ),
                    ),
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
                              child: _buildConfigOptionPill(t, opt, wsNotifier),
                            ),
                          if (configurableOptions.isEmpty &&
                              session != null &&
                              session.modelId.isNotEmpty)
                            Container(
                              height: 28,
                              padding: const EdgeInsets.symmetric(
                                horizontal: 10,
                              ),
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
                  if (wsState.activeTurnRunning) ...<Widget>[
                    GestureDetector(
                      key: const ValueKey<String>('chat_stop_button'),
                      behavior: HitTestBehavior.opaque,
                      onTap: () => unawaited(wsNotifier.interruptActiveTurn()),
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
                    ),
                    const SizedBox(width: 6),
                  ],
                  ValueListenableBuilder<TextEditingValue>(
                    valueListenable: _promptCtrl,
                    builder: (_, value, _) {
                      final canSend =
                          (value.text.trim().isNotEmpty ||
                              deliveryState.attachments.isNotEmpty) &&
                          !deliveryState.isSubmitting &&
                          !wsState.isSendingPrompt;
                      return GestureDetector(
                        key: const ValueKey<String>('chat_send_button'),
                        behavior: HitTestBehavior.opaque,
                        onTap: canSend ? () => unawaited(_handleSend()) : null,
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
        ),
      ],
    );
  }

  Widget _buildQuickShellComposerBar(
    PaperInkTokens t,
    SessionDeliveryState deliveryState,
    SessionDeliveryController deliveryNotifier,
  ) {
    return Column(
      mainAxisSize: MainAxisSize.min,
      children: <Widget>[
        if (deliveryState.feedbackMessage != null &&
            deliveryState.feedbackMessage!.trim().isNotEmpty)
          _buildFeedbackBanner(
            t,
            deliveryState.feedbackMessage!,
            deliveryNotifier.clearFeedback,
          ),
        Container(
          key: const ValueKey<String>('chat_quick_shell_composer'),
          padding: const EdgeInsets.fromLTRB(14, 10, 10, 9),
          decoration: BoxDecoration(
            color: t.card,
            borderRadius: BorderRadius.circular(MobileRadii.float),
            border: Border.all(color: t.emphasis.withValues(alpha: 0.45)),
            boxShadow: t.composerShadow,
          ),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: <Widget>[
              Row(
                children: <Widget>[
                  Container(
                    key: const ValueKey<String>('chat_quick_shell_badge'),
                    padding: const EdgeInsets.symmetric(
                      horizontal: 8,
                      vertical: 3,
                    ),
                    decoration: BoxDecoration(
                      color: t.emphasisSoft,
                      borderRadius: BorderRadius.circular(MobileRadii.pill),
                    ),
                    child: Row(
                      mainAxisSize: MainAxisSize.min,
                      children: <Widget>[
                        VerdorIcon(
                          VerdorIconKind.terminal,
                          size: 12,
                          color: t.emphasis,
                        ),
                        const SizedBox(width: 5),
                        Text(
                          '终端直跑',
                          style: TextStyle(
                            fontSize: 11.5,
                            fontWeight: FontWeight.w600,
                            color: t.emphasis,
                          ),
                        ),
                      ],
                    ),
                  ),
                  const Spacer(),
                  GestureDetector(
                    key: const ValueKey<String>('chat_quick_shell_exit_button'),
                    behavior: HitTestBehavior.opaque,
                    onTap: _exitQuickShellMode,
                    child: Container(
                      padding: const EdgeInsets.symmetric(
                        horizontal: 8,
                        vertical: 4,
                      ),
                      decoration: BoxDecoration(
                        color: t.secondary,
                        borderRadius: BorderRadius.circular(MobileRadii.pill),
                      ),
                      child: Row(
                        mainAxisSize: MainAxisSize.min,
                        children: <Widget>[
                          VerdorIcon(
                            VerdorIconKind.close,
                            size: 11.5,
                            color: t.mutedForeground,
                          ),
                          const SizedBox(width: 4),
                          Text(
                            '返回对话',
                            style: TextStyle(
                              fontSize: 11.5,
                              fontWeight: FontWeight.w500,
                              color: t.mutedForeground,
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 8),
              Row(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: <Widget>[
                  Padding(
                    padding: const EdgeInsets.only(top: 3, right: 7),
                    child: Text(
                      '\$',
                      style: TextStyle(
                        fontFamily: 'monospace',
                        fontSize: 14,
                        fontWeight: FontWeight.w700,
                        color: t.emphasis,
                      ),
                    ),
                  ),
                  Expanded(
                    child: GestureDetector(
                      behavior: HitTestBehavior.opaque,
                      onTap: () => _quickShellFocusNode.requestFocus(),
                      child: ConstrainedBox(
                        constraints: const BoxConstraints(
                          minHeight: 30,
                          maxHeight: 96,
                        ),
                        child: Stack(
                          alignment: Alignment.topLeft,
                          children: <Widget>[
                            ValueListenableBuilder<TextEditingValue>(
                              valueListenable: _quickShellCtrl,
                              builder: (_, value, _) {
                                if (value.text.isNotEmpty) {
                                  return const SizedBox.shrink();
                                }
                                return Padding(
                                  padding: const EdgeInsets.only(top: 1),
                                  child: Text(
                                    '直接运行远端命令…',
                                    style: TextStyle(
                                      fontFamily: 'monospace',
                                      fontSize: 13.5,
                                      height: 1.5,
                                      color: t.mutedForeground.withValues(
                                        alpha: 0.72,
                                      ),
                                    ),
                                  ),
                                );
                              },
                            ),
                            EditableText(
                              key: const ValueKey<String>(
                                'chat_quick_shell_input',
                              ),
                              controller: _quickShellCtrl,
                              focusNode: _quickShellFocusNode,
                              maxLines: 4,
                              minLines: 1,
                              textInputAction: TextInputAction.send,
                              style: TextStyle(
                                fontFamily: 'monospace',
                                fontSize: 13.5,
                                height: 1.5,
                                color: t.foreground,
                              ),
                              cursorColor: t.emphasis,
                              backgroundCursorColor: t.border,
                              selectionColor: t.emphasisSoft,
                              onSubmitted: (_) =>
                                  unawaited(_handleQuickShellSubmit()),
                            ),
                          ],
                        ),
                      ),
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 9),
              Row(
                children: <Widget>[
                  Expanded(
                    child: GestureDetector(
                      key: const ValueKey<String>(
                        'chat_quick_shell_continue_toggle',
                      ),
                      behavior: HitTestBehavior.opaque,
                      onTap: () => setState(
                        () => _quickShellAutoContinue =
                            !_quickShellAutoContinue,
                      ),
                      child: Container(
                        padding: const EdgeInsets.symmetric(
                          horizontal: 10,
                          vertical: 6,
                        ),
                        decoration: BoxDecoration(
                          color: _quickShellAutoContinue
                              ? t.emphasisSoft
                              : t.secondary,
                          borderRadius: BorderRadius.circular(MobileRadii.pill),
                        ),
                        child: Row(
                          mainAxisSize: MainAxisSize.min,
                          children: <Widget>[
                            VerdorIcon(
                              _quickShellAutoContinue
                                  ? VerdorIconKind.sparkles
                                  : VerdorIconKind.terminal,
                              size: 12.5,
                              color: _quickShellAutoContinue
                                  ? t.emphasis
                                  : t.mutedForeground,
                            ),
                            const SizedBox(width: 5),
                            Flexible(
                              child: Text(
                                _quickShellAutoContinue
                                    ? '运行后让助手继续回答'
                                    : '仅本地运行',
                                overflow: TextOverflow.ellipsis,
                                style: TextStyle(
                                  fontSize: 12,
                                  fontWeight: FontWeight.w500,
                                  color: _quickShellAutoContinue
                                      ? t.emphasis
                                      : t.mutedForeground,
                                ),
                              ),
                            ),
                          ],
                        ),
                      ),
                    ),
                  ),
                  const SizedBox(width: 8),
                  ValueListenableBuilder<TextEditingValue>(
                    valueListenable: _quickShellCtrl,
                    builder: (_, value, _) {
                      final canRun =
                          value.text.trim().isNotEmpty &&
                          !_isSubmittingQuickShell;
                      return GestureDetector(
                        key: const ValueKey<String>(
                          'chat_quick_shell_run_button',
                        ),
                        behavior: HitTestBehavior.opaque,
                        onTap: canRun
                            ? () => unawaited(_handleQuickShellSubmit())
                            : null,
                        child: Container(
                          height: 34,
                          padding: const EdgeInsets.symmetric(horizontal: 12),
                          alignment: Alignment.center,
                          decoration: BoxDecoration(
                            color: canRun ? t.primary : t.secondary,
                            borderRadius: BorderRadius.circular(
                              MobileRadii.pill,
                            ),
                          ),
                          child: Row(
                            mainAxisSize: MainAxisSize.min,
                            children: <Widget>[
                              VerdorIcon(
                                VerdorIconKind.play,
                                size: 13,
                                color: canRun
                                    ? t.primaryForeground
                                    : t.mutedForeground,
                              ),
                              const SizedBox(width: 4),
                              Text(
                                _isSubmittingQuickShell ? '启动中' : '运行',
                                style: TextStyle(
                                  fontSize: 12.5,
                                  fontWeight: FontWeight.w600,
                                  color: canRun
                                      ? t.primaryForeground
                                      : t.mutedForeground,
                                ),
                              ),
                            ],
                          ),
                        ),
                      );
                    },
                  ),
                ],
              ),
            ],
          ),
        ),
      ],
    );
  }

  Widget _buildAiManagedReadOnlyBar(
    PaperInkTokens t, {
    required MobileWorkspaceState wsState,
    required MobileWorkspaceNotifier wsNotifier,
    required SessionDeliveryController deliveryNotifier,
    required bool isControlMutating,
  }) {
    return Container(
      key: const ValueKey<String>('chat_composer_ai_managed_bar'),
      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 10),
      decoration: BoxDecoration(
        color: t.card,
        borderRadius: BorderRadius.circular(MobileRadii.float),
        border: Border.all(color: t.border),
        boxShadow: t.composerShadow,
      ),
      child: Row(
        children: <Widget>[
          GestureDetector(
            key: const ValueKey<String>('chat_plus_button'),
            behavior: HitTestBehavior.opaque,
            onTap: () => unawaited(
              _openPlusMenu(
                t,
                wsState,
                wsNotifier,
                deliveryNotifier,
                isAiManaged: true,
              ),
            ),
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
          const SizedBox(width: 9),
          Expanded(
            child: Text(
              '当前子对话正由上级智能体自动协同推进，接管后即可输入发言',
              style: TextStyle(
                fontSize: 12.5,
                height: 1.4,
                color: t.mutedForeground,
              ),
            ),
          ),
          const SizedBox(width: 8),
          GestureDetector(
            key: const ValueKey<String>('chat_composer_takeover_button'),
            behavior: HitTestBehavior.opaque,
            onTap: isControlMutating
                ? null
                : () => unawaited(
                    ref
                        .read(subagentInspectorProvider.notifier)
                        .takeoverActiveSession(interruptActiveTurn: false),
                  ),
            child: Container(
              padding: const EdgeInsets.symmetric(horizontal: 11, vertical: 7),
              decoration: BoxDecoration(
                color: t.primary,
                borderRadius: BorderRadius.circular(MobileRadii.pill),
              ),
              child: Text(
                isControlMutating ? '接管中…' : '立即接管',
                style: TextStyle(
                  fontSize: 12,
                  fontWeight: FontWeight.w600,
                  color: t.primaryForeground,
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildRunningIntentBar(
    PaperInkTokens t,
    MobileDeliveryIntent activeIntent,
    ValueChanged<MobileDeliveryIntent> onSelect,
  ) {
    const items = <(MobileDeliveryIntent, String, String)>[
      (MobileDeliveryIntent.enqueue, '排队', 'chat_intent_enqueue'),
      (MobileDeliveryIntent.insert, '插队', 'chat_intent_insert'),
      (MobileDeliveryIntent.sendNow, '打断重发', 'chat_intent_send_now'),
    ];

    return Row(
      children: <Widget>[
        Text(
          '发送方式',
          style: TextStyle(
            fontSize: 11,
            fontWeight: FontWeight.w500,
            color: t.mutedForeground,
          ),
        ),
        const SizedBox(width: 8),
        Container(
          padding: const EdgeInsets.all(2),
          decoration: BoxDecoration(
            color: t.segTrack,
            borderRadius: BorderRadius.circular(MobileRadii.pill),
          ),
          child: Row(
            mainAxisSize: MainAxisSize.min,
            children: <Widget>[
              for (final (intent, label, keyName) in items)
                GestureDetector(
                  key: ValueKey<String>(keyName),
                  behavior: HitTestBehavior.opaque,
                  onTap: () => onSelect(intent),
                  child: Container(
                    padding: const EdgeInsets.symmetric(
                      horizontal: 9,
                      vertical: 3.5,
                    ),
                    decoration: BoxDecoration(
                      color: activeIntent == intent
                          ? t.segThumb
                          : const Color(0x00000000),
                      borderRadius: BorderRadius.circular(MobileRadii.pill),
                    ),
                    child: Text(
                      label,
                      style: TextStyle(
                        fontSize: 11,
                        fontWeight: activeIntent == intent
                            ? FontWeight.w600
                            : FontWeight.w500,
                        color: activeIntent == intent
                            ? (intent == MobileDeliveryIntent.sendNow
                                  ? t.amber
                                  : t.emphasis)
                            : t.mutedForeground,
                      ),
                    ),
                  ),
                ),
            ],
          ),
        ),
      ],
    );
  }

  Widget _buildFeedbackBanner(
    PaperInkTokens t,
    String message,
    VoidCallback onDismiss,
  ) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 6),
      child: Container(
        width: double.infinity,
        padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 7),
        decoration: BoxDecoration(
          color: t.amberSoft,
          borderRadius: BorderRadius.circular(MobileRadii.ctrl),
          border: Border.all(color: t.amberBorder),
        ),
        child: Row(
          children: <Widget>[
            Expanded(
              child: Text(
                message,
                style: TextStyle(fontSize: 12, height: 1.4, color: t.amber),
              ),
            ),
            const SizedBox(width: 6),
            GestureDetector(
              key: const ValueKey<String>('chat_composer_dismiss_feedback'),
              behavior: HitTestBehavior.opaque,
              onTap: onDismiss,
              child: Padding(
                padding: const EdgeInsets.all(2),
                child: VerdorIcon(
                  VerdorIconKind.close,
                  size: 13,
                  color: t.amber,
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildConfigOptionPill(
    PaperInkTokens t,
    commonpb.SessionConfigOption option,
    MobileWorkspaceNotifier wsNotifier,
  ) {
    final activeChoice = option.choices
        .where((c) => c.value == option.currentValue)
        .firstOrNull;
    final label = activeChoice != null && activeChoice.label.isNotEmpty
        ? activeChoice.label
        : (option.currentValue.isNotEmpty ? option.currentValue : option.name);

    return GestureDetector(
      behavior: HitTestBehavior.opaque,
      onTap: () => unawaited(_openConfigOptionMenu(t, option, wsNotifier)),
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
}
