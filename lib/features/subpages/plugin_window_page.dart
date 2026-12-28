/// 插件独立面板（`ui.window@v1(panel)`）移动端自适应宿主页（纯 `widgets.dart`）。
///
/// 依据 `design/0091`、`spec/0007` 与 `spec/0013`：
/// - 手机竖屏与紧凑视口（逻辑宽 `< 840dp`）下作为独立全屏二级路由页呈现，
///   支持 `PopScope` 预测性返回手势与原生键盘表单输入；
/// - 平板、折叠屏与鸿蒙自由多窗宽屏（逻辑宽 `>= 840dp`）下支持并行浮动副面板形态，
///   与主工作台并排协同，绝不挤占全屏；
/// - 顶栏由可信宿主绘制插件真实身份徽标，杜绝扩展伪装系统界面。
library;

import 'dart:async';
import 'dart:ui' as ui;

import 'package:flutter/widgets.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:verdor_mobile/core/config/app_config.dart';
import 'package:verdor_mobile/domain/sdui/plugin_window_models.dart';
import 'package:verdor_mobile/domain/workspace/mobile_domain_models.dart';
import 'package:verdor_mobile/features/state/plugin_windows_state.dart';
import 'package:verdor_mobile/features/state/preferences_state.dart';
import 'package:verdor_mobile/ui/icons/verdor_icons.dart';
import 'package:verdor_mobile/ui/renderers/sdui_card_renderer.dart';
import 'package:verdor_mobile/ui/theme/paper_ink_tokens.dart';

/// 承接 `ui.window@v1(panel)` 的移动端自适应页面与宽屏并行浮动副面板组件。
///
/// 依赖祖先 [ProviderScope] 与 [MediaQuery]：在窄屏（`< 840dp`）下以独立全屏二级页
/// 呈现并响应系统返回手势，在平板/折叠屏/鸿蒙自由多窗宽屏（`>= 840dp`）下切换为并行
/// 浮动副面板；顶栏身份徽标由宿主直接绘制，禁止插件自定义伪装。
class PluginWindowPage extends ConsumerWidget {
  /// 构造插件独立面板页。
  const PluginWindowPage({
    super.key,
    required this.tokens,
    required this.panel,
    required this.onClose,
    this.hostActivity = const HostActivitySnapshot(),
    this.forceFloatingSidePanel,
  });

  /// 当前生效双配色四态主题令牌。
  final PaperInkTokens tokens;

  /// 目标独立面板状态快照。
  final OpenPluginPanelState panel;

  /// 关闭或返回主工作台回调。
  final VoidCallback onClose;

  /// 脱敏 `$host` 活动态快照。
  final HostActivitySnapshot hostActivity;

  /// 可选形态覆写；为 `null` 时按视口宽 `>= 840dp` 自动切换全屏页与并行浮动副面板。
  final bool? forceFloatingSidePanel;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final viewportWidth = MediaQuery.sizeOf(context).width;
    final useFloatingSidePanel =
        forceFloatingSidePanel ??
        (viewportWidth >= AppConfig.expandedBreakpoint);

    final prefs = ref.watch(mobilePreferencesProvider);
    final pluginState = ref.watch(pluginWindowsProvider);
    final livePanel =
        pluginState.openPanels
            .where((p) => p.instanceKey == panel.instanceKey)
            .firstOrNull ??
        panel;
    final spriteImages = _extractImagesForPlugin(
      pluginState.decodedImages,
      livePanel.pluginId,
    );
    final reducedMotion = prefs.motionPreference == MotionPreference.reduced;

    final body = _buildPanelSurface(
      context: context,
      ref: ref,
      livePanel: livePanel,
      spriteImages: spriteImages,
      reducedMotion: reducedMotion,
      paused: pluginState.isBackgrounded,
      isFloating: useFloatingSidePanel,
    );

    if (useFloatingSidePanel) {
      final safePad = MediaQuery.paddingOf(context);
      final keyboardInset = MediaQuery.viewInsetsOf(context).bottom;
      return Align(
        alignment: Alignment.centerRight,
        child: Padding(
          padding: EdgeInsets.fromLTRB(
            16,
            safePad.top + 12,
            safePad.right + 14,
            (keyboardInset > 0 ? keyboardInset : safePad.bottom) + 12,
          ),
          child: ConstrainedBox(
            constraints: const BoxConstraints(minWidth: 320, maxWidth: 440),
            child: DecoratedBox(
              key: const ValueKey<String>('plugin_window_floating_side_panel'),
              decoration: BoxDecoration(
                color: tokens.card,
                borderRadius: BorderRadius.circular(MobileRadii.float),
                border: Border.all(color: tokens.border),
                boxShadow: tokens.floatShadow,
              ),
              child: ClipRRect(
                borderRadius: BorderRadius.circular(MobileRadii.float),
                child: body,
              ),
            ),
          ),
        ),
      );
    }

    return PopScope(
      canPop: true,
      onPopInvokedWithResult: (didPop, _) {
        if (didPop) {
          unawaited(
            ref
                .read(pluginWindowsProvider.notifier)
                .closePanel(
                  daemonId: livePanel.daemonId,
                  pluginId: livePanel.pluginId,
                  windowKey: livePanel.windowKey,
                  workspaceRoot: livePanel.workspaceRoot,
                ),
          );
        }
      },
      child: ColoredBox(
        key: const ValueKey<String>('plugin_window_fullscreen_page'),
        color: tokens.background,
        child: body,
      ),
    );
  }

  // ==============================
  // 私有宿主顶栏、声明式正文与交互派发
  // ==============================

  Widget _buildPanelSurface({
    required BuildContext context,
    required WidgetRef ref,
    required OpenPluginPanelState livePanel,
    required Map<String, ui.Image> spriteImages,
    required bool reducedMotion,
    required bool paused,
    required bool isFloating,
  }) {
    final t = tokens;
    final doc = livePanel.document;
    final keyboardBottom = MediaQuery.viewInsetsOf(context).bottom;
    final safeBottom = MediaQuery.paddingOf(context).bottom;
    final controller = ref.read(pluginWindowsProvider.notifier);

    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: <Widget>[
        SafeArea(
          top: !isFloating,
          bottom: false,
          child: Container(
            padding: const EdgeInsets.fromLTRB(14, 10, 14, 10),
            decoration: BoxDecoration(
              color: isFloating ? t.sidebar : t.background,
              border: Border(bottom: BorderSide(color: t.borderSubtle)),
            ),
            child: Row(
              children: <Widget>[
                if (!isFloating)
                  GestureDetector(
                    key: const ValueKey<String>('plugin_window_back_button'),
                    behavior: HitTestBehavior.opaque,
                    onTap: () {
                      unawaited(
                        controller.closePanel(
                          daemonId: livePanel.daemonId,
                          pluginId: livePanel.pluginId,
                          windowKey: livePanel.windowKey,
                          workspaceRoot: livePanel.workspaceRoot,
                        ),
                      );
                      onClose();
                    },
                    child: Container(
                      width: 34,
                      height: 34,
                      alignment: Alignment.center,
                      decoration: BoxDecoration(
                        color: t.secondary,
                        borderRadius: BorderRadius.circular(MobileRadii.pill),
                      ),
                      child: VerdorIcon(
                        VerdorIconKind.chevronLeft,
                        size: 18,
                        color: t.foreground,
                      ),
                    ),
                  ),
                if (!isFloating) const SizedBox(width: 10),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: <Widget>[
                      Text(
                        livePanel.title,
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
                        style: TextStyle(
                          fontSize: 15,
                          fontWeight: FontWeight.w600,
                          color: t.foreground,
                        ),
                      ),
                      const SizedBox(height: 1),
                      Text(
                        '来自「${livePanel.pluginDisplayName}」扩展',
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
                        style: TextStyle(
                          fontSize: 11.5,
                          color: t.mutedForeground,
                        ),
                      ),
                    ],
                  ),
                ),
                GestureDetector(
                  key: const ValueKey<String>('plugin_window_close_button'),
                  behavior: HitTestBehavior.opaque,
                  onTap: () {
                    unawaited(
                      controller.closePanel(
                        daemonId: livePanel.daemonId,
                        pluginId: livePanel.pluginId,
                        windowKey: livePanel.windowKey,
                        workspaceRoot: livePanel.workspaceRoot,
                      ),
                    );
                    onClose();
                  },
                  child: Container(
                    width: 32,
                    height: 32,
                    alignment: Alignment.center,
                    decoration: BoxDecoration(
                      color: t.secondary,
                      borderRadius: BorderRadius.circular(MobileRadii.pill),
                    ),
                    child: VerdorIcon(
                      VerdorIconKind.close,
                      size: 15,
                      color: t.foreground,
                    ),
                  ),
                ),
              ],
            ),
          ),
        ),
        Expanded(
          child: SingleChildScrollView(
            padding: EdgeInsets.fromLTRB(
              16,
              14,
              16,
              (isFloating
                  ? 16
                  : (keyboardBottom > 0 ? keyboardBottom : safeBottom) + 16),
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: <Widget>[
                if (livePanel.errorMessage != null &&
                    livePanel.errorMessage!.isNotEmpty) ...<Widget>[
                  Container(
                    padding: const EdgeInsets.all(12),
                    decoration: BoxDecoration(
                      color: t.destructiveSoft,
                      borderRadius: BorderRadius.circular(MobileRadii.ctrl),
                    ),
                    child: Text(
                      livePanel.errorMessage!,
                      style: TextStyle(fontSize: 12.5, color: t.destructive),
                    ),
                  ),
                  const SizedBox(height: 12),
                ],
                if (livePanel.loading && doc == null)
                  Padding(
                    padding: const EdgeInsets.symmetric(vertical: 28),
                    child: Text(
                      '正在加载扩展界面…',
                      textAlign: TextAlign.center,
                      style: TextStyle(fontSize: 13, color: t.mutedForeground),
                    ),
                  )
                else if (doc != null && doc.root != null)
                  SduiNodeTreeRenderer(
                    tokens: t,
                    nodes: <SduiViewNodeModel>[doc.root!],
                    viewState: <String, Object?>{
                      ...doc.state,
                      ...livePanel.formValues,
                    },
                    spriteImages: spriteImages,
                    hostActivity: hostActivity,
                    reducedMotion: reducedMotion,
                    paused: paused,
                    onInputChanged: (fieldKey, value) =>
                        controller.updatePanelFormValue(
                          instanceKey: livePanel.instanceKey,
                          fieldKey: fieldKey,
                          value: value,
                        ),
                    onOpenWindow: (action) => unawaited(
                      controller.openPanel(
                        daemonId: livePanel.daemonId,
                        pluginId: livePanel.pluginId,
                        windowKey: action.windowKey,
                        workspaceRoot: livePanel.workspaceRoot,
                        title: action.title,
                        viewId: action.viewId,
                      ),
                    ),
                    onCloseWindow: (targetKey) {
                      final keyToClose = targetKey.isNotEmpty
                          ? targetKey
                          : livePanel.windowKey;
                      unawaited(
                        controller.closePanel(
                          daemonId: livePanel.daemonId,
                          pluginId: livePanel.pluginId,
                          windowKey: keyToClose,
                          workspaceRoot: livePanel.workspaceRoot,
                        ),
                      );
                      if (keyToClose == livePanel.windowKey) {
                        onClose();
                      }
                    },
                    onInvokeAction: (actionId, payloadJson) => unawaited(
                      controller.invokePanelAction(
                        panel: livePanel,
                        actionId: actionId,
                        payloadJson: payloadJson,
                      ),
                    ),
                  )
                else
                  Container(
                    padding: const EdgeInsets.all(14),
                    decoration: BoxDecoration(
                      color: t.card,
                      borderRadius: BorderRadius.circular(MobileRadii.card),
                      border: Border.all(color: t.border),
                    ),
                    child: Text(
                      '该扩展面板在移动端暂未提供声明式视图，可在桌面端查看完整界面或直接通过对话调用其工具能力。',
                      style: TextStyle(
                        fontSize: 13,
                        height: 1.55,
                        color: t.mutedForeground,
                      ),
                    ),
                  ),
              ],
            ),
          ),
        ),
        if (doc != null && doc.footerActions.isNotEmpty)
          Container(
            padding: const EdgeInsets.fromLTRB(16, 10, 16, 12),
            decoration: BoxDecoration(
              color: isFloating ? t.sidebar : t.card,
              border: Border(top: BorderSide(color: t.borderSubtle)),
            ),
            child: SduiNodeTreeRenderer(
              tokens: t,
              nodes: doc.footerActions,
              viewState: <String, Object?>{
                ...doc.state,
                ...livePanel.formValues,
              },
              spriteImages: spriteImages,
              hostActivity: hostActivity,
              reducedMotion: reducedMotion,
              paused: paused,
              onOpenWindow: (action) => unawaited(
                controller.openPanel(
                  daemonId: livePanel.daemonId,
                  pluginId: livePanel.pluginId,
                  windowKey: action.windowKey,
                  workspaceRoot: livePanel.workspaceRoot,
                  title: action.title,
                  viewId: action.viewId,
                ),
              ),
              onCloseWindow: (_) {
                unawaited(
                  controller.closePanel(
                    daemonId: livePanel.daemonId,
                    pluginId: livePanel.pluginId,
                    windowKey: livePanel.windowKey,
                    workspaceRoot: livePanel.workspaceRoot,
                  ),
                );
                onClose();
              },
              onInvokeAction: (actionId, payloadJson) => unawaited(
                controller.invokePanelAction(
                  panel: livePanel,
                  actionId: actionId,
                  payloadJson: payloadJson,
                ),
              ),
            ),
          ),
      ],
    );
  }

  Map<String, ui.Image> _extractImagesForPlugin(
    Map<String, ui.Image> allImages,
    String pluginId,
  ) {
    final prefix = '$pluginId::';
    final out = <String, ui.Image>{};
    for (final entry in allImages.entries) {
      if (entry.key.startsWith(prefix)) {
        out[entry.key.substring(prefix.length)] = entry.value;
      }
    }
    return out;
  }
}
