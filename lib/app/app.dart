/// VerdorMobile 根装配、两段式直觉路由拓扑与全局安全/实况守卫（纯 `WidgetsApp.router`）。
///
/// 依据 `design/0018`、`design/0083`、`design/0091`、`design/0094`、`spec/0013`、`spec/0019` 与 `spec/0020`：
/// - 彻底移除旧底部 3-Tab 与未登录整页拦截门，首页 `/` 直达 `HubScreen`；
/// - `/machine/:deviceId` 进入三栏水平手势空间 `TriWorkspaceScreen`（左翼抽屉 ⇄ 中屏舞台 ⇄ 右翼 100% 全屏铺满工作区）；
/// - `/projects`、`/usage`、`/settings` 独立承载于 `SubpageHost`，`/plugin-window/:pluginId/:windowKey` 承载插件独立窗口 `PluginWindowPage`；
/// - 实时响应 `mobilePreferencesProvider` 的琴漆朱批 × 月下竹影双配色四态（`design/0083`）、
///   三档明暗偏好、系统状态栏/导航栏反色同步与两档动效；
/// - 全局复用单一 `AppLifecycleListener` 监听前后台切换（`handleAppBackgrounded()` / `handleAppResumed()`
///   与插件表面停帧/系统实况切换）、TOFU 指纹变更阻断、全局 `PluginOverlayHost` 前景悬浮层与 `InAppLiveCapsule`。
library;

import 'dart:async';

import 'package:cupertino_ui/cupertino_ui.dart';
import 'package:flutter/services.dart' show SystemChrome, SystemUiOverlayStyle;
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:verdor_mobile/core/config/app_config.dart';
import 'package:verdor_mobile/domain/approval/approval_models.dart';
import 'package:verdor_mobile/domain/sdui/plugin_window_models.dart';
import 'package:verdor_mobile/domain/workspace/mobile_domain_models.dart';
import 'package:verdor_mobile/features/connection/connection_sheets.dart';
import 'package:verdor_mobile/features/hub/hub_screen.dart';
import 'package:verdor_mobile/features/machine/tri_workspace_screen.dart';
import 'package:verdor_mobile/features/state/plugin_windows_state.dart';
import 'package:verdor_mobile/features/state/preferences_state.dart';
import 'package:verdor_mobile/features/subpages/plugin_window_page.dart';
import 'package:verdor_mobile/features/subpages/subpage_host.dart';
import 'package:verdor_mobile/features/workspace_state.dart';
import 'package:verdor_mobile/ui/overlays/headless_popover.dart';
import 'package:verdor_mobile/ui/overlays/in_app_live_capsule.dart';
import 'package:verdor_mobile/ui/overlays/plugin_overlay_host.dart';
import 'package:verdor_mobile/ui/shell/adaptive_shell.dart';
import 'package:verdor_mobile/ui/theme/paper_ink_tokens.dart';

/// 幽篁移动端根组件（基于 `WidgetsApp.router` + Riverpod 状态树装配）。
///
/// 必须挂载在祖先 [ProviderScope] 之下。内部在 `initState` 创建并托管根级 [GoRouter]
/// 与全局 [AppLifecycleListener]，在 `dispose` 时统一释放；同时向下注入 [VerdorThemeScope]
/// 并按平台亮度与主题反色去重同步系统状态栏/导航栏样式，兼容 iOS / Android / HarmonyOS NEXT 三端。
class VerdorMobileApp extends ConsumerStatefulWidget {
  /// 构造应用根组件，[shellStyleOverride] 可供测试固定平台壳层范式。
  const VerdorMobileApp({super.key, this.shellStyleOverride});

  /// 可选壳层范式覆写（缺省按运行平台自动选择）。
  final AdaptiveShellStyle? shellStyleOverride;

  @override
  ConsumerState<VerdorMobileApp> createState() => _VerdorMobileAppState();
}

// ==============================
// 私有根路由、系统栏反色与全局守卫状态
// ==============================

class _VerdorMobileAppState extends ConsumerState<VerdorMobileApp> {
  final GlobalKey<NavigatorState> _rootNavigatorKey =
      GlobalKey<NavigatorState>();
  late final GoRouter _router;
  late final AppLifecycleListener _lifecycleListener;
  String? _lastShownTofuDaemonId;
  Brightness? _lastOverlayBrightness;

  AdaptiveShellStyle get _shellStyle =>
      widget.shellStyleOverride ?? resolveDefaultShellStyle();

  @override
  void initState() {
    super.initState();
    _router = _createRouter();
    _lifecycleListener = AppLifecycleListener(
      onResume: () {
        unawaited(
          ref.read(mobileWorkspaceProvider.notifier).handleAppResumed(),
        );
        unawaited(
          ref
              .read(pluginWindowsProvider.notifier)
              .setAppLifecycleBackgrounded(
                false,
                liveCapsuleEnabled: ref
                    .read(mobilePreferencesProvider)
                    .liveCapsuleEnabled,
              ),
        );
      },
      onPause: () {
        ref.read(mobileWorkspaceProvider.notifier).handleAppBackgrounded();
        unawaited(
          ref
              .read(pluginWindowsProvider.notifier)
              .setAppLifecycleBackgrounded(
                true,
                liveCapsuleEnabled: ref
                    .read(mobilePreferencesProvider)
                    .liveCapsuleEnabled,
              ),
        );
      },
      onHide: () {
        ref.read(mobileWorkspaceProvider.notifier).handleAppBackgrounded();
        unawaited(
          ref
              .read(pluginWindowsProvider.notifier)
              .setAppLifecycleBackgrounded(
                true,
                liveCapsuleEnabled: ref
                    .read(mobilePreferencesProvider)
                    .liveCapsuleEnabled,
              ),
        );
      },
    );
  }

  @override
  void dispose() {
    _lifecycleListener.dispose();
    _router.dispose();
    super.dispose();
  }

  PaperInkTokens _resolveTokens(BuildContext context) {
    final prefs = ref.read(mobilePreferencesProvider);
    final brightness = MediaQuery.platformBrightnessOf(context);
    return PaperInkTokens.resolve(
      preference: prefs.themePreference,
      platformBrightness: brightness,
      palette: prefs.colorPalette,
    );
  }

  SystemUiOverlayStyle _buildSystemOverlayStyle(Brightness brightness) {
    if (brightness == Brightness.light) {
      return const SystemUiOverlayStyle(
        statusBarColor: Color(0x00000000),
        statusBarBrightness: Brightness.light,
        statusBarIconBrightness: Brightness.dark,
        systemStatusBarContrastEnforced: false,
        systemNavigationBarColor: Color(0x00000000),
        systemNavigationBarIconBrightness: Brightness.dark,
        systemNavigationBarContrastEnforced: false,
      );
    }
    return const SystemUiOverlayStyle(
      statusBarColor: Color(0x00000000),
      statusBarBrightness: Brightness.dark,
      statusBarIconBrightness: Brightness.light,
      systemStatusBarContrastEnforced: false,
      systemNavigationBarColor: Color(0x00000000),
      systemNavigationBarIconBrightness: Brightness.light,
      systemNavigationBarContrastEnforced: false,
    );
  }

  GoRouter _createRouter() {
    return GoRouter(
      navigatorKey: _rootNavigatorKey,
      initialLocation: '/',
      routes: <RouteBase>[
        GoRoute(
          path: '/',
          pageBuilder: (context, goState) => _adaptivePage(
            key: goState.pageKey,
            child: Consumer(
              builder: (ctx, ref, _) {
                final prefs = ref.watch(mobilePreferencesProvider);
                final tokens = PaperInkTokens.resolve(
                  preference: prefs.themePreference,
                  platformBrightness: MediaQuery.platformBrightnessOf(ctx),
                  palette: prefs.colorPalette,
                );
                return HubScreen(
                  tokens: tokens,
                  shellStyle: _shellStyle,
                  onOpenMachine: (deviceId, {sessionId, pane}) {
                    ctx.push(
                      _buildMachineRoute(
                        deviceId,
                        sessionId: sessionId,
                        pane: pane,
                      ),
                    );
                  },
                  onOpenSubpage: (routePath) => ctx.push(routePath),
                );
              },
            ),
          ),
        ),
        GoRoute(
          path: '/machine/:deviceId',
          pageBuilder: (context, goState) {
            final deviceId = Uri.decodeComponent(
              goState.pathParameters['deviceId'] ?? '',
            );
            final sessionId = goState.uri.queryParameters['sessionId'];
            final pane = goState.uri.queryParameters['pane'];
            return _adaptivePage(
              key: goState.pageKey,
              child: Consumer(
                builder: (ctx, ref, _) {
                  final prefs = ref.watch(mobilePreferencesProvider);
                  final tokens = PaperInkTokens.resolve(
                    preference: prefs.themePreference,
                    platformBrightness: MediaQuery.platformBrightnessOf(ctx),
                    palette: prefs.colorPalette,
                  );
                  return TriWorkspaceScreen(
                    tokens: tokens,
                    deviceId: deviceId,
                    initialSessionId: sessionId,
                    initialPane: pane,
                    motionPreference: prefs.motionPreference,
                    onBackToHub: () {
                      if (ctx.canPop()) {
                        ctx.pop();
                      } else {
                        ctx.go('/');
                      }
                    },
                    onSwitchDevice: (nextDeviceId) {
                      ctx.go(_buildMachineRoute(nextDeviceId));
                    },
                    onOpenSubpage: (routePath) => ctx.push(routePath),
                  );
                },
              ),
            );
          },
        ),
        GoRoute(
          path: '/projects',
          pageBuilder: (context, goState) =>
              _buildSubpageRoute(goState.pageKey, SubpageSection.projects),
        ),
        GoRoute(
          path: '/usage',
          pageBuilder: (context, goState) =>
              _buildSubpageRoute(goState.pageKey, SubpageSection.usage),
        ),
        GoRoute(
          path: '/settings',
          pageBuilder: (context, goState) =>
              _buildSubpageRoute(goState.pageKey, SubpageSection.settings),
        ),
        GoRoute(
          path: '/plugin-window/:pluginId/:windowKey',
          pageBuilder: (context, goState) {
            final pluginId = Uri.decodeComponent(
              goState.pathParameters['pluginId'] ?? '',
            );
            final windowKey = Uri.decodeComponent(
              goState.pathParameters['windowKey'] ?? '',
            );
            return _adaptivePage(
              key: goState.pageKey,
              child: Consumer(
                builder: (ctx, ref, _) {
                  final prefs = ref.watch(mobilePreferencesProvider);
                  final ws = ref.watch(mobileWorkspaceProvider);
                  final pluginState = ref.watch(pluginWindowsProvider);
                  final tokens = PaperInkTokens.resolve(
                    preference: prefs.themePreference,
                    platformBrightness: MediaQuery.platformBrightnessOf(ctx),
                    palette: prefs.colorPalette,
                  );
                  final matching =
                      pluginState.openPanels
                          .where(
                            (p) =>
                                p.pluginId == pluginId &&
                                p.windowKey == windowKey,
                          )
                          .firstOrNull ??
                      OpenPluginPanelState(
                        daemonId: ws.activeDeviceId,
                        pluginId: pluginId,
                        pluginDisplayName: pluginId,
                        windowKey: windowKey,
                        title: pluginId,
                        viewId: 'main',
                        workspaceRoot: ws.activeWorkspaceRoot,
                      );
                  return PluginWindowPage(
                    tokens: tokens,
                    panel: matching,
                    hostActivity: ws.deriveHostActivity(
                      reducedMotion:
                          prefs.motionPreference == MotionPreference.reduced,
                    ),
                    onClose: () {
                      if (ctx.canPop()) {
                        ctx.pop();
                      } else {
                        ctx.go('/');
                      }
                    },
                  );
                },
              ),
            );
          },
        ),
      ],
    );
  }

  Page<void> _buildSubpageRoute(LocalKey key, SubpageSection section) {
    return _adaptivePage(
      key: key,
      child: Consumer(
        builder: (ctx, ref, _) {
          final prefs = ref.watch(mobilePreferencesProvider);
          final tokens = PaperInkTokens.resolve(
            preference: prefs.themePreference,
            platformBrightness: MediaQuery.platformBrightnessOf(ctx),
            palette: prefs.colorPalette,
          );
          return SubpageHost(
            tokens: tokens,
            shellStyle: _shellStyle,
            activeSection: section,
            onSwitchSection: (next) {
              final target = switch (next) {
                SubpageSection.projects => '/projects',
                SubpageSection.usage => '/usage',
                SubpageSection.settings => '/settings',
              };
              ctx.replace(target);
            },
            onBack: () {
              if (ctx.canPop()) {
                ctx.pop();
              } else {
                ctx.go('/');
              }
            },
            onOpenMachine: (deviceId, {sessionId}) {
              ctx.go(_buildMachineRoute(deviceId, sessionId: sessionId));
            },
          );
        },
      ),
    );
  }

  String _buildMachineRoute(
    String deviceId, {
    String? sessionId,
    String? pane,
  }) {
    final encoded = Uri.encodeComponent(deviceId);
    final query = <String, String>{};
    if (sessionId != null && sessionId.isNotEmpty) {
      query['sessionId'] = sessionId;
    }
    if (pane != null && pane.isNotEmpty) {
      query['pane'] = pane;
    }
    return Uri(
      path: '/machine/$encoded',
      queryParameters: query.isEmpty ? null : query,
    ).toString();
  }

  Page<void> _adaptivePage({required LocalKey key, required Widget child}) {
    final motion = ref.read(mobilePreferencesProvider).motionPreference;
    if (_shellStyle == AdaptiveShellStyle.cupertinoLiquid &&
        motion == MotionPreference.standard) {
      return CupertinoPage<void>(key: key, child: child);
    }
    final duration = PaperInkTokens.motionDuration(240, motion);
    return CustomTransitionPage<void>(
      key: key,
      transitionDuration: duration,
      reverseTransitionDuration: duration,
      child: child,
      transitionsBuilder: (context, animation, _, pageChild) {
        final curved = CurvedAnimation(
          parent: animation,
          curve: Curves.easeOutCubic,
          reverseCurve: Curves.easeInCubic,
        );
        return SlideTransition(
          position: Tween<Offset>(
            begin: const Offset(1, 0),
            end: Offset.zero,
          ).animate(curved),
          child: pageChild,
        );
      },
    );
  }

  @override
  Widget build(BuildContext context) {
    final prefs = ref.watch(mobilePreferencesProvider);
    final wsState = ref.watch(mobileWorkspaceProvider);
    final pluginState = ref.watch(pluginWindowsProvider);
    final brightness = MediaQuery.platformBrightnessOf(context);
    final tokens = PaperInkTokens.resolve(
      preference: prefs.themePreference,
      platformBrightness: brightness,
      palette: prefs.colorPalette,
    );
    final overlayStyle = _buildSystemOverlayStyle(tokens.brightness);
    if (_lastOverlayBrightness != tokens.brightness) {
      _lastOverlayBrightness = tokens.brightness;
      WidgetsBinding.instance.addPostFrameCallback((_) {
        SystemChrome.setSystemUIOverlayStyle(overlayStyle);
      });
    }

    // 监听全局 TOFU 安全指纹变更高危阻断与实况胶囊同步
    ref.listen<MobileWorkspaceState>(mobileWorkspaceProvider, (prev, next) {
      final tofu = next.pendingTofuChallenge;
      final navCtx = _rootNavigatorKey.currentContext;
      if (tofu != null &&
          tofu.daemonId != _lastShownTofuDaemonId &&
          navCtx != null &&
          navCtx.mounted) {
        _lastShownTofuDaemonId = tofu.daemonId;
        final t = _resolveTokens(navCtx);
        final notifier = ref.read(mobileWorkspaceProvider.notifier);
        unawaited(
          showHeadlessPopover<void>(
            context: navCtx,
            tokens: t,
            centered: true,
            barrierDismissible: false,
            themedBuilder: (sheetCtx, liveTokens) => TofuMismatchBlockView(
              tokens: liveTokens,
              deviceName: tofu.deviceName,
              expectedFingerprint: tofu.expectedFingerprint,
              observedFingerprint: tofu.observedFingerprint,
              onAbort: () {
                notifier.abortTofuChallenge();
                Navigator.of(sheetCtx).pop();
              },
              onTrustNew: () {
                Navigator.of(sheetCtx).pop();
                unawaited(notifier.confirmTofuNewFingerprint());
              },
            ),
          ).whenComplete(() {
            _lastShownTofuDaemonId = null;
          }),
        );
      }

      if (prev?.pendingApprovalCount != next.pendingApprovalCount ||
          prev?.activeTurnRunning != next.activeTurnRunning) {
        unawaited(
          ref
              .read(mobileWorkspaceProvider.notifier)
              .syncLiveActivity(
                enabled: ref.read(mobilePreferencesProvider).liveCapsuleEnabled,
              ),
        );
      }
    });

    final pendingApprovals = wsState.approvals
        .where((a) => a.state == ApprovalDecisionState.pending)
        .toList(growable: false);
    final showCoreInAppCapsule =
        !wsState.nativeLiveActivityActive &&
        prefs.liveCapsuleEnabled &&
        (pendingApprovals.isNotEmpty || wsState.activeTurnRunning);
    final showPluginFallbackCapsule =
        !showCoreInAppCapsule &&
        !pluginState.pluginLiveActivityActive &&
        prefs.liveCapsuleEnabled &&
        pluginState.fallbackLiveCapsuleSummary != null;
    final showInAppCapsule = showCoreInAppCapsule || showPluginFallbackCapsule;
    final reducedMotion = prefs.motionPreference == MotionPreference.reduced;
    final hostActivity = wsState.deriveHostActivity(
      reducedMotion: reducedMotion,
    );
    final activeDeviceId = wsState.activeDeviceId;
    final overlayEntries = _buildOverlayEntries(
      pluginState: pluginState,
      daemonId: activeDeviceId,
    );
    final activeOverlayIndex = pluginState.activeOverlayIndexForDevice(
      activeDeviceId,
    );
    final topPanel = pluginState.topPanel;

    return WidgetsApp.router(
      title: '幽篁',
      debugShowCheckedModeBanner: false,
      color: tokens.primary,
      textStyle: TextStyle(
        fontSize: 14,
        color: tokens.foreground,
        decoration: TextDecoration.none,
      ),
      routerConfig: _router,
      builder: (context, child) {
        final topInset = MediaQuery.paddingOf(context).top;
        final isWideViewport =
            MediaQuery.sizeOf(context).width >= AppConfig.expandedBreakpoint;
        return VerdorThemeScope(
          tokens: tokens,
          child: AnnotatedRegion<SystemUiOverlayStyle>(
            value: overlayStyle,
            child: ColoredBox(
              color: tokens.background,
              child: DefaultTextStyle(
                style: TextStyle(
                  fontSize: 14,
                  color: tokens.foreground,
                  decoration: TextDecoration.none,
                ),
                child: Stack(
                  fit: StackFit.expand,
                  children: <Widget>[
                    child ?? const SizedBox.shrink(),
                    if (overlayEntries.isNotEmpty)
                      PluginOverlayHost(
                        tokens: tokens,
                        entries: overlayEntries,
                        activeIndex: activeOverlayIndex,
                        hostActivity: hostActivity,
                        reducedMotion: reducedMotion,
                        paused: pluginState.isBackgrounded,
                        onSelectActiveIndex: (nextIdx) => ref
                            .read(pluginWindowsProvider.notifier)
                            .selectOverlayIndex(
                              daemonId: activeDeviceId,
                              index: nextIdx,
                            ),
                        onTapOverlay: (entry) => _openOverlayPopover(
                          tokens: tokens,
                          daemonId: activeDeviceId,
                          workspaceRoot: wsState.activeWorkspaceRoot,
                          entry: entry,
                          pluginState: pluginState,
                        ),
                      ),
                    if (topPanel != null)
                      PluginWindowPage(
                        tokens: tokens,
                        panel: topPanel,
                        hostActivity: hostActivity,
                        forceFloatingSidePanel: isWideViewport,
                        onClose: () {},
                      ),
                    if (showInAppCapsule)
                      Positioned(
                        top: topInset + 6,
                        left: 0,
                        right: 0,
                        child: _buildLiveCapsuleOverlay(
                          tokens: tokens,
                          state: wsState,
                          pluginState: pluginState,
                          pendingApprovals: pendingApprovals,
                          privacyMasked: prefs.privacyLockScreenEnabled,
                        ),
                      ),
                  ],
                ),
              ),
            ),
          ),
        );
      },
    );
  }

  List<PluginOverlayEntry> _buildOverlayEntries({
    required PluginWindowsState pluginState,
    required String daemonId,
  }) {
    if (daemonId.isEmpty) {
      return const <PluginOverlayEntry>[];
    }
    final blueprints = pluginState.activeOverlaysForDevice(daemonId);
    if (blueprints.isEmpty) {
      return const <PluginOverlayEntry>[];
    }
    return blueprints
        .map((bp) {
          final key = '$daemonId::${bp.pluginId}::${bp.windowKey}';
          final doc = pluginState.overlayDocuments[key];
          final sprite = doc?.findFirstSpriteSheet();
          final image = sprite != null
              ? pluginState.decodedImages['${bp.pluginId}::${sprite.assetPath}']
              : null;
          final summary = pluginState.summariesByKey[key] ?? doc?.windowSummary;
          final width = bp.defaultWidth > 0
              ? bp.defaultWidth.toDouble().clamp(52.0, 128.0)
              : 76.0;
          final height = bp.defaultHeight > 0
              ? bp.defaultHeight.toDouble().clamp(52.0, 128.0)
              : 82.0;
          return PluginOverlayEntry(
            pluginId: bp.pluginId,
            windowKey: bp.windowKey,
            title: bp.displayTitle,
            spriteSheet: sprite,
            image: image,
            summary: summary,
            preferredSize: Size(width, height),
          );
        })
        .toList(growable: false);
  }

  void _openOverlayPopover({
    required PaperInkTokens tokens,
    required String daemonId,
    required String workspaceRoot,
    required PluginOverlayEntry entry,
    required PluginWindowsState pluginState,
  }) {
    final navCtx = _rootNavigatorKey.currentContext;
    if (navCtx == null || !navCtx.mounted) {
      return;
    }
    final panelBlueprints =
        (pluginState.pluginsByDevice[daemonId] ??
                const <PluginDescriptorModel>[])
            .where((p) => p.pluginId == entry.pluginId)
            .expand((p) => p.windows)
            .where(
              (w) => w.preset == PluginWindowPreset.panel && w.isMobileVisible,
            )
            .toList(growable: false);
    final actions = <HeadlessMenuAction<String>>[
      for (final panelBp in panelBlueprints)
        HeadlessMenuAction<String>(
          value: 'open:${panelBp.windowKey}',
          label: '打开「${panelBp.displayTitle}」',
          subtitle: '以独立扩展面板查看与操作',
        ),
      const HeadlessMenuAction<String>(
        value: 'hide',
        label: '暂时收起此悬浮扩展',
        subtitle: '后续可从电脑端或通知重新唤起',
      ),
    ];
    unawaited(
      showAdaptiveContextMenu<String>(
        context: navCtx,
        tokens: tokens,
        headerLabel: entry.summary?.title.isNotEmpty == true
            ? '${entry.title} · ${entry.summary!.title}'
            : entry.title,
        actions: actions,
      ).then((picked) {
        if (picked == null) {
          return;
        }
        final ctrl = ref.read(pluginWindowsProvider.notifier);
        if (picked.startsWith('open:')) {
          final targetKey = picked.substring('open:'.length);
          unawaited(
            ctrl.openPanel(
              daemonId: daemonId,
              pluginId: entry.pluginId,
              windowKey: targetKey,
              workspaceRoot: workspaceRoot,
            ),
          );
        } else if (picked == 'hide') {
          unawaited(
            ctrl.handleWindowCommand(
              daemonId: daemonId,
              command: PluginWindowCommandModel(
                pluginId: entry.pluginId,
                workspaceRoot: workspaceRoot,
                op: PluginWindowCommandOp.close,
                windowKey: entry.windowKey,
                preset: PluginWindowPreset.overlay,
              ),
            ),
          );
        }
      }),
    );
  }

  Widget _buildLiveCapsuleOverlay({
    required PaperInkTokens tokens,
    required MobileWorkspaceState state,
    required PluginWindowsState pluginState,
    required List<PendingApproval> pendingApprovals,
    required bool privacyMasked,
  }) {
    if (pendingApprovals.isNotEmpty) {
      final first = pendingApprovals.first;
      final targetDaemon = first.daemonId.isNotEmpty
          ? first.daemonId
          : state.activeDeviceId;
      return InAppLiveCapsule(
        tokens: tokens,
        title: '${first.deviceName} · ${first.projectName}',
        detail: privacyMasked
            ? '有 ${pendingApprovals.length} 项高风险操作等待安全确认'
            : '${first.title}：${first.commandPreview}',
        badgeLabel: '${pendingApprovals.length} 项待确认',
        isWarning: true,
        onJump: () {
          if (targetDaemon.isNotEmpty) {
            _router.go(
              _buildMachineRoute(targetDaemon, sessionId: first.sessionId),
            );
          }
        },
      );
    }

    if (state.activeTurnRunning) {
      final devName = state.activeDevice?.displayName ?? '我的电脑';
      final projName = state.activeSession?.projectName ?? '自由对话';
      return InAppLiveCapsule(
        tokens: tokens,
        title: '$devName · $projName',
        detail: '智能体正在远端电脑持续执行任务',
        badgeLabel: '运行中',
        isWarning: false,
        onJump: () {
          if (state.activeDeviceId.isNotEmpty) {
            _router.go(
              _buildMachineRoute(
                state.activeDeviceId,
                sessionId: state.activeSessionId,
              ),
            );
          }
        },
      );
    }

    final pluginSummary = pluginState.fallbackLiveCapsuleSummary;
    if (pluginSummary != null) {
      final targetDaemon = pluginState.fallbackLiveCapsuleDaemonId.isNotEmpty
          ? pluginState.fallbackLiveCapsuleDaemonId
          : state.activeDeviceId;
      return InAppLiveCapsule(
        tokens: tokens,
        title: pluginState.fallbackLiveCapsuleTitle.isNotEmpty
            ? pluginState.fallbackLiveCapsuleTitle
            : '扩展实况状态',
        detail: privacyMasked
            ? '扩展状态已更新，点击查看详情'
            : (pluginSummary.subtitle.isNotEmpty
                  ? pluginSummary.subtitle
                  : '扩展正在远端同步最新状态'),
        badgeLabel: pluginSummary.effectiveBadgeLabel,
        isWarning: pluginSummary.isWarning,
        onJump: () {
          if (targetDaemon.isNotEmpty) {
            _router.go(
              _buildMachineRoute(
                targetDaemon,
                sessionId: pluginSummary.targetSessionId.isNotEmpty
                    ? pluginSummary.targetSessionId
                    : state.activeSessionId,
              ),
            );
          }
        },
      );
    }

    return const SizedBox.shrink();
  }
}
