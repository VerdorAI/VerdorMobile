/// VerdorMobile 根装配与应用路由入口。
///
/// 依据 `design/0018` 与 `spec/0013`：
/// 使用独立拆分包 `material_ui` 承载根 `MaterialApp` 与基础导航能力，
/// 根层级由 [AdaptiveTabDock] 呈现三端原生 3-Tab，推入 `/chat/:sessionId`
/// 时隐藏底栏回归二级沉浸对话画布。
library;

import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';
import 'package:verdor_mobile/features/chat/chat_screen.dart';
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
          builder: (context, _) => _RootTabHost(shellStyle: style),
        ),
        GoRoute(
          path: '/chat/:sessionId',
          builder: (context, state) {
            final sessionId = state.pathParameters['sessionId'] ?? 's1';
            final brightness = MediaQuery.platformBrightnessOf(context);
            return Scaffold(
              body: ChatScreen(
                sessionId: sessionId,
                tokens: NativeTokens.ofBrightness(brightness),
                onBack: () => context.pop(),
              ),
            );
          },
        ),
      ],
    );

    return MaterialApp.router(
      title: '幽篁',
      debugShowCheckedModeBanner: false,
      themeMode: ThemeMode.system,
      theme: ThemeData(
        useMaterial3: true,
        brightness: Brightness.light,
        scaffoldBackgroundColor: NativeTokens.light.canvas,
        colorScheme: ColorScheme.fromSeed(
          seedColor: NativeTokens.light.accent,
        ),
      ),
      darkTheme: ThemeData(
        useMaterial3: true,
        brightness: Brightness.dark,
        scaffoldBackgroundColor: NativeTokens.dark.canvas,
        colorScheme: ColorScheme.fromSeed(
          seedColor: NativeTokens.dark.accent,
          brightness: Brightness.dark,
        ),
      ),
      routerConfig: router,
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

  @override
  Widget build(BuildContext context) {
    final brightness = MediaQuery.platformBrightnessOf(context);
    final tokens = NativeTokens.ofBrightness(brightness);
    final state = ref.watch(mobileWorkspaceProvider);

    final body = switch (_activeTab) {
      MobileRootTab.sessions => SessionsScreen(
        tokens: tokens,
        onJumpToTodo: () => setState(() => _activeTab = MobileRootTab.todo),
        onOpenSession: (id) => context.push('/chat/$id'),
      ),
      MobileRootTab.todo => TodoScreen(tokens: tokens),
      MobileRootTab.devices => DevicesScreen(
        tokens: tokens,
        shellStyle: widget.shellStyle,
      ),
    };

    if (widget.shellStyle == AdaptiveShellStyle.material3) {
      return Scaffold(
        backgroundColor: tokens.canvas,
        body: body,
        bottomNavigationBar: AdaptiveTabDock(
          tokens: tokens,
          style: widget.shellStyle,
          activeTab: _activeTab,
          pendingApprovalCount: state.pendingApprovalCount,
          onSelectTab: (tab) => setState(() => _activeTab = tab),
          onNewChat: () => context.push('/chat/new'),
        ),
      );
    }

    return Scaffold(
      backgroundColor: tokens.canvas,
      body: Stack(
        children: <Widget>[
          body,
          Positioned(
            left: 0,
            right: 0,
            bottom: 0,
            child: AdaptiveTabDock(
              tokens: tokens,
              style: widget.shellStyle,
              activeTab: _activeTab,
              pendingApprovalCount: state.pendingApprovalCount,
              onSelectTab: (tab) => setState(() => _activeTab = tab),
              onNewChat: () => context.push('/chat/new'),
            ),
          ),
        ],
      ),
    );
  }
}
