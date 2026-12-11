/// VerdorMobile 根装配与应用路由入口（彻底零 MD3，全量采用 `WidgetsApp.router` + 真实状态驱动）。
///
/// 依据 `design/0018` 与 `spec/0013`：
/// - 根容器使用 Flutter 3.50 独立核心 `WidgetsApp.router`，完全移除 `material_ui`；
/// - 尚未登录 `VerdorHub` 且无直连设备时，首页直接引导至真实 OAuth2 PKCE 登录门户；
/// - 手机竖屏（`< 600dp`）采用原生 3-Tab，推入 `/chat/:sessionId` 隐藏底栏；
/// - 折叠屏展开态 / 平板宽屏（`>= 600dp`）自动切换双栏并尊重折痕区；
/// - 监听系统前后台生命周期，切回前台触发 `handleAppResumed()` 自动续传；
/// - 若远端节点公钥/证书发生变更，自动弹出高危 TOFU 阻断对照面板。
library;

import 'dart:async';
import 'dart:ui' show DisplayFeatureType;

import 'package:cupertino_ui/cupertino_ui.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:verdor_mobile/core/config/app_config.dart';
import 'package:verdor_mobile/features/auth_hub/hub_login_view.dart';
import 'package:verdor_mobile/features/chat/chat_screen.dart';
import 'package:verdor_mobile/features/connection/connection_sheets.dart';
import 'package:verdor_mobile/features/devices/devices_screen.dart';
import 'package:verdor_mobile/features/sessions/sessions_screen.dart';
import 'package:verdor_mobile/features/todo/todo_screen.dart';
import 'package:verdor_mobile/features/workspace_state.dart';
import 'package:verdor_mobile/ui/shell/adaptive_shell.dart';
import 'package:verdor_mobile/ui/theme/native_tokens.dart';

/// 幽篁移动端根组件。
class VerdorMobileApp extends StatelessWidget {
  /// 构造应用根组件，[shellStyleOverride] 可供测试固定平台壳层范式。
  const VerdorMobileApp({super.key, this.shellStyleOverride});

  /// 可选壳层范式覆写（缺省按运行平台自动选择）。
  final AdaptiveShellStyle? shellStyleOverride;

  @override
  Widget build(BuildContext context) {
    final style = shellStyleOverride ?? resolveDefaultShellStyle();
    final router = GoRouter(
      initialLocation: '/',
      routes: <RouteBase>[
        GoRoute(
          path: '/',
          pageBuilder: (context, goState) => _adaptivePage(
            key: goState.pageKey,
            style: style,
            child: _RootTabHost(shellStyle: style),
          ),
        ),
        GoRoute(
          path: '/chat/:sessionId',
          pageBuilder: (context, goState) {
            final sessionId = goState.pathParameters['sessionId'] ?? '';
            final brightness = MediaQuery.platformBrightnessOf(context);
            final tokens = NativeTokens.ofBrightness(brightness);
            return _adaptivePage(
              key: goState.pageKey,
              style: style,
              child: DefaultTextStyle(
                style: TextStyle(
                  fontSize: 14,
                  color: tokens.textPrimary,
                  decoration: TextDecoration.none,
                ),
                child: ChatScreen(
                  sessionId: sessionId,
                  tokens: tokens,
                  onBack: () => context.pop(),
                ),
              ),
            );
          },
        ),
      ],
    );

    final brightness = MediaQuery.platformBrightnessOf(context);
    final tokens = NativeTokens.ofBrightness(brightness);

    return WidgetsApp.router(
      title: '幽篁',
      debugShowCheckedModeBanner: false,
      color: tokens.accent,
      textStyle: TextStyle(
        fontSize: 14,
        color: tokens.textPrimary,
        decoration: TextDecoration.none,
      ),
      routerConfig: router,
    );
  }

  Page<void> _adaptivePage({
    required LocalKey key,
    required AdaptiveShellStyle style,
    required Widget child,
  }) {
    if (style == AdaptiveShellStyle.cupertinoLiquid) {
      return CupertinoPage<void>(key: key, child: child);
    }
    return CustomTransitionPage<void>(
      key: key,
      transitionDuration: const Duration(milliseconds: 240),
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
}

class _RootTabHost extends ConsumerStatefulWidget {
  const _RootTabHost({required this.shellStyle});

  final AdaptiveShellStyle shellStyle;

  @override
  ConsumerState<_RootTabHost> createState() => _RootTabHostState();
}

class _RootTabHostState extends ConsumerState<_RootTabHost> {
  MobileRootTab _activeTab = MobileRootTab.sessions;
  bool _isDockCollapsed = false;
  late final AppLifecycleListener _lifecycleListener;
  String? _lastShownTofuDaemonId;

  @override
  void initState() {
    super.initState();
    _lifecycleListener = AppLifecycleListener(
      onResume: () {
        unawaited(ref.read(mobileWorkspaceProvider.notifier).handleAppResumed());
      },
    );
  }

  @override
  void dispose() {
    _lifecycleListener.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final brightness = MediaQuery.platformBrightnessOf(context);
    final tokens = NativeTokens.ofBrightness(brightness);
    final state = ref.watch(mobileWorkspaceProvider);
    final notifier = ref.read(mobileWorkspaceProvider.notifier);

    ref.listen<MobileWorkspaceState>(mobileWorkspaceProvider, (prev, next) {
      final tofu = next.pendingTofuChallenge;
      if (tofu != null && tofu.daemonId != _lastShownTofuDaemonId && mounted) {
        _lastShownTofuDaemonId = tofu.daemonId;
        unawaited(
          showAdaptiveWorkspaceSheet(
            context: context,
            tokens: tokens,
            builder: (sheetCtx) => TofuMismatchBlockView(
              tokens: tokens,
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
    });

    if (state.isBootstrapping) {
      return ColoredBox(
        color: tokens.canvas,
        child: Center(
          child: Text(
            '正在初始化安全连接...',
            style: TextStyle(fontSize: 13.5, color: tokens.textSecondary),
          ),
        ),
      );
    }

    if (state.needsHubLogin) {
      return HubLoginView(tokens: tokens);
    }

    return LayoutBuilder(
      builder: (context, constraints) {
        final isWide = constraints.maxWidth >= AppConfig.compactBreakpoint;

        Future<void> handleNewChat() async {
          if (state.connectionStatus != DeviceConnectionStatus.connected) {
            setState(() => _activeTab = MobileRootTab.devices);
            return;
          }
          final createdId = await notifier.createNewSession();
          if (createdId != null && context.mounted && !isWide) {
            await context.push('/chat/$createdId');
          }
        }

        final paneBody = switch (_activeTab) {
          MobileRootTab.sessions => SessionsScreen(
            tokens: tokens,
            shellStyle: widget.shellStyle,
            onJumpToTodo: () => setState(() => _activeTab = MobileRootTab.todo),
            onJumpToDevices: () =>
                setState(() => _activeTab = MobileRootTab.devices),
            onOpenSession: (id) {
              unawaited(notifier.selectSession(id));
              if (!isWide) {
                context.push('/chat/$id');
              }
            },
            onNewChat: () => unawaited(handleNewChat()),
          ),
          MobileRootTab.todo => TodoScreen(tokens: tokens),
          MobileRootTab.devices => DevicesScreen(
            tokens: tokens,
            shellStyle: widget.shellStyle,
          ),
        };

        final scrolledPaneBody = NotificationListener<ScrollNotification>(
          onNotification: _handleScrollNotification,
          child: paneBody,
        );

        if (isWide) {
          return _buildFoldableDualPane(
            context: context,
            tokens: tokens,
            state: state,
            leftPaneBody: scrolledPaneBody,
            totalWidth: constraints.maxWidth,
            onNewChat: handleNewChat,
          );
        }

        final isRouteCurrent = ModalRoute.of(context)?.isCurrent ?? true;
        return ValueListenableBuilder<int>(
          valueListenable: activeModalSheetDepthNotifier,
          builder: (context, sheetDepth, _) {
            final dockVisible = isRouteCurrent && sheetDepth == 0;
            return ColoredBox(
              color: tokens.canvas,
              child: Stack(
                children: <Widget>[
                  scrolledPaneBody,
                  Positioned(
                    left: 0,
                    right: 0,
                    bottom: 0,
                    child: AdaptiveTabDock(
                      tokens: tokens,
                      style: widget.shellStyle,
                      activeTab: _activeTab,
                      pendingApprovalCount: state.pendingApprovalCount,
                      isCollapsed: _isDockCollapsed,
                      isVisible: dockVisible,
                      onSelectTab: _selectTab,
                      onCollapsedChanged: (collapsed) =>
                          setState(() => _isDockCollapsed = collapsed),
                      onNewChat: () => unawaited(handleNewChat()),
                    ),
                  ),
                ],
              ),
            );
          },
        );
      },
    );
  }

  /// 折叠屏展开态 / 平板双栏布局（自动避让物理折痕 hinge 边界）。
  Widget _buildFoldableDualPane({
    required BuildContext context,
    required NativeTokens tokens,
    required MobileWorkspaceState state,
    required Widget leftPaneBody,
    required double totalWidth,
    required Future<void> Function() onNewChat,
  }) {
    final features = MediaQuery.displayFeaturesOf(context);
    double? hingeLeft;
    double hingeWidth = 0;
    for (final feature in features) {
      if ((feature.type == DisplayFeatureType.hinge ||
              feature.type == DisplayFeatureType.fold) &&
          feature.bounds.left > 240 &&
          feature.bounds.right < totalWidth - 280) {
        hingeLeft = feature.bounds.left;
        hingeWidth = feature.bounds.width;
        break;
      }
    }

    final leftWidth = hingeLeft ??
        (totalWidth >= AppConfig.expandedBreakpoint ? 360.0 : 300.0);

    return ColoredBox(
      color: tokens.canvas,
      child: Row(
        children: <Widget>[
          SizedBox(
            width: leftWidth,
            child: ValueListenableBuilder<int>(
              valueListenable: activeModalSheetDepthNotifier,
              builder: (context, sheetDepth, _) {
                final routeActive = ModalRoute.of(context)?.isCurrent ?? true;
                return Stack(
                  children: <Widget>[
                    leftPaneBody,
                    Positioned(
                      left: 0,
                      right: 0,
                      bottom: 0,
                      child: AdaptiveTabDock(
                        tokens: tokens,
                        style: widget.shellStyle,
                        activeTab: _activeTab,
                        pendingApprovalCount: state.pendingApprovalCount,
                        isCollapsed: _isDockCollapsed,
                        isVisible: routeActive && sheetDepth == 0,
                        onSelectTab: _selectTab,
                        onCollapsedChanged: (collapsed) =>
                            setState(() => _isDockCollapsed = collapsed),
                        onNewChat: () => unawaited(onNewChat()),
                      ),
                    ),
                  ],
                );
              },
            ),
          ),
          Container(
            width: hingeWidth > 0 ? hingeWidth : 1,
            color: tokens.hairline,
          ),
          Expanded(
            child: ChatScreen(
              sessionId: state.activeSessionId,
              tokens: tokens,
              showBackButton: false,
              onBack: () {},
            ),
          ),
        ],
      ),
    );
  }

  void _selectTab(MobileRootTab tab) {
    setState(() {
      _activeTab = tab;
      _isDockCollapsed = false;
    });
  }

  bool _handleScrollNotification(ScrollNotification notification) {
    if (notification.depth != 0 || notification.metrics.axis != Axis.vertical) {
      return false;
    }
    if (notification is ScrollUpdateNotification) {
      final delta = notification.scrollDelta ?? 0;
      if (delta > 6 && notification.metrics.pixels > 24 && !_isDockCollapsed) {
        setState(() => _isDockCollapsed = true);
      } else if ((delta < -6 || notification.metrics.pixels <= 8) &&
          _isDockCollapsed) {
        setState(() => _isDockCollapsed = false);
      }
    }
    return false;
  }
}
