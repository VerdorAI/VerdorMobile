/// 派生子对话（`SubSession`）顶栏托管状态与人工接管/归还横幅（纯 `package:flutter/widgets.dart`）。
///
/// 依据 `design/0044`、`design/0083`、`design/0096` 与 `spec/0007`：
/// - 订阅 [subagentInspectorProvider] 实时呈现当前派生子对话的控制权归属；
/// - 当处于上级智能体托管（`AI_MANAGED`）时提示只读协同进度，支持选择「待当前步骤完成后接管」
///   或「立即中断并接管」显式切换人工控制；
/// - 当处于人工临时接管（`USER_TAKEN_OVER`）时支持附带简短交接备注一键交还智能体继续托管。
library;

import 'dart:async';

import 'package:flutter/widgets.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:verdor_mobile/domain/session/subagent_models.dart';
import 'package:verdor_mobile/features/state/subagent_inspector_state.dart';
import 'package:verdor_mobile/features/workspace_state.dart';
import 'package:verdor_mobile/ui/icons/verdor_icons.dart';
import 'package:verdor_mobile/ui/overlays/headless_popover.dart';
import 'package:verdor_mobile/ui/theme/paper_ink_tokens.dart';

/// 派生子对话托管观察、接管与交还控制横幅组件。
///
/// 当当前活跃会话为常规顶层用户会话时自动收起为零尺寸占位；需挂载于 `ProviderScope` 子树中。
class SubSessionControlBanner extends ConsumerWidget {
  /// 构造子对话托管控制横幅。
  const SubSessionControlBanner({super.key, required this.tokens});

  /// 当前双配色四态主题令牌。
  final PaperInkTokens tokens;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final inspectorState = ref.watch(subagentInspectorProvider);
    final activeSession = ref.watch(
      mobileWorkspaceProvider.select((s) => s.activeSession),
    );
    final activeTurnRunning = ref.watch(
      mobileWorkspaceProvider.select((s) => s.activeTurnRunning),
    );

    var banner = inspectorState.activeControlBanner;
    if (!banner.shouldShowBanner && activeSession != null) {
      if (activeSession.controlMode != MobileSessionControlMode.userStandard ||
          activeSession.parentSessionId.trim().isNotEmpty) {
        banner = SessionControlBannerState(
          mode: activeSession.controlMode,
          parentSessionId: activeSession.parentSessionId,
          spawnPurpose: activeSession.spawnPurpose,
        );
      }
    }
    if (!banner.shouldShowBanner) {
      return const SizedBox.shrink();
    }

    final t = tokens;
    final isAiManaged = banner.isAiManaged;
    final isTakenOver = banner.isUserTakenOver;
    final mutating = inspectorState.isControlMutating;
    final purpose = banner.spawnPurpose.trim();
    final parentId = banner.parentSessionId.trim();

    final String primaryCopy;
    if (isAiManaged) {
      primaryCopy = '当前子对话正由上级智能体自动协同推进';
    } else if (isTakenOver) {
      primaryCopy = '您已临时接管此子对话';
    } else {
      primaryCopy = '当前为协同派生子对话';
    }

    final bgColor = isTakenOver ? t.amberSoft : t.emphasisSoft;
    final accentColor = isTakenOver ? t.amber : t.emphasis;

    return Container(
      key: const ValueKey<String>('subsession_control_banner'),
      width: double.infinity,
      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
      decoration: BoxDecoration(
        color: bgColor,
        border: Border(bottom: BorderSide(color: t.borderSubtle)),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        mainAxisSize: MainAxisSize.min,
        children: <Widget>[
          Row(
            children: <Widget>[
              VerdorIcon(VerdorIconKind.bot, size: 14.5, color: accentColor),
              const SizedBox(width: 7),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: <Widget>[
                    Text(
                      primaryCopy,
                      style: TextStyle(
                        fontSize: 12,
                        fontWeight: FontWeight.w600,
                        color: accentColor,
                      ),
                    ),
                    if (purpose.isNotEmpty)
                      Padding(
                        padding: const EdgeInsets.only(top: 1.5),
                        child: Text(
                          '任务目标：$purpose',
                          maxLines: 1,
                          overflow: TextOverflow.ellipsis,
                          style: TextStyle(
                            fontSize: 11,
                            color: t.mutedForeground,
                          ),
                        ),
                      ),
                  ],
                ),
              ),
              if (parentId.isNotEmpty) ...<Widget>[
                const SizedBox(width: 6),
                GestureDetector(
                  key: const ValueKey<String>('subsession_back_parent_button'),
                  behavior: HitTestBehavior.opaque,
                  onTap: () => unawaited(
                    ref
                        .read(mobileWorkspaceProvider.notifier)
                        .selectSession(parentId),
                  ),
                  child: Container(
                    padding: const EdgeInsets.symmetric(
                      horizontal: 8,
                      vertical: 4.5,
                    ),
                    decoration: BoxDecoration(
                      color: t.card,
                      borderRadius: BorderRadius.circular(MobileRadii.pill),
                      border: Border.all(color: t.border),
                    ),
                    child: Text(
                      '返回主对话',
                      style: TextStyle(
                        fontSize: 11,
                        fontWeight: FontWeight.w500,
                        color: t.foreground,
                      ),
                    ),
                  ),
                ),
              ],
              if (isAiManaged) ...<Widget>[
                const SizedBox(width: 6),
                GestureDetector(
                  key: const ValueKey<String>('subsession_takeover_button'),
                  behavior: HitTestBehavior.opaque,
                  onTap: mutating
                      ? null
                      : () => unawaited(_openTakeoverMenu(context, ref, t)),
                  child: Container(
                    padding: const EdgeInsets.symmetric(
                      horizontal: 9,
                      vertical: 5,
                    ),
                    decoration: BoxDecoration(
                      color: t.primary,
                      borderRadius: BorderRadius.circular(MobileRadii.pill),
                    ),
                    child: Text(
                      mutating ? '处理中…' : '接管对话',
                      style: TextStyle(
                        fontSize: 11.5,
                        fontWeight: FontWeight.w600,
                        color: t.primaryForeground,
                      ),
                    ),
                  ),
                ),
              ] else if (isTakenOver) ...<Widget>[
                const SizedBox(width: 6),
                GestureDetector(
                  key: const ValueKey<String>('subsession_release_button'),
                  behavior: HitTestBehavior.opaque,
                  onTap: mutating
                      ? null
                      : () => unawaited(
                          _openHandbackPopover(
                            context,
                            ref,
                            t,
                            activeTurnRunning: activeTurnRunning,
                          ),
                        ),
                  child: Container(
                    padding: const EdgeInsets.symmetric(
                      horizontal: 9,
                      vertical: 5,
                    ),
                    decoration: BoxDecoration(
                      color: t.primary,
                      borderRadius: BorderRadius.circular(MobileRadii.pill),
                    ),
                    child: Text(
                      mutating ? '处理中…' : '交还智能体托管',
                      style: TextStyle(
                        fontSize: 11.5,
                        fontWeight: FontWeight.w600,
                        color: t.primaryForeground,
                      ),
                    ),
                  ),
                ),
              ],
            ],
          ),
          if (inspectorState.errorMessage != null &&
              inspectorState.errorMessage!.trim().isNotEmpty)
            Padding(
              padding: const EdgeInsets.only(top: 5),
              child: Text(
                inspectorState.errorMessage!,
                style: TextStyle(fontSize: 11, color: t.destructive),
              ),
            ),
        ],
      ),
    );
  }

  Future<void> _openTakeoverMenu(
    BuildContext context,
    WidgetRef ref,
    PaperInkTokens t,
  ) async {
    final interrupt = await showAdaptiveContextMenu<bool>(
      context: context,
      tokens: t,
      headerLabel: '选择接管子对话方式',
      actions: const <HeadlessMenuAction<bool>>[
        HeadlessMenuAction<bool>(
          value: false,
          label: '待当前步骤完成后接管',
          subtitle: '让正在执行的当前步骤平稳收尾，随后转由您输入指令',
          icon: VerdorIconKind.pause,
        ),
        HeadlessMenuAction<bool>(
          value: true,
          label: '立即中断并接管',
          subtitle: '立刻停止当前执行回合，马上由您接手对话',
          icon: VerdorIconKind.stop,
          destructive: true,
        ),
      ],
    );
    if (interrupt == null || !context.mounted) {
      return;
    }
    await ref
        .read(subagentInspectorProvider.notifier)
        .takeoverActiveSession(interruptActiveTurn: interrupt);
  }

  Future<void> _openHandbackPopover(
    BuildContext context,
    WidgetRef ref,
    PaperInkTokens t, {
    required bool activeTurnRunning,
  }) async {
    final submitted =
        await showHeadlessPopover<({String note, bool interruptIfRunning})>(
          context: context,
          tokens: t,
          themedBuilder: (dialogCtx, liveTokens) => _HandbackNoteSheet(
            tokens: liveTokens,
            dialogContext: dialogCtx,
            activeTurnRunning: activeTurnRunning,
          ),
        );
    if (submitted == null || !context.mounted) {
      return;
    }
    await ref
        .read(subagentInspectorProvider.notifier)
        .releaseActiveSessionControl(
          interruptIfRunning: submitted.interruptIfRunning,
          handbackNote: submitted.note,
        );
  }
}

// ==============================
// 私有交还控制权附言输入弹层
// ==============================

class _HandbackNoteSheet extends StatefulWidget {
  const _HandbackNoteSheet({
    required this.tokens,
    required this.dialogContext,
    required this.activeTurnRunning,
  });

  final PaperInkTokens tokens;
  final BuildContext dialogContext;
  final bool activeTurnRunning;

  @override
  State<_HandbackNoteSheet> createState() => _HandbackNoteSheetState();
}

class _HandbackNoteSheetState extends State<_HandbackNoteSheet> {
  final TextEditingController _noteCtrl = TextEditingController();
  final FocusNode _noteFocus = FocusNode();
  late bool _interruptRunning = widget.activeTurnRunning;

  @override
  void dispose() {
    _noteCtrl.dispose();
    _noteFocus.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final t = widget.tokens;
    final shouldInterrupt = widget.activeTurnRunning && _interruptRunning;
    return Padding(
      padding: const EdgeInsets.all(6),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        crossAxisAlignment: CrossAxisAlignment.start,
        children: <Widget>[
          Text(
            '交还智能体托管',
            style: TextStyle(
              fontSize: 15,
              fontWeight: FontWeight.w700,
              color: t.foreground,
            ),
          ),
          const SizedBox(height: 5),
          Text(
            '可填写简短交接备注（选填），帮助上级智能体了解您刚才调整的内容。',
            style: TextStyle(
              fontSize: 12.5,
              height: 1.5,
              color: t.mutedForeground,
            ),
          ),
          if (widget.activeTurnRunning) ...<Widget>[
            const SizedBox(height: 10),
            GestureDetector(
              key: const ValueKey<String>(
                'subsession_handback_interrupt_toggle',
              ),
              behavior: HitTestBehavior.opaque,
              onTap: () =>
                  setState(() => _interruptRunning = !_interruptRunning),
              child: Container(
                padding: const EdgeInsets.symmetric(
                  horizontal: 10,
                  vertical: 8,
                ),
                decoration: BoxDecoration(
                  color: _interruptRunning ? t.amberSoft : t.sidebar,
                  borderRadius: BorderRadius.circular(MobileRadii.ctrl),
                  border: Border.all(
                    color: _interruptRunning ? t.amberBorder : t.border,
                  ),
                ),
                child: Row(
                  children: <Widget>[
                    Container(
                      width: 17,
                      height: 17,
                      alignment: Alignment.center,
                      decoration: BoxDecoration(
                        color: _interruptRunning ? t.primary : t.card,
                        borderRadius: BorderRadius.circular(4),
                        border: Border.all(
                          color: _interruptRunning ? t.primary : t.border,
                        ),
                      ),
                      child: _interruptRunning
                          ? VerdorIcon(
                              VerdorIconKind.check,
                              size: 11.5,
                              color: t.primaryForeground,
                            )
                          : null,
                    ),
                    const SizedBox(width: 8),
                    Expanded(
                      child: Text(
                        '同时中断当前正在生成的回复',
                        style: TextStyle(
                          fontSize: 12.5,
                          fontWeight: FontWeight.w500,
                          color: t.foreground,
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ],
          const SizedBox(height: 10),
          GestureDetector(
            behavior: HitTestBehavior.opaque,
            onTap: () => _noteFocus.requestFocus(),
            child: Container(
              width: double.infinity,
              constraints: const BoxConstraints(minHeight: 64, maxHeight: 112),
              padding: const EdgeInsets.symmetric(horizontal: 11, vertical: 9),
              decoration: BoxDecoration(
                color: t.card,
                borderRadius: BorderRadius.circular(MobileRadii.ctrl),
                border: Border.all(color: t.input),
              ),
              child: Stack(
                alignment: Alignment.topLeft,
                children: <Widget>[
                  ValueListenableBuilder<TextEditingValue>(
                    valueListenable: _noteCtrl,
                    builder: (_, val, _) {
                      if (val.text.isNotEmpty) {
                        return const SizedBox.shrink();
                      }
                      return Text(
                        '例如：已确认使用生产环境配置，请继续完成迁移脚本…',
                        style: TextStyle(
                          fontSize: 13,
                          height: 1.45,
                          color: t.mutedForeground.withValues(alpha: 0.72),
                        ),
                      );
                    },
                  ),
                  EditableText(
                    controller: _noteCtrl,
                    focusNode: _noteFocus,
                    maxLines: 3,
                    minLines: 2,
                    style: TextStyle(
                      fontSize: 13,
                      height: 1.45,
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
          const SizedBox(height: 12),
          Row(
            children: <Widget>[
              Expanded(
                child: GestureDetector(
                  behavior: HitTestBehavior.opaque,
                  onTap: () => Navigator.of(widget.dialogContext).pop(),
                  child: Container(
                    height: 36,
                    alignment: Alignment.center,
                    decoration: BoxDecoration(
                      color: t.secondary,
                      borderRadius: BorderRadius.circular(MobileRadii.ctrl),
                    ),
                    child: Text(
                      '取消',
                      style: TextStyle(
                        fontSize: 13,
                        fontWeight: FontWeight.w500,
                        color: t.foreground,
                      ),
                    ),
                  ),
                ),
              ),
              const SizedBox(width: 8),
              Expanded(
                child: GestureDetector(
                  key: const ValueKey<String>(
                    'subsession_confirm_release_button',
                  ),
                  behavior: HitTestBehavior.opaque,
                  onTap: () => Navigator.of(widget.dialogContext).pop((
                    note: _noteCtrl.text.trim(),
                    interruptIfRunning: shouldInterrupt,
                  )),
                  child: Container(
                    height: 36,
                    alignment: Alignment.center,
                    decoration: BoxDecoration(
                      color: t.primary,
                      borderRadius: BorderRadius.circular(MobileRadii.ctrl),
                    ),
                    child: Text(
                      shouldInterrupt ? '中断并交还托管' : '确认交还',
                      style: TextStyle(
                        fontSize: 13,
                        fontWeight: FontWeight.w600,
                        color: t.primaryForeground,
                      ),
                    ),
                  ),
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }
}
