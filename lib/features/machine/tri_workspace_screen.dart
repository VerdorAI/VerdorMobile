/// 进机三栏水平手势工作区宿主页（`/machine/:deviceId`）。
///
/// 依据 `design/0018`：协调左翼 [MachineSidebarDrawer]、中屏 [WelcomeStageView] /
/// [ConversationStageView] 与右翼 100% 全屏铺满 [FullScreenWorkspacePane] 之间的
/// 手势切换、设备自动建连与跨栏跳转（文件芯片定位 Diff / 检查点回跳对话）。
library;

import 'dart:async';

import 'package:flutter/widgets.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:verdor_mobile/domain/workspace/mobile_domain_models.dart';
import 'package:verdor_mobile/features/chat/conversation_stage_view.dart';
import 'package:verdor_mobile/features/chat/welcome_stage_view.dart';
import 'package:verdor_mobile/features/inspector/fullscreen_workspace_pane.dart';
import 'package:verdor_mobile/features/sidebar/machine_sidebar_drawer.dart';
import 'package:verdor_mobile/features/workspace_state.dart';
import 'package:verdor_mobile/ui/shell/tri_pane_gesture_shell.dart';
import 'package:verdor_mobile/ui/theme/paper_ink_tokens.dart';

/// 进机三栏水平手势宿主视图（`/machine/:deviceId`）。
///
/// 必须挂载在祖先 [ProviderScope] 下；内部维护三栏停靠位置 [TriPanePosition] 与
/// 欢迎舞台/沉浸对话切换态，并在 `initState` 与 `didUpdateWidget` 的帧后回调中
/// 自动连接目标设备或跳转指定会话。
class TriWorkspaceScreen extends ConsumerStatefulWidget {
  /// 构造进机三栏工作区页面。
  const TriWorkspaceScreen({
    super.key,
    required this.tokens,
    required this.deviceId,
    required this.motionPreference,
    required this.onBackToHub,
    required this.onSwitchDevice,
    required this.onOpenSubpage,
    this.initialSessionId,
    this.initialPane,
  });

  /// 当前生效的双配色四态主题令牌。
  final PaperInkTokens tokens;

  /// 目标远端电脑 `daemonId`。
  final String deviceId;

  /// 可选初始会话 ID（为空时进入欢迎舞台）。
  final String? initialSessionId;

  /// 可选初始吸附翼（`left` / `center` / `right`）。
  final String? initialPane;

  /// 动效档位偏好。
  final MotionPreference motionPreference;

  /// 返回启动落地页 `/` 回调。
  final VoidCallback onBackToHub;

  /// 切换至另一台电脑回调。
  final ValueChanged<String> onSwitchDevice;

  /// 跳转至独立二级全屏页回调（`/projects` / `/usage` / `/settings`）。
  final ValueChanged<String> onOpenSubpage;

  @override
  ConsumerState<TriWorkspaceScreen> createState() => _TriWorkspaceScreenState();
}

// ==============================
// 私有三栏联动与目标设备自动建连状态
// ==============================

class _TriWorkspaceScreenState extends ConsumerState<TriWorkspaceScreen> {
  late TriPanePosition _position;
  bool _showingWelcome = true;

  @override
  void initState() {
    super.initState();
    _position = _parsePane(widget.initialPane);
    _showingWelcome =
        widget.initialSessionId == null || widget.initialSessionId!.isEmpty;
    WidgetsBinding.instance.addPostFrameCallback((_) {
      unawaited(_bootstrapTargetMachine());
    });
  }

  @override
  void didUpdateWidget(covariant TriWorkspaceScreen oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (oldWidget.deviceId != widget.deviceId) {
      _position = _parsePane(widget.initialPane);
      _showingWelcome =
          widget.initialSessionId == null || widget.initialSessionId!.isEmpty;
      WidgetsBinding.instance.addPostFrameCallback((_) {
        unawaited(_bootstrapTargetMachine());
      });
    } else if (oldWidget.initialSessionId != widget.initialSessionId &&
        widget.initialSessionId != null &&
        widget.initialSessionId!.isNotEmpty) {
      setState(() => _showingWelcome = false);
      unawaited(
        ref
            .read(mobileWorkspaceProvider.notifier)
            .selectSession(widget.initialSessionId!),
      );
    }
  }

  TriPanePosition _parsePane(String? raw) {
    return switch (raw) {
      'left' => TriPanePosition.left,
      'right' => TriPanePosition.right,
      _ => TriPanePosition.center,
    };
  }

  Future<void> _bootstrapTargetMachine() async {
    if (!mounted) {
      return;
    }
    final state = ref.read(mobileWorkspaceProvider);
    final notifier = ref.read(mobileWorkspaceProvider.notifier);
    if (widget.deviceId.isNotEmpty &&
        (state.activeDeviceId != widget.deviceId ||
            (state.connectionStatus != DeviceConnectionStatus.connected &&
                state.connectionStatus != DeviceConnectionStatus.connecting &&
                state.connectionStatus !=
                    DeviceConnectionStatus.reconnecting))) {
      await notifier.connectToDevice(widget.deviceId);
    }
    if (!mounted) {
      return;
    }
    final targetSid = widget.initialSessionId;
    if (targetSid != null && targetSid.isNotEmpty) {
      await notifier.selectSession(targetSid);
      await notifier.markSessionRead(targetSid);
      if (mounted) {
        setState(() => _showingWelcome = false);
      }
    }
    if (_position == TriPanePosition.right) {
      unawaited(notifier.loadWorkspaceInspector());
    }
  }

  void _setPosition(TriPanePosition next) {
    if (_position == next) {
      return;
    }
    setState(() => _position = next);
    if (next == TriPanePosition.right) {
      unawaited(
        ref.read(mobileWorkspaceProvider.notifier).loadWorkspaceInspector(),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    final t = widget.tokens;
    final state = ref.watch(mobileWorkspaceProvider);
    final notifier = ref.read(mobileWorkspaceProvider.notifier);
    final activeSid = state.activeSessionId;
    final showConversation = !_showingWelcome && activeSid.isNotEmpty;

    return TriPaneGestureShell(
      tokens: t,
      position: _position,
      motionPreference: widget.motionPreference,
      onPositionChanged: _setPosition,
      leftPane: MachineSidebarDrawer(
        tokens: t,
        deviceId: widget.deviceId,
        onBackToHub: widget.onBackToHub,
        onSwitchDevice: (nextId) {
          _setPosition(TriPanePosition.center);
          widget.onSwitchDevice(nextId);
        },
        onSelectSession: (sid) {
          unawaited(notifier.selectSession(sid));
          unawaited(notifier.markSessionRead(sid));
          setState(() {
            _showingWelcome = false;
            _position = TriPanePosition.center;
          });
        },
        onStartWelcome: () {
          setState(() {
            _showingWelcome = true;
            _position = TriPanePosition.center;
          });
        },
        onOpenSubpage: (route) {
          _setPosition(TriPanePosition.center);
          widget.onOpenSubpage(route);
        },
      ),
      centerPane: showConversation
          ? ConversationStageView(
              tokens: t,
              sessionId: activeSid,
              onOpenSidebar: () => _setPosition(TriPanePosition.left),
              onOpenWorkspace: () => _setPosition(TriPanePosition.right),
              onOpenWorkspaceFile: (path) {
                notifier.focusDiffFile(path);
                _setPosition(TriPanePosition.right);
              },
              onStartWelcome: () => setState(() => _showingWelcome = true),
            )
          : WelcomeStageView(
              tokens: t,
              deviceId: widget.deviceId,
              onOpenSidebar: () => _setPosition(TriPanePosition.left),
              onOpenWorkspace: () => _setPosition(TriPanePosition.right),
              onSwitchDevice: widget.onSwitchDevice,
              onOpenSubpage: widget.onOpenSubpage,
              onSessionStarted: (sid) {
                setState(() => _showingWelcome = false);
                unawaited(notifier.markSessionRead(sid));
              },
            ),
      rightPane: FullScreenWorkspacePane(
        tokens: t,
        onBackToCenter: () => _setPosition(TriPanePosition.center),
        onJumpToConversationCheckpoint: () =>
            _setPosition(TriPanePosition.center),
      ),
    );
  }
}
