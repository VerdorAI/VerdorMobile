/// VerdorMobile 根装配、两段式直觉路由拓扑与全局安全/实况守卫（纯 `WidgetsApp.router`）。
///
/// 依据 `design/0018`、`design/0083`、`spec/0013`、`spec/0019` 与 `spec/0020`：
/// - 彻底移除旧底部 3-Tab 与未登录整页拦截门，首页 `/` 直达 `HubScreen`；
/// - `/machine/:deviceId` 进入三栏水平手势空间 `TriWorkspaceScreen`（左翼抽屉 ⇄ 中屏舞台 ⇄ 右翼 100% 全屏铺满工作区）；
/// - `/projects`、`/usage`、`/settings` 独立承载于 `SubpageHost`；
/// - 实时响应 `mobilePreferencesProvider` 的琴漆朱批 × 月下竹影双配色四态（`design/0083`）、
///   三档明暗偏好、系统状态栏/导航栏反色同步与两档动效；
/// - 全局监听前后台恢复 `handleAppResumed()`、TOFU 指纹变更阻断与系统/应用内实况胶囊。
library;

import 'dart:async';

import 'package:cupertino_ui/cupertino_ui.dart';
import 'package:flutter/services.dart'
    show SystemChrome, SystemUiOverlayStyle;
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:verdor_mobile/domain/approval/approval_models.dart';
import 'package:verdor_mobile/domain/workspace/mobile_domain_models.dart';
import 'package:verdor_mobile/features/connection/connection_sheets.dart';
import 'package:verdor_mobile/features/hub/hub_screen.dart';
import 'package:verdor_mobile/features/machine/tri_workspace_screen.dart';
import 'package:verdor_mobile/features/state/preferences_state.dart';
import 'package:verdor_mobile/features/subpages/subpage_host.dart';
import 'package:verdor_mobile/features/workspace_state.dart';
import 'package:verdor_mobile/ui/overlays/headless_popover.dart';
import 'package:verdor_mobile/ui/overlays/in_app_live_capsule.dart';
import 'package:verdor_mobile/ui/shell/adaptive_shell.dart';
import 'package:verdor_mobile/ui/theme/paper_ink_tokens.dart';

/// 幽篁移动端根组件。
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
        unawaited(ref.read(mobileWorkspaceProvider.notifier).handleAppResumed());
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
          pageBuilder: (context, goState) => _buildSubpageRoute(
            goState.pageKey,
            SubpageSection.projects,
          ),
        ),
        GoRoute(
          path: '/usage',
          pageBuilder: (context, goState) => _buildSubpageRoute(
            goState.pageKey,
            SubpageSection.usage,
          ),
        ),
        GoRoute(
          path: '/settings',
          pageBuilder: (context, goState) => _buildSubpageRoute(
            goState.pageKey,
            SubpageSection.settings,
          ),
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

  Page<void> _adaptivePage({
    required LocalKey key,
    required Widget child,
  }) {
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
    final showInAppCapsule =
        !wsState.nativeLiveActivityActive &&
        prefs.liveCapsuleEnabled &&
        (pendingApprovals.isNotEmpty || wsState.activeTurnRunning);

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
                    if (showInAppCapsule)
                      Positioned(
                        top: topInset + 6,
                        left: 0,
                        right: 0,
                        child: _buildLiveCapsuleOverlay(
                          tokens: tokens,
                          state: wsState,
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

  Widget _buildLiveCapsuleOverlay({
    required PaperInkTokens tokens,
    required MobileWorkspaceState state,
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
}
