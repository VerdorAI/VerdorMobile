/// 进机默认中屏欢迎舞台、流式建会准备进度与多模态素笺输入舱（纯 `package:flutter/widgets.dart`）。
///
/// 依据 `design/0018`、`design/0057`、`design/0083`、`design/0086`、`design/0094`、
/// `design/0096` 与 `spec/0007`：
/// - 以双配色四态（`design/0083`）微暖环境光晕为底，承载顶栏三件套（侧栏开关、电脑快切胶囊、全屏工作区入口）；
/// - 中央舞台展示连接状态与延迟、分时段中文问候、项目与技能无头快选胶囊及快捷建议行；
/// - 底部停靠「素笺输入舱」，支持相机/相册/文档多模态附件采集与 `WarmupHarness` 动态智能体选型；
/// - 点击发送首条消息时优先走 `CreateSessionStream` 流式建会，实时呈现自然中文准备步骤；
///   若遇智能体未登录（`bootstrapAuthPrompt`），无损保留输入草稿与已选附件并展示浏览器授权引导；
///   收到 `ready.session` 后应用模式配置并连同草稿附件一并发送首轮消息。
library;

import 'dart:async';
import 'dart:math' as math;

import 'package:flutter/widgets.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:verdor_mobile/core/gen/verdor/core/v1/common.pb.dart'
    as commonpb;
import 'package:verdor_mobile/core/gen/verdor/core/v1/common.pbenum.dart'
    as commonv1;
import 'package:verdor_mobile/core/gen/verdor/core/v1/project.pb.dart'
    as projv1;
import 'package:verdor_mobile/core/gen/verdor/core/v1/workspace.pb.dart'
    as wsv1;
import 'package:verdor_mobile/domain/approval/ask_question_models.dart';
import 'package:verdor_mobile/domain/session/delivery_queue_models.dart';
import 'package:verdor_mobile/features/connection/connection_sheets.dart';
import 'package:verdor_mobile/features/state/session_delivery_state.dart';
import 'package:verdor_mobile/features/workspace_state.dart';
import 'package:verdor_mobile/platform/platform_ports.dart';
import 'package:verdor_mobile/transport/transport_contracts.dart';
import 'package:verdor_mobile/ui/icons/verdor_icons.dart';
import 'package:verdor_mobile/ui/overlays/headless_popover.dart';
import 'package:verdor_mobile/ui/renderers/composer_attachment_strip.dart';
import 'package:verdor_mobile/ui/renderers/media_lightbox_viewer.dart';
import 'package:verdor_mobile/ui/renderers/mention_slash_popover_renderer.dart';
import 'package:verdor_mobile/ui/theme/paper_ink_tokens.dart';

/// 进机默认中屏欢迎舞台与素笺输入舱。
///
/// 需放置在具有明确宽高约束的三栏中屏容器内，并处于 `ProviderScope` 祖先树之下。
class WelcomeStageView extends ConsumerStatefulWidget {
  /// 构造欢迎舞台视图。
  const WelcomeStageView({
    super.key,
    required this.tokens,
    required this.deviceId,
    required this.onOpenSidebar,
    required this.onOpenWorkspace,
    required this.onSwitchDevice,
    required this.onOpenSubpage,
    required this.onSessionStarted,
  });

  /// 当前双配色四态主题令牌（`design/0083`）。
  final PaperInkTokens tokens;

  /// 当前所在电脑标识。
  final String deviceId;

  /// 展开左翼侧栏抽屉回调。
  final VoidCallback onOpenSidebar;

  /// 平推进入右翼全屏工作区回调。
  final VoidCallback onOpenWorkspace;

  /// 切换其他电脑回调。
  final ValueChanged<String> onSwitchDevice;

  /// 打开独立二级页回调。
  final ValueChanged<String> onOpenSubpage;

  /// 发送首条消息并成功创建新会话后的回调。
  final ValueChanged<String> onSessionStarted;

  @override
  ConsumerState<WelcomeStageView> createState() => _WelcomeStageViewState();
}

// ==============================
// 私有欢迎舞台状态、流式建会进度、认证引导卡片与多模态输入舱
// ==============================

enum _WelcomePlusAction {
  camera,
  photoLibrary,
  document,
  pickProject,
  pickSkills,
  refreshNode,
}

class _WelcomeStageViewState extends ConsumerState<WelcomeStageView> {
  static const List<String> _suggestedPrompts = <String>[
    '检查当前未提交代码改动',
    '总结最近一次任务进度',
    '运行项目测试并定位异常',
  ];

  final TextEditingController _promptCtrl = TextEditingController();
  final FocusNode _promptFocusNode = FocusNode();
  bool _suppressTriggerSync = false;

  String? _selectedWorkspaceRoot;
  String? _selectedProjectLabel;
  final Set<String> _selectedSkills = <String>{};

  commonv1.HarnessKind? _selectedHarnessKind;
  String? _selectedHarnessName;
  String? _selectedModelId;
  String? _selectedModelLabel;

  String? _selectedModeOptionId;
  String? _selectedModeValue;
  String? _selectedModeLabel;

  final Map<commonv1.HarnessKind, List<commonpb.SessionConfigOption>>
  _warmedOptionsByHarness =
      <commonv1.HarnessKind, List<commonpb.SessionConfigOption>>{};

  bool _submitting = false;

  @override
  void initState() {
    super.initState();
    _promptCtrl.addListener(_handlePromptValueChanged);
  }

  @override
  void didUpdateWidget(covariant WelcomeStageView oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (oldWidget.deviceId != widget.deviceId) {
      _selectedWorkspaceRoot = null;
      _selectedProjectLabel = null;
      _selectedSkills.clear();
      _selectedHarnessKind = null;
      _selectedHarnessName = null;
      _selectedModelId = null;
      _selectedModelLabel = null;
      _selectedModeOptionId = null;
      _selectedModeValue = null;
      _selectedModeLabel = null;
      _warmedOptionsByHarness.clear();
    }
  }

  @override
  void dispose() {
    _promptCtrl.removeListener(_handlePromptValueChanged);
    _promptCtrl.dispose();
    _promptFocusNode.dispose();
    super.dispose();
  }

  void _handlePromptValueChanged() {
    if (_suppressTriggerSync || !mounted) {
      return;
    }
    final val = _promptCtrl.value;
    ref
        .read(sessionDeliveryProvider.notifier)
        .onComposerTextChanged(
          val.text,
          val.selection.baseOffset,
          workspaceRootOverride: _selectedWorkspaceRoot,
        );
  }

  void _applyProgrammaticText(String nextText, int cursorOffset) {
    final clamped = cursorOffset.clamp(0, nextText.length);
    _suppressTriggerSync = true;
    try {
      _promptCtrl.value = TextEditingValue(
        text: nextText,
        selection: TextSelection.collapsed(offset: clamped),
      );
    } finally {
      _suppressTriggerSync = false;
    }
  }

  Future<void> _handleSend() async {
    final prompt = _promptCtrl.text.trim();
    final deliveryNotifier = ref.read(sessionDeliveryProvider.notifier);
    final preservedAttachments = List<ComposerAttachmentDraft>.from(
      ref.read(sessionDeliveryProvider).attachments,
    );
    if ((prompt.isEmpty && preservedAttachments.isEmpty) || _submitting) {
      return;
    }

    setState(() => _submitting = true);
    try {
      final wsNotifier = ref.read(mobileWorkspaceProvider.notifier);
      final sid = await deliveryNotifier.startStreamCreateSession(
        workspaceRoot: _selectedWorkspaceRoot,
        harnessKind: _selectedHarnessKind,
        modelId: _selectedModelId ?? '',
        enabledSkills: _selectedSkills.toList(growable: false),
      );
      if (!mounted) {
        return;
      }

      if (sid == null || sid.isEmpty) {
        // 遇到未登录引擎或建会失败：无损保留 _promptCtrl 与已选附件草稿。
        if (preservedAttachments.isNotEmpty &&
            ref.read(sessionDeliveryProvider).attachments.isEmpty) {
          deliveryNotifier.restoreAttachments(preservedAttachments);
        }
        return;
      }

      // 采纳新会话切换 activeSessionId 时若触发切片重置，先还原欢迎页已选附件再一并投递首轮消息。
      if (preservedAttachments.isNotEmpty &&
          ref.read(sessionDeliveryProvider).attachments.isEmpty) {
        deliveryNotifier.restoreAttachments(preservedAttachments);
      }

      if (_selectedModeOptionId != null &&
          _selectedModeValue != null &&
          _selectedModeValue!.isNotEmpty) {
        await wsNotifier.setSessionConfigOption(
          optionId: _selectedModeOptionId!,
          value: _selectedModeValue!,
        );
      }

      final submitted = await deliveryNotifier.submitComposerTurn(prompt);
      if (!mounted) {
        return;
      }
      if (submitted) {
        _applyProgrammaticText('', 0);
      } else {
        wsNotifier.injectRestoredComposerDraft(
          prompt: prompt,
          attachments: ref.read(sessionDeliveryProvider).attachments,
        );
        _applyProgrammaticText('', 0);
      }
      widget.onSessionStarted(sid);
    } finally {
      if (mounted) {
        setState(() => _submitting = false);
      }
    }
  }

  void _applySuggestion(String prompt) {
    _applyProgrammaticText(prompt, prompt.length);
    _promptFocusNode.requestFocus();
  }

  Future<void> _openDraftAttachmentLightbox(
    PaperInkTokens t,
    List<ComposerAttachmentDraft> drafts,
    int tappedIndex,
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
    final wsNotifier = ref.read(mobileWorkspaceProvider.notifier);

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

  Future<void> _openMachineSwitcher(
    PaperInkTokens t,
    MobileWorkspaceState state,
  ) async {
    await showHeadlessPopover<void>(
      context: context,
      tokens: t,
      builder: (_) => DeviceQuickPickerSheet(
        tokens: t,
        devices: state.devices,
        activeDeviceId: state.activeDeviceId.isNotEmpty
            ? state.activeDeviceId
            : widget.deviceId,
        onSelect: widget.onSwitchDevice,
        onOpenDevicesTab: () => widget.onOpenSubpage('/settings'),
      ),
    );
  }

  Future<void> _openProjectPicker(
    PaperInkTokens t,
    MobileWorkspaceState state,
  ) async {
    await showHeadlessPopover<void>(
      context: context,
      tokens: t,
      builder: (ctx) => Column(
        mainAxisSize: MainAxisSize.min,
        crossAxisAlignment: CrossAxisAlignment.start,
        children: <Widget>[
          Padding(
            padding: const EdgeInsets.fromLTRB(6, 2, 6, 10),
            child: Row(
              children: <Widget>[
                VerdorIcon(VerdorIconKind.folder, size: 15, color: t.emphasis),
                const SizedBox(width: 7),
                Text(
                  '选择关联项目',
                  style: TextStyle(
                    fontSize: 15,
                    fontWeight: FontWeight.w700,
                    color: t.foreground,
                  ),
                ),
              ],
            ),
          ),
          if (state.projects.isEmpty)
            Container(
              width: double.infinity,
              padding: const EdgeInsets.all(12),
              decoration: BoxDecoration(
                color: t.sidebar,
                borderRadius: BorderRadius.circular(MobileRadii.ctrl),
                border: Border.all(color: t.border),
              ),
              child: Text(
                state.activeWorkspaceRoot.isNotEmpty
                    ? '当前已就绪默认目录：${_pathBasename(state.activeWorkspaceRoot)}'
                    : '暂未发现已登记项目，请先在电脑端添加项目目录。',
                style: TextStyle(
                  fontSize: 12.5,
                  height: 1.5,
                  color: t.mutedForeground,
                ),
              ),
            )
          else ...<Widget>[
            _buildProjectOption(
              ctx,
              t,
              label: '使用默认工作区',
              subtitle: state.activeWorkspaceRoot.isNotEmpty
                  ? _pathBasename(state.activeWorkspaceRoot)
                  : '随最近活跃目录自动匹配',
              selected: _selectedWorkspaceRoot == null,
              onTap: () {
                setState(() {
                  _selectedWorkspaceRoot = null;
                  _selectedProjectLabel = null;
                });
                Navigator.of(ctx).pop();
              },
            ),
            for (final project in state.projects)
              _buildProjectOption(
                ctx,
                t,
                label: _resolveProjectName(project),
                subtitle: _resolveProjectRoot(project),
                selected:
                    _selectedWorkspaceRoot != null &&
                    _selectedWorkspaceRoot == _resolveProjectRoot(project),
                onTap: () {
                  final root = _resolveProjectRoot(project);
                  setState(() {
                    _selectedWorkspaceRoot = root;
                    _selectedProjectLabel = _resolveProjectName(project);
                  });
                  Navigator.of(ctx).pop();
                },
              ),
          ],
        ],
      ),
    );
  }

  Widget _buildProjectOption(
    BuildContext ctx,
    PaperInkTokens t, {
    required String label,
    required String subtitle,
    required bool selected,
    required VoidCallback onTap,
  }) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 6),
      child: GestureDetector(
        behavior: HitTestBehavior.opaque,
        onTap: onTap,
        child: Container(
          padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 9),
          decoration: BoxDecoration(
            color: selected ? t.emphasisSoft : const Color(0x00000000),
            borderRadius: BorderRadius.circular(MobileRadii.ctrl),
          ),
          child: Row(
            children: <Widget>[
              VerdorIcon(
                VerdorIconKind.folder,
                size: 15,
                color: selected ? t.emphasis : t.mutedForeground,
              ),
              const SizedBox(width: 9),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: <Widget>[
                    Text(
                      label,
                      overflow: TextOverflow.ellipsis,
                      style: TextStyle(
                        fontSize: 13.5,
                        fontWeight: selected
                            ? FontWeight.w600
                            : FontWeight.w500,
                        color: selected ? t.emphasis : t.foreground,
                      ),
                    ),
                    if (subtitle.isNotEmpty)
                      Text(
                        subtitle,
                        overflow: TextOverflow.ellipsis,
                        style: TextStyle(
                          fontSize: 11.5,
                          color: t.mutedForeground,
                        ),
                      ),
                  ],
                ),
              ),
              if (selected)
                VerdorIcon(VerdorIconKind.check, size: 15, color: t.emphasis),
            ],
          ),
        ),
      ),
    );
  }

  Future<void> _openSkillsPicker(
    PaperInkTokens t,
    MobileWorkspaceState state,
  ) async {
    await showHeadlessPopover<void>(
      context: context,
      tokens: t,
      builder: (_) => _SkillsMultiPickerSheet(
        tokens: t,
        skills: state.availableSkills,
        initialSelected: _selectedSkills,
        onChanged: (next) {
          setState(() {
            _selectedSkills
              ..clear()
              ..addAll(next);
          });
        },
      ),
    );
  }

  Future<void> _openPlusMenu(
    PaperInkTokens t,
    MobileWorkspaceState state,
  ) async {
    final deliveryNotifier = ref.read(sessionDeliveryProvider.notifier);
    final selected = await showAdaptiveContextMenu<_WelcomePlusAction>(
      context: context,
      tokens: t,
      headerLabel: '添加附件与上下文',
      actions: <HeadlessMenuAction<_WelcomePlusAction>>[
        const HeadlessMenuAction<_WelcomePlusAction>(
          value: _WelcomePlusAction.camera,
          label: '拍照',
          subtitle: '拍摄照片随首条消息一并发送',
          icon: VerdorIconKind.camera,
        ),
        const HeadlessMenuAction<_WelcomePlusAction>(
          value: _WelcomePlusAction.photoLibrary,
          label: '相册选图',
          subtitle: '从系统相册选择图片（单张上限 10 MB）',
          icon: VerdorIconKind.image,
        ),
        const HeadlessMenuAction<_WelcomePlusAction>(
          value: _WelcomePlusAction.document,
          label: '添加文档',
          subtitle: '选择代码或参考资料（单个上限 4 MB）',
          icon: VerdorIconKind.paperclip,
        ),
        HeadlessMenuAction<_WelcomePlusAction>(
          value: _WelcomePlusAction.pickProject,
          label: '项目目录',
          subtitle: _selectedProjectLabel ?? '选择本次对话关联的代码项目',
          icon: VerdorIconKind.folder,
        ),
        HeadlessMenuAction<_WelcomePlusAction>(
          value: _WelcomePlusAction.pickSkills,
          label: '技能',
          subtitle: _selectedSkills.isEmpty
              ? '按需开启当前电脑可用技能'
              : '已启用 ${_selectedSkills.length} 项技能',
          icon: VerdorIconKind.sparkles,
        ),
        const HeadlessMenuAction<_WelcomePlusAction>(
          value: _WelcomePlusAction.refreshNode,
          label: '刷新节点',
          subtitle: '重新同步电脑项目、技能与智能体列表',
          icon: VerdorIconKind.server,
        ),
      ],
    );
    if (!mounted || selected == null) {
      return;
    }
    switch (selected) {
      case _WelcomePlusAction.camera:
        await deliveryNotifier.pickAttachments(MobileMediaSource.camera);
      case _WelcomePlusAction.photoLibrary:
        await deliveryNotifier.pickAttachments(MobileMediaSource.photoLibrary);
      case _WelcomePlusAction.document:
        await deliveryNotifier.pickAttachments(MobileMediaSource.document);
      case _WelcomePlusAction.pickProject:
        await _openProjectPicker(t, state);
      case _WelcomePlusAction.pickSkills:
        await _openSkillsPicker(t, state);
      case _WelcomePlusAction.refreshNode:
        final targetId = state.activeDeviceId.isNotEmpty
            ? state.activeDeviceId
            : widget.deviceId;
        if (targetId.isNotEmpty) {
          await ref
              .read(mobileWorkspaceProvider.notifier)
              .connectToDevice(targetId);
        }
    }
  }

  Future<void> _openPermissionPicker(
    PaperInkTokens t,
    MobileWorkspaceState state,
  ) async {
    final activeKind = _resolveEffectiveHarnessKind(state);
    var options = activeKind != null
        ? _warmedOptionsByHarness[activeKind]
        : null;
    if ((options == null || options.isEmpty) && activeKind != null) {
      options = await ref
          .read(mobileWorkspaceProvider.notifier)
          .warmupHarnessOptions(activeKind);
      if (!mounted) {
        return;
      }
      if (options.isNotEmpty) {
        setState(() => _warmedOptionsByHarness[activeKind] = options!);
      }
    }

    final modeOpt = _findModeOption(options ?? state.configOptions);
    if (modeOpt == null || modeOpt.choices.isEmpty) {
      await showAdaptiveContextMenu<String>(
        context: context,
        tokens: t,
        headerLabel: '权限模式',
        actions: const <HeadlessMenuAction<String>>[
          HeadlessMenuAction<String>(
            value: 'ask',
            label: '按需询问',
            subtitle: '执行敏感操作前先在手机上向您确认',
            icon: VerdorIconKind.shield,
            selected: true,
          ),
        ],
      );
      return;
    }

    final currentVal = _selectedModeValue ?? modeOpt.currentValue;
    final picked = await showAdaptiveContextMenu<String>(
      context: context,
      tokens: t,
      headerLabel: modeOpt.name.isNotEmpty ? modeOpt.name : '权限模式',
      actions: modeOpt.choices
          .map(
            (c) => HeadlessMenuAction<String>(
              value: c.value,
              label: c.label.isNotEmpty ? c.label : c.value,
              subtitle: c.description.isNotEmpty ? c.description : null,
              selected: c.value == currentVal,
            ),
          )
          .toList(growable: false),
    );
    if (!mounted || picked == null) {
      return;
    }
    final choice = modeOpt.choices.where((c) => c.value == picked).firstOrNull;
    setState(() {
      _selectedModeOptionId = modeOpt.id;
      _selectedModeValue = picked;
      _selectedModeLabel = choice != null && choice.label.isNotEmpty
          ? choice.label
          : picked;
    });
  }

  Future<void> _openHarnessModelPicker(
    PaperInkTokens t,
    MobileWorkspaceState state,
  ) async {
    await showHeadlessPopover<void>(
      context: context,
      tokens: t,
      builder: (_) => _HarnessModelPickerSheet(
        tokens: t,
        harnesses: state.availableHarnesses,
        initialKind: _resolveEffectiveHarnessKind(state),
        initialModelId: _selectedModelId,
        cachedOptions: _warmedOptionsByHarness,
        onWarmup: (kind) => ref
            .read(mobileWorkspaceProvider.notifier)
            .warmupHarnessOptions(kind),
        onCacheOptions: (kind, opts) {
          if (mounted) {
            setState(() => _warmedOptionsByHarness[kind] = opts);
          }
        },
        onSelect:
            ({
              required commonv1.HarnessKind kind,
              required String harnessName,
              required String modelId,
              required String modelLabel,
              commonpb.SessionConfigOption? modeOption,
            }) {
              setState(() {
                _selectedHarnessKind = kind;
                _selectedHarnessName = harnessName;
                _selectedModelId = modelId;
                _selectedModelLabel = modelLabel;
                if (modeOption != null && _selectedModeValue == null) {
                  _selectedModeOptionId = modeOption.id;
                  _selectedModeValue = modeOption.currentValue;
                  final match = modeOption.choices
                      .where((c) => c.value == modeOption.currentValue)
                      .firstOrNull;
                  _selectedModeLabel = match != null && match.label.isNotEmpty
                      ? match.label
                      : null;
                }
              });
            },
      ),
    );
  }

  commonv1.HarnessKind? _resolveEffectiveHarnessKind(
    MobileWorkspaceState state,
  ) {
    if (_selectedHarnessKind != null) {
      return _selectedHarnessKind;
    }
    for (final h in state.availableHarnesses) {
      if (h.available) {
        return h.kind;
      }
    }
    return state.availableHarnesses.isNotEmpty
        ? state.availableHarnesses.first.kind
        : null;
  }

  String _resolveDeviceName(MobileWorkspaceState state) {
    for (final d in state.devices) {
      if (d.daemonId == widget.deviceId) {
        return d.displayName;
      }
    }
    return state.activeDevice?.displayName ?? '我的电脑';
  }

  EndpointProfile? _resolveDeviceProfile(MobileWorkspaceState state) {
    for (final d in state.devices) {
      if (d.daemonId == widget.deviceId) {
        return d;
      }
    }
    return state.activeDevice;
  }

  String _resolvePermissionLabel(MobileWorkspaceState state) {
    if (_selectedModeLabel != null && _selectedModeLabel!.isNotEmpty) {
      return _selectedModeLabel!;
    }
    final activeKind = _resolveEffectiveHarnessKind(state);
    final options = activeKind != null
        ? (_warmedOptionsByHarness[activeKind] ?? state.configOptions)
        : state.configOptions;
    final modeOpt = _findModeOption(options);
    if (modeOpt != null && modeOpt.currentValue.isNotEmpty) {
      final match = modeOpt.choices
          .where((c) => c.value == modeOpt.currentValue)
          .firstOrNull;
      if (match != null && match.label.isNotEmpty) {
        return match.label;
      }
    }
    return '按需询问';
  }

  String _resolveHarnessPillLabel(MobileWorkspaceState state) {
    if (_selectedModelLabel != null && _selectedModelLabel!.isNotEmpty) {
      return _selectedModelLabel!;
    }
    if (_selectedHarnessName != null && _selectedHarnessName!.isNotEmpty) {
      return _selectedHarnessName!;
    }
    final firstAvailable = state.availableHarnesses
        .where((h) => h.available)
        .firstOrNull;
    if (firstAvailable != null && firstAvailable.displayName.isNotEmpty) {
      return firstAvailable.displayName;
    }
    return '选择智能体';
  }

  @override
  Widget build(BuildContext context) {
    final t = widget.tokens;
    final state = ref.watch(mobileWorkspaceProvider);
    final deliveryState = ref.watch(sessionDeliveryProvider);
    final deliveryNotifier = ref.read(sessionDeliveryProvider.notifier);
    final deviceName = _resolveDeviceName(state);
    final deviceProfile = _resolveDeviceProfile(state);
    final topPad = MediaQuery.paddingOf(context).top;
    final safeBottom = MediaQuery.paddingOf(context).bottom;
    final viewInsetsBottom = MediaQuery.viewInsetsOf(context).bottom;
    final bottomPad = math.max(safeBottom, viewInsetsBottom) + 10;

    return ColoredBox(
      color: t.background,
      child: DecoratedBox(
        decoration: BoxDecoration(gradient: t.ambientStageGradient),
        child: Column(
          children: <Widget>[
            _buildTopBar(t, state, deviceName, topPad),
            Expanded(
              child: SingleChildScrollView(
                padding: const EdgeInsets.fromLTRB(20, 14, 20, 18),
                child: Column(
                  children: <Widget>[
                    const SizedBox(height: 12),
                    _buildConcentricHeroLogo(t),
                    const SizedBox(height: 14),
                    _buildConnectionStatusPill(t, state, deviceProfile),
                    const SizedBox(height: 16),
                    Text(
                      '${_timeOfDayGreeting(DateTime.now())}，欢迎回到幽篁',
                      textAlign: TextAlign.center,
                      style: TextStyle(
                        fontSize: 22,
                        fontWeight: FontWeight.w700,
                        letterSpacing: -0.2,
                        color: t.foreground,
                      ),
                    ),
                    const SizedBox(height: 6),
                    Text(
                      '隐于数字幽篁之中，以静谧之心破解代码繁局',
                      textAlign: TextAlign.center,
                      style: TextStyle(
                        fontSize: 13,
                        height: 1.5,
                        color: t.mutedForeground,
                      ),
                    ),
                    const SizedBox(height: 18),
                    Wrap(
                      spacing: 8,
                      runSpacing: 8,
                      alignment: WrapAlignment.center,
                      children: <Widget>[
                        _buildPickerChip(
                          t,
                          icon: VerdorIconKind.folder,
                          label: _selectedProjectLabel != null
                              ? '项目 · $_selectedProjectLabel'
                              : (state.activeWorkspaceRoot.isNotEmpty
                                    ? '项目 · ${_pathBasename(state.activeWorkspaceRoot)}'
                                    : '选择项目'),
                          active: _selectedProjectLabel != null,
                          onTap: () => _openProjectPicker(t, state),
                        ),
                        _buildPickerChip(
                          t,
                          icon: VerdorIconKind.sparkles,
                          label: _selectedSkills.isEmpty
                              ? '技能'
                              : '技能 (${_selectedSkills.length})',
                          active: _selectedSkills.isNotEmpty,
                          onTap: () => _openSkillsPicker(t, state),
                        ),
                      ],
                    ),
                    if (state.connectionError != null) ...<Widget>[
                      const SizedBox(height: 14),
                      _buildErrorCard(t, state.connectionError!),
                    ],
                    const SizedBox(height: 22),
                    for (final prompt in _suggestedPrompts)
                      Padding(
                        padding: const EdgeInsets.only(bottom: 8),
                        child: _buildSuggestionRow(t, prompt),
                      ),
                  ],
                ),
              ),
            ),
            Padding(
              padding: EdgeInsets.fromLTRB(12, 4, 12, bottomPad),
              child: Column(
                mainAxisSize: MainAxisSize.min,
                children: <Widget>[
                  if (deliveryState.bootstrapAuthPrompt != null)
                    Padding(
                      padding: const EdgeInsets.only(bottom: 8),
                      child: _buildBootstrapAuthCard(
                        t,
                        deliveryState.bootstrapAuthPrompt!,
                        deliveryNotifier.dismissBootstrapAuthPrompt,
                      ),
                    )
                  else if (deliveryState.isBootstrappingSession ||
                      deliveryState.bootstrapSteps.isNotEmpty)
                    Padding(
                      padding: const EdgeInsets.only(bottom: 8),
                      child: _buildBootstrapStepsCard(
                        t,
                        deliveryState.bootstrapSteps,
                        deliveryState.isBootstrappingSession,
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
                          _applyProgrammaticText(
                            applied.text,
                            applied.cursorOffset,
                          );
                          _promptFocusNode.requestFocus();
                        },
                        onSelectSlashCommand: (candidate) {
                          final applied = deliveryNotifier.selectSlashCandidate(
                            currentText: _promptCtrl.text,
                            candidate: candidate,
                          );
                          _applyProgrammaticText(
                            applied.text,
                            applied.cursorOffset,
                          );
                          _promptFocusNode.requestFocus();
                        },
                        onDismiss: deliveryNotifier.dismissTriggerPopover,
                      ),
                    ),
                  if (deliveryState.feedbackMessage != null &&
                      deliveryState.feedbackMessage!.trim().isNotEmpty)
                    Padding(
                      padding: const EdgeInsets.only(bottom: 6),
                      child: _buildFeedbackStrip(
                        t,
                        deliveryState.feedbackMessage!,
                        deliveryNotifier.clearFeedback,
                      ),
                    ),
                  _buildPaperInkComposer(
                    t,
                    state,
                    deliveryState,
                    deliveryNotifier,
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildBootstrapStepsCard(
    PaperInkTokens t,
    List<MobileBootstrapStep> steps,
    bool isRunning,
  ) {
    return Container(
      key: const ValueKey<String>('welcome_bootstrap_steps_card'),
      width: double.infinity,
      padding: const EdgeInsets.fromLTRB(13, 10, 13, 10),
      decoration: BoxDecoration(
        color: t.card,
        borderRadius: BorderRadius.circular(MobileRadii.card),
        border: Border.all(color: t.border),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        mainAxisSize: MainAxisSize.min,
        children: <Widget>[
          Row(
            children: <Widget>[
              Container(
                width: 7,
                height: 7,
                decoration: BoxDecoration(
                  color: isRunning ? t.primary : t.done,
                  shape: BoxShape.circle,
                ),
              ),
              const SizedBox(width: 7),
              Text(
                isRunning ? '正在为您准备对话环境…' : '对话环境准备状态',
                style: TextStyle(
                  fontSize: 12.5,
                  fontWeight: FontWeight.w600,
                  color: t.foreground,
                ),
              ),
            ],
          ),
          if (steps.isNotEmpty) ...<Widget>[
            const SizedBox(height: 8),
            for (final step in steps)
              Padding(
                padding: const EdgeInsets.symmetric(vertical: 2.5),
                child: Row(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: <Widget>[
                    Padding(
                      padding: const EdgeInsets.only(top: 2),
                      child: _buildBootstrapStepIcon(t, step.state),
                    ),
                    const SizedBox(width: 8),
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: <Widget>[
                          Text(
                            step.displayLabel,
                            style: TextStyle(
                              fontSize: 12,
                              fontWeight:
                                  step.state == MobileBootstrapStepState.running
                                  ? FontWeight.w600
                                  : FontWeight.w400,
                              color:
                                  step.state == MobileBootstrapStepState.failed
                                  ? t.destructive
                                  : (step.state ==
                                            MobileBootstrapStepState.completed
                                        ? t.mutedForeground
                                        : t.foreground),
                            ),
                          ),
                          if (step.errorMessage.trim().isNotEmpty)
                            Padding(
                              padding: const EdgeInsets.only(top: 2),
                              child: Text(
                                step.errorMessage.trim(),
                                style: TextStyle(
                                  fontSize: 11,
                                  color: t.destructive,
                                ),
                              ),
                            )
                          else if (step.detail.trim().isNotEmpty)
                            Padding(
                              padding: const EdgeInsets.only(top: 2),
                              child: Text(
                                step.detail.trim(),
                                style: TextStyle(
                                  fontSize: 11,
                                  color: t.mutedForeground,
                                ),
                              ),
                            ),
                        ],
                      ),
                    ),
                  ],
                ),
              ),
          ],
        ],
      ),
    );
  }

  Widget _buildBootstrapStepIcon(
    PaperInkTokens t,
    MobileBootstrapStepState state,
  ) {
    return switch (state) {
      MobileBootstrapStepState.completed => VerdorIcon(
        VerdorIconKind.check,
        size: 13,
        color: t.done,
      ),
      MobileBootstrapStepState.running => Container(
        width: 8,
        height: 8,
        margin: const EdgeInsets.symmetric(horizontal: 2.5),
        decoration: BoxDecoration(color: t.primary, shape: BoxShape.circle),
      ),
      MobileBootstrapStepState.skipped => Container(
        width: 8,
        height: 2,
        margin: const EdgeInsets.symmetric(horizontal: 2.5, vertical: 5),
        color: t.mutedForeground,
      ),
      MobileBootstrapStepState.failed => VerdorIcon(
        VerdorIconKind.close,
        size: 13,
        color: t.destructive,
      ),
    };
  }

  Widget _buildBootstrapAuthCard(
    PaperInkTokens t,
    MobileBootstrapAuthPrompt prompt,
    VoidCallback onDismiss,
  ) {
    final parsedUrl = AskQuestionCodec.parseElicitationUrl(prompt.authUrl);
    final providerLabel = prompt.providerName.trim().isNotEmpty
        ? prompt.providerName.trim()
        : (prompt.providerId.trim().isNotEmpty
              ? prompt.providerId.trim()
              : '智能体');

    return Container(
      key: const ValueKey<String>('welcome_bootstrap_auth_card'),
      width: double.infinity,
      padding: const EdgeInsets.all(13),
      decoration: BoxDecoration(
        color: t.card,
        borderRadius: BorderRadius.circular(MobileRadii.card),
        border: Border.all(color: t.amberBorder),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        mainAxisSize: MainAxisSize.min,
        children: <Widget>[
          Row(
            children: <Widget>[
              VerdorIcon(VerdorIconKind.shield, size: 15, color: t.amber),
              const SizedBox(width: 7),
              Expanded(
                child: Text(
                  '需先登录「$providerLabel」账号',
                  style: TextStyle(
                    fontSize: 13.5,
                    fontWeight: FontWeight.w700,
                    color: t.foreground,
                  ),
                ),
              ),
              GestureDetector(
                key: const ValueKey<String>('welcome_dismiss_auth_prompt'),
                behavior: HitTestBehavior.opaque,
                onTap: onDismiss,
                child: Text(
                  '关闭提示',
                  style: TextStyle(
                    fontSize: 12,
                    fontWeight: FontWeight.w500,
                    color: t.mutedForeground,
                  ),
                ),
              ),
            ],
          ),
          const SizedBox(height: 6),
          Text(
            prompt.reason,
            style: TextStyle(
              fontSize: 12.5,
              height: 1.5,
              color: t.mutedForeground,
            ),
          ),
          if (prompt.accountLabel.trim().isNotEmpty) ...<Widget>[
            const SizedBox(height: 5),
            Text(
              '账号信息：${prompt.accountLabel.trim()}',
              style: TextStyle(fontSize: 11.5, color: t.mutedForeground),
            ),
          ],
          if (prompt.methodLabels.isNotEmpty) ...<Widget>[
            const SizedBox(height: 5),
            Text(
              '支持方式：${prompt.methodLabels.join('、')}',
              style: TextStyle(fontSize: 11.5, color: t.mutedForeground),
            ),
          ],
          if (parsedUrl.isValidHttp) ...<Widget>[
            const SizedBox(height: 6),
            Text(
              '授权站点：${parsedUrl.host}（已为您保留下方输入内容与附件）',
              style: TextStyle(fontSize: 11, color: t.mutedForeground),
            ),
            const SizedBox(height: 9),
            GestureDetector(
              key: const ValueKey<String>('welcome_open_auth_url_button'),
              behavior: HitTestBehavior.opaque,
              onTap: () => unawaited(
                ref
                    .read(mobileRuntimeServicesProvider)
                    .systemLink
                    .openExternalUrl(parsedUrl.normalizedUrl),
              ),
              child: Container(
                width: double.infinity,
                height: 36,
                alignment: Alignment.center,
                decoration: BoxDecoration(
                  color: t.primary,
                  borderRadius: BorderRadius.circular(MobileRadii.ctrl),
                ),
                child: Row(
                  mainAxisSize: MainAxisSize.min,
                  children: <Widget>[
                    VerdorIcon(
                      VerdorIconKind.externalLink,
                      size: 14,
                      color: t.primaryForeground,
                    ),
                    const SizedBox(width: 6),
                    Text(
                      '前往浏览器完成授权',
                      style: TextStyle(
                        fontSize: 12.5,
                        fontWeight: FontWeight.w600,
                        color: t.primaryForeground,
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

  Widget _buildFeedbackStrip(
    PaperInkTokens t,
    String message,
    VoidCallback onDismiss,
  ) {
    return Container(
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
            behavior: HitTestBehavior.opaque,
            onTap: onDismiss,
            child: Padding(
              padding: const EdgeInsets.all(2),
              child: VerdorIcon(VerdorIconKind.close, size: 13, color: t.amber),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildTopBar(
    PaperInkTokens t,
    MobileWorkspaceState state,
    String deviceName,
    double topPad,
  ) {
    final hasPending = state.totalPendingDecisionCount > 0;
    final diffCount = state.changedFiles.length;
    final isConnected =
        state.connectionStatus == DeviceConnectionStatus.connected;

    return Container(
      padding: EdgeInsets.fromLTRB(12, topPad + 6, 12, 8),
      child: Row(
        children: <Widget>[
          GestureDetector(
            key: const ValueKey<String>('welcome_sidebar_button'),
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
                    color: t.card.withValues(alpha: 0.78),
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
          const SizedBox(width: 10),
          Expanded(
            child: Center(
              child: GestureDetector(
                behavior: HitTestBehavior.opaque,
                onTap: () => _openMachineSwitcher(t, state),
                child: Container(
                  constraints: const BoxConstraints(maxWidth: 210),
                  padding: const EdgeInsets.symmetric(
                    horizontal: 12,
                    vertical: 7,
                  ),
                  decoration: BoxDecoration(
                    color: t.card.withValues(alpha: 0.82),
                    borderRadius: BorderRadius.circular(MobileRadii.pill),
                    border: Border.all(color: t.border),
                  ),
                  child: Row(
                    mainAxisSize: MainAxisSize.min,
                    children: <Widget>[
                      Container(
                        width: 7,
                        height: 7,
                        decoration: BoxDecoration(
                          color: isConnected
                              ? t.primary
                              : (state.connectionStatus ==
                                            DeviceConnectionStatus.connecting ||
                                        state.connectionStatus ==
                                            DeviceConnectionStatus.reconnecting
                                    ? t.amber
                                    : t.mutedForeground),
                          shape: BoxShape.circle,
                        ),
                      ),
                      const SizedBox(width: 7),
                      Flexible(
                        child: Text(
                          deviceName,
                          overflow: TextOverflow.ellipsis,
                          style: TextStyle(
                            fontSize: 13.5,
                            fontWeight: FontWeight.w600,
                            color: t.foreground,
                          ),
                        ),
                      ),
                      const SizedBox(width: 5),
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
          const SizedBox(width: 10),
          GestureDetector(
            key: const ValueKey<String>('welcome_workspace_button'),
            behavior: HitTestBehavior.opaque,
            onTap: widget.onOpenWorkspace,
            child: Container(
              height: 36,
              padding: EdgeInsets.symmetric(horizontal: diffCount > 0 ? 10 : 9),
              alignment: Alignment.center,
              decoration: BoxDecoration(
                color: t.card.withValues(alpha: 0.78),
                borderRadius: BorderRadius.circular(MobileRadii.ctrl),
                border: Border.all(color: t.border),
              ),
              child: Row(
                mainAxisSize: MainAxisSize.min,
                children: <Widget>[
                  VerdorIcon(
                    VerdorIconKind.panelRight,
                    size: 17,
                    color: t.foreground,
                  ),
                  if (diffCount > 0) ...<Widget>[
                    const SizedBox(width: 5),
                    Container(
                      padding: const EdgeInsets.symmetric(
                        horizontal: 5,
                        vertical: 1,
                      ),
                      decoration: BoxDecoration(
                        color: t.emphasisSoft,
                        borderRadius: BorderRadius.circular(MobileRadii.pill),
                      ),
                      child: Text(
                        '$diffCount',
                        style: TextStyle(
                          fontSize: 11,
                          fontWeight: FontWeight.w600,
                          color: t.emphasis,
                        ),
                      ),
                    ),
                  ],
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildConcentricHeroLogo(PaperInkTokens t) {
    return Container(
      width: 82,
      height: 82,
      alignment: Alignment.center,
      decoration: BoxDecoration(
        shape: BoxShape.circle,
        color: t.emphasisSoft.withValues(alpha: 0.55),
        border: Border.all(color: t.emphasis.withValues(alpha: 0.14)),
      ),
      child: Container(
        width: 64,
        height: 64,
        alignment: Alignment.center,
        decoration: BoxDecoration(
          shape: BoxShape.circle,
          color: t.card,
          border: Border.all(color: t.border),
          boxShadow: t.composerShadow,
        ),
        child: const VerdorBrandBadge(kind: 'verdor', size: 42),
      ),
    );
  }

  Widget _buildConnectionStatusPill(
    PaperInkTokens t,
    MobileWorkspaceState state,
    EndpointProfile? device,
  ) {
    final routeLabel = device?.routeMode == ConnectionRouteMode.directTls
        ? '安全直连'
        : '加密中继';
    final latency =
        device?.latencyMs ??
        (device != null
            ? state.deviceSummaries[device.daemonId]?.latencyMs
            : null);

    final (Color dotColor, String text) = switch (state.connectionStatus) {
      DeviceConnectionStatus.connected => (
        t.primary,
        '$routeLabel · 在线${latency != null ? ' · ${latency}ms' : ''}',
      ),
      DeviceConnectionStatus.connecting => (t.amber, '正在连接…'),
      DeviceConnectionStatus.reconnecting => (t.amber, '正在重新连接…'),
      DeviceConnectionStatus.error => (t.destructive, '连接异常 · 点击重试'),
      DeviceConnectionStatus.disconnected => (t.mutedForeground, '未连接'),
    };

    return GestureDetector(
      behavior: HitTestBehavior.opaque,
      onTap:
          state.connectionStatus == DeviceConnectionStatus.error ||
              state.connectionStatus == DeviceConnectionStatus.disconnected
          ? () {
              final targetId = state.activeDeviceId.isNotEmpty
                  ? state.activeDeviceId
                  : widget.deviceId;
              if (targetId.isNotEmpty) {
                unawaited(
                  ref
                      .read(mobileWorkspaceProvider.notifier)
                      .connectToDevice(targetId),
                );
              }
            }
          : null,
      child: Container(
        padding: const EdgeInsets.symmetric(horizontal: 11, vertical: 5),
        decoration: BoxDecoration(
          color: t.card.withValues(alpha: 0.85),
          borderRadius: BorderRadius.circular(MobileRadii.pill),
          border: Border.all(color: t.border),
        ),
        child: Row(
          mainAxisSize: MainAxisSize.min,
          children: <Widget>[
            Container(
              width: 6.5,
              height: 6.5,
              decoration: BoxDecoration(
                color: dotColor,
                shape: BoxShape.circle,
              ),
            ),
            const SizedBox(width: 6),
            Text(
              text,
              style: TextStyle(
                fontSize: 12,
                fontWeight: FontWeight.w500,
                color: t.mutedForeground,
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildPickerChip(
    PaperInkTokens t, {
    required VerdorIconKind icon,
    required String label,
    required bool active,
    required VoidCallback onTap,
  }) {
    return GestureDetector(
      behavior: HitTestBehavior.opaque,
      onTap: onTap,
      child: Container(
        constraints: const BoxConstraints(maxWidth: 210),
        padding: const EdgeInsets.symmetric(horizontal: 11, vertical: 7),
        decoration: BoxDecoration(
          color: active ? t.emphasisSoft : t.card.withValues(alpha: 0.88),
          borderRadius: BorderRadius.circular(MobileRadii.pill),
          border: Border.all(
            color: active ? t.emphasis.withValues(alpha: 0.35) : t.border,
          ),
        ),
        child: Row(
          mainAxisSize: MainAxisSize.min,
          children: <Widget>[
            VerdorIcon(
              icon,
              size: 13.5,
              color: active ? t.emphasis : t.mutedForeground,
            ),
            const SizedBox(width: 6),
            Flexible(
              child: Text(
                label,
                overflow: TextOverflow.ellipsis,
                style: TextStyle(
                  fontSize: 12.5,
                  fontWeight: FontWeight.w500,
                  color: active ? t.emphasis : t.foreground,
                ),
              ),
            ),
            const SizedBox(width: 4),
            VerdorIcon(
              VerdorIconKind.chevronDown,
              size: 12.5,
              color: active ? t.emphasis : t.mutedForeground,
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildErrorCard(PaperInkTokens t, String errorText) {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 10),
      decoration: BoxDecoration(
        color: t.destructiveSoft,
        borderRadius: BorderRadius.circular(MobileRadii.card),
      ),
      child: Row(
        children: <Widget>[
          VerdorIcon(VerdorIconKind.shield, size: 15, color: t.destructive),
          const SizedBox(width: 8),
          Expanded(
            child: Text(
              errorText,
              style: TextStyle(
                fontSize: 12.5,
                height: 1.45,
                color: t.destructive,
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildSuggestionRow(PaperInkTokens t, String prompt) {
    return GestureDetector(
      behavior: HitTestBehavior.opaque,
      onTap: () => _applySuggestion(prompt),
      child: Container(
        width: double.infinity,
        padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 12),
        decoration: BoxDecoration(
          color: t.card.withValues(alpha: 0.9),
          borderRadius: BorderRadius.circular(MobileRadii.card),
          border: Border.all(color: t.border),
        ),
        child: Row(
          children: <Widget>[
            Expanded(
              child: Text(
                prompt,
                style: TextStyle(
                  fontSize: 13.5,
                  fontWeight: FontWeight.w500,
                  color: t.foreground,
                ),
              ),
            ),
            const SizedBox(width: 8),
            VerdorIcon(
              VerdorIconKind.chevronRight,
              size: 15,
              color: t.mutedForeground,
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildPaperInkComposer(
    PaperInkTokens t,
    MobileWorkspaceState state,
    SessionDeliveryState deliveryState,
    SessionDeliveryController deliveryNotifier,
  ) {
    final effectiveKind = _resolveEffectiveHarnessKind(state);
    final badgeKind = _agentBadgeKind(effectiveKind);
    final permissionLabel = _resolvePermissionLabel(state);
    final harnessLabel = _resolveHarnessPillLabel(state);

    return Container(
      padding: const EdgeInsets.fromLTRB(14, 12, 10, 10),
      decoration: BoxDecoration(
        color: t.card,
        borderRadius: BorderRadius.circular(MobileRadii.float),
        border: Border.all(color: t.border),
        boxShadow: t.composerShadow,
      ),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: <Widget>[
          Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: <Widget>[
              Expanded(
                child: GestureDetector(
                  behavior: HitTestBehavior.opaque,
                  onTap: () => _promptFocusNode.requestFocus(),
                  child: ConstrainedBox(
                    constraints: const BoxConstraints(
                      minHeight: 38,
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
                              padding: const EdgeInsets.only(top: 2),
                              child: Text(
                                '告诉幽篁你想在电脑上完成什么…',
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
                    maxWidth: deliveryState.attachments.length == 1 ? 88 : 148,
                  ),
                  child: ComposerAttachmentStrip(
                    tokens: t,
                    attachments: deliveryState.attachments,
                    onTapAttachment: (idx) => unawaited(
                      _openDraftAttachmentLightbox(
                        t,
                        deliveryState.attachments,
                        idx,
                      ),
                    ),
                    onRemoveAttachment: deliveryNotifier.removeAttachment,
                  ),
                ),
              ],
            ],
          ),
          const SizedBox(height: 10),
          Row(
            children: <Widget>[
              GestureDetector(
                key: const ValueKey<String>('welcome_plus_button'),
                behavior: HitTestBehavior.opaque,
                onTap: () => _openPlusMenu(t, state),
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
                      GestureDetector(
                        behavior: HitTestBehavior.opaque,
                        onTap: () => _openPermissionPicker(t, state),
                        child: Container(
                          height: 30,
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
                              VerdorIcon(
                                VerdorIconKind.shield,
                                size: 12.5,
                                color: t.mutedForeground,
                              ),
                              const SizedBox(width: 4),
                              Text(
                                permissionLabel,
                                style: TextStyle(
                                  fontSize: 12,
                                  fontWeight: FontWeight.w500,
                                  color: t.foreground,
                                ),
                              ),
                            ],
                          ),
                        ),
                      ),
                      const SizedBox(width: 6),
                      GestureDetector(
                        behavior: HitTestBehavior.opaque,
                        onTap: () => _openHarnessModelPicker(t, state),
                        child: Container(
                          height: 30,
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
                              VerdorBrandBadge(kind: badgeKind, size: 14),
                              const SizedBox(width: 5),
                              Text(
                                harnessLabel,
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
                      ),
                    ],
                  ),
                ),
              ),
              const SizedBox(width: 8),
              ValueListenableBuilder<TextEditingValue>(
                valueListenable: _promptCtrl,
                builder: (_, value, _) {
                  final canSend =
                      (value.text.trim().isNotEmpty ||
                          deliveryState.attachments.isNotEmpty) &&
                      !_submitting &&
                      !deliveryState.isBootstrappingSession &&
                      !deliveryState.isSubmitting &&
                      !state.isSendingPrompt;
                  return GestureDetector(
                    key: const ValueKey<String>('welcome_send_button'),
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
}

class _SkillsMultiPickerSheet extends StatefulWidget {
  const _SkillsMultiPickerSheet({
    required this.tokens,
    required this.skills,
    required this.initialSelected,
    required this.onChanged,
  });

  final PaperInkTokens tokens;
  final List<wsv1.SkillInfo> skills;
  final Set<String> initialSelected;
  final ValueChanged<Set<String>> onChanged;

  @override
  State<_SkillsMultiPickerSheet> createState() =>
      _SkillsMultiPickerSheetState();
}

class _SkillsMultiPickerSheetState extends State<_SkillsMultiPickerSheet> {
  late final Set<String> _selected;

  @override
  void initState() {
    super.initState();
    _selected = Set<String>.from(widget.initialSelected);
  }

  void _toggle(String name) {
    setState(() {
      if (_selected.contains(name)) {
        _selected.remove(name);
      } else {
        _selected.add(name);
      }
    });
    widget.onChanged(Set<String>.from(_selected));
  }

  @override
  Widget build(BuildContext context) {
    final t = widget.tokens;
    return Column(
      mainAxisSize: MainAxisSize.min,
      crossAxisAlignment: CrossAxisAlignment.start,
      children: <Widget>[
        Padding(
          padding: const EdgeInsets.fromLTRB(6, 2, 6, 10),
          child: Row(
            children: <Widget>[
              VerdorIcon(VerdorIconKind.sparkles, size: 15, color: t.emphasis),
              const SizedBox(width: 7),
              Expanded(
                child: Text(
                  '启用技能',
                  style: TextStyle(
                    fontSize: 15,
                    fontWeight: FontWeight.w700,
                    color: t.foreground,
                  ),
                ),
              ),
              GestureDetector(
                behavior: HitTestBehavior.opaque,
                onTap: () => Navigator.of(context).pop(),
                child: Text(
                  '完成',
                  style: TextStyle(
                    fontSize: 13,
                    fontWeight: FontWeight.w600,
                    color: t.emphasis,
                  ),
                ),
              ),
            ],
          ),
        ),
        if (widget.skills.isEmpty)
          Container(
            width: double.infinity,
            padding: const EdgeInsets.all(12),
            decoration: BoxDecoration(
              color: t.sidebar,
              borderRadius: BorderRadius.circular(MobileRadii.ctrl),
              border: Border.all(color: t.border),
            ),
            child: Text(
              '当前工作区暂无可选技能。',
              style: TextStyle(fontSize: 12.5, color: t.mutedForeground),
            ),
          )
        else
          for (final skill in widget.skills)
            Padding(
              padding: const EdgeInsets.only(bottom: 6),
              child: GestureDetector(
                behavior: HitTestBehavior.opaque,
                onTap: () => _toggle(skill.name),
                child: Container(
                  padding: const EdgeInsets.symmetric(
                    horizontal: 10,
                    vertical: 9,
                  ),
                  decoration: BoxDecoration(
                    color: _selected.contains(skill.name)
                        ? t.emphasisSoft
                        : const Color(0x00000000),
                    borderRadius: BorderRadius.circular(MobileRadii.ctrl),
                  ),
                  child: Row(
                    children: <Widget>[
                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: <Widget>[
                            Text(
                              skill.name,
                              style: TextStyle(
                                fontSize: 13.5,
                                fontWeight: _selected.contains(skill.name)
                                    ? FontWeight.w600
                                    : FontWeight.w500,
                                color: _selected.contains(skill.name)
                                    ? t.emphasis
                                    : t.foreground,
                              ),
                            ),
                            if (skill.description.isNotEmpty)
                              Padding(
                                padding: const EdgeInsets.only(top: 2),
                                child: Text(
                                  skill.description,
                                  maxLines: 2,
                                  overflow: TextOverflow.ellipsis,
                                  style: TextStyle(
                                    fontSize: 11.5,
                                    color: t.mutedForeground,
                                  ),
                                ),
                              ),
                          ],
                        ),
                      ),
                      if (_selected.contains(skill.name))
                        Padding(
                          padding: const EdgeInsets.only(left: 8),
                          child: VerdorIcon(
                            VerdorIconKind.check,
                            size: 15,
                            color: t.emphasis,
                          ),
                        ),
                    ],
                  ),
                ),
              ),
            ),
      ],
    );
  }
}

class _HarnessModelPickerSheet extends StatefulWidget {
  const _HarnessModelPickerSheet({
    required this.tokens,
    required this.harnesses,
    required this.initialKind,
    required this.initialModelId,
    required this.cachedOptions,
    required this.onWarmup,
    required this.onCacheOptions,
    required this.onSelect,
  });

  final PaperInkTokens tokens;
  final List<commonpb.HarnessInfo> harnesses;
  final commonv1.HarnessKind? initialKind;
  final String? initialModelId;
  final Map<commonv1.HarnessKind, List<commonpb.SessionConfigOption>>
  cachedOptions;
  final Future<List<commonpb.SessionConfigOption>> Function(
    commonv1.HarnessKind kind,
  )
  onWarmup;
  final void Function(
    commonv1.HarnessKind kind,
    List<commonpb.SessionConfigOption> options,
  )
  onCacheOptions;
  final void Function({
    required commonv1.HarnessKind kind,
    required String harnessName,
    required String modelId,
    required String modelLabel,
    commonpb.SessionConfigOption? modeOption,
  })
  onSelect;

  @override
  State<_HarnessModelPickerSheet> createState() =>
      _HarnessModelPickerSheetState();
}

class _HarnessModelPickerSheetState extends State<_HarnessModelPickerSheet> {
  commonv1.HarnessKind? _viewingKind;
  bool _loading = false;
  final Map<commonv1.HarnessKind, List<commonpb.SessionConfigOption>> _local =
      <commonv1.HarnessKind, List<commonpb.SessionConfigOption>>{};

  @override
  void initState() {
    super.initState();
    _local.addAll(widget.cachedOptions);
    _viewingKind =
        widget.initialKind ??
        (widget.harnesses.isNotEmpty ? widget.harnesses.first.kind : null);
    if (_viewingKind != null) {
      unawaited(_ensureWarmed(_viewingKind!));
    }
  }

  Future<void> _ensureWarmed(commonv1.HarnessKind kind) async {
    if (_local.containsKey(kind)) {
      return;
    }
    setState(() => _loading = true);
    try {
      final opts = await widget.onWarmup(kind);
      if (!mounted) {
        return;
      }
      setState(() {
        _local[kind] = opts;
        _loading = false;
      });
      widget.onCacheOptions(kind, opts);
    } catch (_) {
      if (mounted) {
        setState(() => _loading = false);
      }
    }
  }

  commonpb.HarnessInfo? _currentHarness() {
    for (final h in widget.harnesses) {
      if (h.kind == _viewingKind) {
        return h;
      }
    }
    return null;
  }

  @override
  Widget build(BuildContext context) {
    final t = widget.tokens;
    final viewing = _currentHarness();
    final options = _viewingKind != null
        ? (_local[_viewingKind!] ?? const <commonpb.SessionConfigOption>[])
        : const <commonpb.SessionConfigOption>[];
    final modelOpt = _findModelOption(options);
    final modeOpt = _findModeOption(options);

    return Column(
      mainAxisSize: MainAxisSize.min,
      crossAxisAlignment: CrossAxisAlignment.start,
      children: <Widget>[
        Padding(
          padding: const EdgeInsets.fromLTRB(6, 2, 6, 10),
          child: Text(
            '选择智能体与模型',
            style: TextStyle(
              fontSize: 15,
              fontWeight: FontWeight.w700,
              color: t.foreground,
            ),
          ),
        ),
        if (widget.harnesses.isEmpty)
          Container(
            width: double.infinity,
            padding: const EdgeInsets.all(12),
            decoration: BoxDecoration(
              color: t.sidebar,
              borderRadius: BorderRadius.circular(MobileRadii.ctrl),
              border: Border.all(color: t.border),
            ),
            child: Text(
              '连接远端电脑后将自动读取可用智能体与模型。',
              style: TextStyle(fontSize: 12.5, color: t.mutedForeground),
            ),
          )
        else ...<Widget>[
          SingleChildScrollView(
            scrollDirection: Axis.horizontal,
            child: Row(
              children: <Widget>[
                for (final h in widget.harnesses)
                  Padding(
                    padding: const EdgeInsets.only(right: 6),
                    child: GestureDetector(
                      behavior: HitTestBehavior.opaque,
                      onTap: () {
                        setState(() => _viewingKind = h.kind);
                        unawaited(_ensureWarmed(h.kind));
                      },
                      child: Container(
                        padding: const EdgeInsets.symmetric(
                          horizontal: 10,
                          vertical: 7,
                        ),
                        decoration: BoxDecoration(
                          color: _viewingKind == h.kind
                              ? t.emphasisSoft
                              : t.sidebar,
                          borderRadius: BorderRadius.circular(MobileRadii.pill),
                          border: Border.all(
                            color: _viewingKind == h.kind
                                ? t.emphasis.withValues(alpha: 0.4)
                                : t.border,
                          ),
                        ),
                        child: Row(
                          mainAxisSize: MainAxisSize.min,
                          children: <Widget>[
                            VerdorBrandBadge(
                              kind: _agentBadgeKind(h.kind),
                              size: 14,
                            ),
                            const SizedBox(width: 6),
                            Text(
                              h.displayName.isNotEmpty ? h.displayName : h.id,
                              style: TextStyle(
                                fontSize: 12.5,
                                fontWeight: _viewingKind == h.kind
                                    ? FontWeight.w600
                                    : FontWeight.w500,
                                color: _viewingKind == h.kind
                                    ? t.emphasis
                                    : t.foreground,
                              ),
                            ),
                          ],
                        ),
                      ),
                    ),
                  ),
              ],
            ),
          ),
          const SizedBox(height: 12),
          if (_loading)
            Padding(
              padding: const EdgeInsets.symmetric(vertical: 14, horizontal: 6),
              child: Text(
                '正在获取模型列表…',
                style: TextStyle(fontSize: 12.5, color: t.mutedForeground),
              ),
            )
          else if (modelOpt != null && modelOpt.choices.isNotEmpty)
            for (final choice in modelOpt.choices)
              _buildModelRow(
                context,
                t,
                label: choice.label.isNotEmpty ? choice.label : choice.value,
                subtitle: choice.description,
                selected:
                    widget.initialKind == _viewingKind &&
                    (widget.initialModelId == choice.value ||
                        (widget.initialModelId == null &&
                            modelOpt.currentValue == choice.value)),
                onTap: () {
                  if (viewing == null) {
                    return;
                  }
                  widget.onSelect(
                    kind: viewing.kind,
                    harnessName: viewing.displayName.isNotEmpty
                        ? viewing.displayName
                        : viewing.id,
                    modelId: choice.value,
                    modelLabel: choice.label.isNotEmpty
                        ? choice.label
                        : choice.value,
                    modeOption: modeOpt,
                  );
                  Navigator.of(context).pop();
                },
              )
          else if (viewing != null)
            _buildModelRow(
              context,
              t,
              label:
                  '${viewing.displayName.isNotEmpty ? viewing.displayName : viewing.id} 默认模型',
              subtitle: viewing.available
                  ? '由电脑端按当前配置自动选用'
                  : (viewing.unavailableReason.isNotEmpty
                        ? viewing.unavailableReason
                        : '当前智能体尚未就绪'),
              selected:
                  widget.initialKind == viewing.kind &&
                  (widget.initialModelId == null ||
                      widget.initialModelId!.isEmpty),
              onTap: () {
                widget.onSelect(
                  kind: viewing.kind,
                  harnessName: viewing.displayName.isNotEmpty
                      ? viewing.displayName
                      : viewing.id,
                  modelId: '',
                  modelLabel: viewing.displayName.isNotEmpty
                      ? viewing.displayName
                      : viewing.id,
                  modeOption: modeOpt,
                );
                Navigator.of(context).pop();
              },
            ),
        ],
      ],
    );
  }

  Widget _buildModelRow(
    BuildContext context,
    PaperInkTokens t, {
    required String label,
    required String subtitle,
    required bool selected,
    required VoidCallback onTap,
  }) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 4),
      child: GestureDetector(
        behavior: HitTestBehavior.opaque,
        onTap: onTap,
        child: Container(
          padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 9),
          decoration: BoxDecoration(
            color: selected ? t.emphasisSoft : const Color(0x00000000),
            borderRadius: BorderRadius.circular(MobileRadii.ctrl),
          ),
          child: Row(
            children: <Widget>[
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: <Widget>[
                    Text(
                      label,
                      style: TextStyle(
                        fontSize: 13.5,
                        fontWeight: selected
                            ? FontWeight.w600
                            : FontWeight.w500,
                        color: selected ? t.emphasis : t.foreground,
                      ),
                    ),
                    if (subtitle.isNotEmpty)
                      Padding(
                        padding: const EdgeInsets.only(top: 2),
                        child: Text(
                          subtitle,
                          maxLines: 2,
                          overflow: TextOverflow.ellipsis,
                          style: TextStyle(
                            fontSize: 11.5,
                            color: t.mutedForeground,
                          ),
                        ),
                      ),
                  ],
                ),
              ),
              if (selected)
                VerdorIcon(VerdorIconKind.check, size: 15, color: t.emphasis),
            ],
          ),
        ),
      ),
    );
  }
}

String _timeOfDayGreeting(DateTime now) {
  final hour = now.hour;
  if (hour < 9) {
    return '早上好';
  }
  if (hour < 12) {
    return '上午好';
  }
  if (hour < 18) {
    return '下午好';
  }
  return '晚上好';
}

String _agentBadgeKind(commonv1.HarnessKind? kind) {
  return switch (kind) {
    commonv1.HarnessKind.HARNESS_KIND_CLAUDE_CODE => 'claude',
    commonv1.HarnessKind.HARNESS_KIND_CODEX => 'codex',
    commonv1.HarnessKind.HARNESS_KIND_PI => 'pi',
    commonv1.HarnessKind.HARNESS_KIND_BAMBOO => 'bamboo',
    _ => 'verdor',
  };
}

String _resolveProjectRoot(projv1.ProjectSummary project) {
  for (final m in project.mounts) {
    if (m.activeTargetPath.isNotEmpty) {
      return m.activeTargetPath;
    }
    if (m.originRootPath.isNotEmpty) {
      return m.originRootPath;
    }
  }
  return project.projectionDir;
}

final RegExp _kVirtualProjectionPathRegex = RegExp(
  r'(^|/)\.verdor(/|$)|(^|/)daemon/p/[0-9a-fA-F]{8,64}(/|$)|(^|/)p/[0-9a-fA-F]{12,64}(/|$)',
);

final RegExp _kOpaqueProjectIdRegex = RegExp(
  r'^(proj|sess|repo|ws|mnt|turn)_[a-zA-Z0-9_-]{4,}$'
  r'|^[0-9a-fA-F]{8}-[0-9a-fA-F]{4}-[0-9a-fA-F]{4}-[0-9a-fA-F]{4}-[0-9a-fA-F]{12}$'
  r'|^[0-9a-fA-F]{12,64}$',
);

bool _isVirtualProjectionDir(String rawPath) {
  final normalized = rawPath.trim().replaceAll(r'\', '/');
  return normalized.isNotEmpty &&
      _kVirtualProjectionPathRegex.hasMatch(normalized);
}

String _resolveProjectName(projv1.ProjectSummary project) {
  final display = project.displayName.trim();
  if (display.isNotEmpty && !_kOpaqueProjectIdRegex.hasMatch(display)) {
    return display;
  }
  for (final m in project.mounts) {
    final alias = m.mountAlias.trim();
    if (alias.isNotEmpty && !_kOpaqueProjectIdRegex.hasMatch(alias)) {
      return alias;
    }
    final origin = m.originRootPath.trim();
    if (origin.isNotEmpty && !_isVirtualProjectionDir(origin)) {
      final base = _pathBasename(origin).trim();
      if (base.isNotEmpty && !_kOpaqueProjectIdRegex.hasMatch(base)) {
        return base;
      }
    }
    final target = m.activeTargetPath.trim();
    if (target.isNotEmpty && !_isVirtualProjectionDir(target)) {
      final base = _pathBasename(target).trim();
      if (base.isNotEmpty && !_kOpaqueProjectIdRegex.hasMatch(base)) {
        return base;
      }
    }
  }
  final root = _resolveProjectRoot(project).trim();
  if (root.isNotEmpty && !_isVirtualProjectionDir(root)) {
    final base = _pathBasename(root).trim();
    if (base.isNotEmpty && !_kOpaqueProjectIdRegex.hasMatch(base)) {
      return base;
    }
  }
  return '未命名项目';
}

String _pathBasename(String path) {
  final clean = path.replaceAll(RegExp(r'/+$'), '');
  if (clean.isEmpty) {
    return '';
  }
  final idx = clean.lastIndexOf('/');
  return idx >= 0 ? clean.substring(idx + 1) : clean;
}

commonpb.SessionConfigOption? _findModelOption(
  List<commonpb.SessionConfigOption> options,
) {
  for (final opt in options) {
    final cat = opt.category.toLowerCase();
    final id = opt.id.toLowerCase();
    if (cat == 'model' || id == 'model' || id.contains('model')) {
      return opt;
    }
  }
  return null;
}

commonpb.SessionConfigOption? _findModeOption(
  List<commonpb.SessionConfigOption> options,
) {
  for (final opt in options) {
    final cat = opt.category.toLowerCase();
    final id = opt.id.toLowerCase();
    if (cat == 'mode' ||
        cat == 'permission' ||
        id.contains('mode') ||
        id.contains('permission')) {
      return opt;
    }
  }
  return null;
}
