/// 幽篁移动端启动落地页（`/`）。
///
/// 依据 `design/0018`、`design/0047`、`design/0083`、`design/0094`、`spec/0007`、`spec/0008` 与 `spec/0015`：
/// - 彻底取代旧底部三标签页与未登录整页拦截门，以琴漆朱批 × 月下竹影双配色四态承接多机总览、
///   跨机待确认审批与近期对话直达；
/// - 顶栏仅保留静态 [VerdorWordmark] 字标与唯一右侧扫码配对入口（`hub_scan_button`），
///   底部轻量条承载「项目 / 用量 / 设置 / 外观快切（单击切明暗，长按呼出配色浮层）」；
/// - 全部数据直接来源于 [mobileWorkspaceProvider] 与 [mobilePreferencesProvider]，零模拟数据。
library;

import 'dart:async';

import 'package:flutter/services.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:verdor_mobile/domain/approval/approval_models.dart';
import 'package:verdor_mobile/domain/workspace/mobile_domain_models.dart';
import 'package:verdor_mobile/features/auth_hub/hub_login_view.dart';
import 'package:verdor_mobile/features/connection/connection_sheets.dart';
import 'package:verdor_mobile/features/state/preferences_state.dart';
import 'package:verdor_mobile/features/workspace_state.dart';
import 'package:verdor_mobile/transport/transport_contracts.dart';
import 'package:verdor_mobile/ui/icons/verdor_icons.dart';
import 'package:verdor_mobile/ui/overlays/appearance_pickers.dart';
import 'package:verdor_mobile/ui/overlays/headless_popover.dart';
import 'package:verdor_mobile/ui/shell/adaptive_shell.dart';
import 'package:verdor_mobile/ui/theme/paper_ink_tokens.dart';

/// 幽篁多机启动落地页。
///
/// 须位于 [ProviderScope] 与 [Directionality] 祖先环境内，占满父级路由视口。
/// 未登录幽篁中继时仅在「我的电脑」上方展示内联引导卡，绝不阻挡扫码、直连与二级设置入口。
class HubScreen extends ConsumerStatefulWidget {
  /// 构造启动落地页。
  const HubScreen({
    super.key,
    required this.tokens,
    required this.shellStyle,
    required this.onOpenMachine,
    required this.onOpenSubpage,
  });

  /// 当前生效的主题令牌。
  final PaperInkTokens tokens;

  /// 当前平台壳层策略。
  final AdaptiveShellStyle shellStyle;

  /// 进入指定电脑的三栏工作区回调。
  final void Function(String deviceId, {String? sessionId, String? pane})
  onOpenMachine;

  /// 打开独立二级全屏页回调（`/projects` / `/usage` / `/settings`）。
  final ValueChanged<String> onOpenSubpage;

  @override
  ConsumerState<HubScreen> createState() => _HubScreenState();
}

// ==============================
// 私有状态与落地页视图实现
// ==============================

enum _ScanPopoverAction { openManualPair }

class _CrossDeviceApproval {
  const _CrossDeviceApproval({
    required this.approval,
    required this.targetDaemonId,
  });

  final PendingApproval approval; // 待跨机确认的审批领域模型。
  final String targetDaemonId; // 该审批所属的远端电脑 daemonId。
}

class _HubScreenState extends ConsumerState<HubScreen> {
  String? _dismissedConnectionError;

  @override
  Widget build(BuildContext context) {
    final t = widget.tokens;
    final state = ref.watch(mobileWorkspaceProvider);
    final notifier = ref.read(mobileWorkspaceProvider.notifier);

    ref.listen<MobileWorkspaceState>(mobileWorkspaceProvider, (prev, next) {
      if (next.connectionError == null && _dismissedConnectionError != null) {
        setState(() => _dismissedConnectionError = null);
      }
    });

    final topInset = MediaQuery.paddingOf(context).top;
    final bottomInset = MediaQuery.paddingOf(context).bottom;
    final crossApprovals = _collectCrossDeviceApprovals(state);
    final recentSessions = state.crossDeviceRecentSessions;
    final showConnectionError =
        state.connectionError != null &&
        state.connectionError!.isNotEmpty &&
        state.connectionError != _dismissedConnectionError;

    return ColoredBox(
      color: t.background,
      child: DecoratedBox(
        decoration: BoxDecoration(gradient: t.ambientStageGradient),
        child: Column(
          children: <Widget>[
            _buildTopBar(context, t, topInset),
            Expanded(
              child: state.isBootstrapping
                  ? _buildBootstrappingView(t)
                  : ListView(
                      padding: const EdgeInsets.fromLTRB(16, 6, 16, 24),
                      children: <Widget>[
                        if (state.lastRecoveryBanner != null &&
                            state.lastRecoveryBanner!.isNotEmpty) ...<Widget>[
                          _buildBanner(
                            t: t,
                            message: state.lastRecoveryBanner!,
                            isError: false,
                            onDismiss: notifier.dismissRecoveryBanner,
                          ),
                          const SizedBox(height: 12),
                        ],
                        if (showConnectionError) ...<Widget>[
                          _buildBanner(
                            t: t,
                            message: state.connectionError!,
                            isError: true,
                            onDismiss: () => setState(
                              () => _dismissedConnectionError =
                                  state.connectionError,
                            ),
                          ),
                          const SizedBox(height: 12),
                        ],
                        if (state.hubSession == null) ...<Widget>[
                          _buildInlineHubLoginCard(context, t),
                          const SizedBox(height: 20),
                        ],
                        _buildDevicesSection(
                          context: context,
                          t: t,
                          state: state,
                          notifier: notifier,
                          crossApprovals: crossApprovals,
                        ),
                        if (crossApprovals.isNotEmpty) ...<Widget>[
                          const SizedBox(height: 22),
                          _buildCrossApprovalsSection(t, crossApprovals),
                        ],
                        if (recentSessions.isNotEmpty) ...<Widget>[
                          const SizedBox(height: 22),
                          _buildRecentSessionsSection(t, recentSessions),
                        ],
                      ],
                    ),
            ),
            _buildBottomLightBar(context, t, bottomInset),
          ],
        ),
      ),
    );
  }

  Widget _buildTopBar(BuildContext context, PaperInkTokens t, double topInset) {
    return Padding(
      padding: EdgeInsets.fromLTRB(16, topInset + 8, 16, 8),
      child: SizedBox(
        height: 44,
        child: Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: <Widget>[
            VerdorWordmark(color: t.foreground, height: 22),
            Semantics(
              button: true,
              label: '扫码或配对电脑',
              child: GestureDetector(
                key: const ValueKey<String>('hub_scan_button'),
                behavior: HitTestBehavior.opaque,
                onTap: () {
                  HapticFeedback.selectionClick();
                  unawaited(_openScanPairPopover(context));
                },
                child: Container(
                  width: 38,
                  height: 38,
                  alignment: Alignment.center,
                  decoration: BoxDecoration(
                    color: t.secondary,
                    borderRadius: BorderRadius.circular(MobileRadii.pill),
                    border: Border.all(color: t.borderSubtle),
                  ),
                  child: VerdorIcon(
                    VerdorIconKind.scan,
                    size: 17,
                    color: t.foreground,
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildBootstrappingView(PaperInkTokens t) {
    return Center(
      child: Container(
        padding: const EdgeInsets.symmetric(horizontal: 22, vertical: 18),
        decoration: BoxDecoration(
          color: t.card,
          borderRadius: BorderRadius.circular(MobileRadii.card),
          border: Border.all(color: t.border),
        ),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: <Widget>[
            const VerdorBrandBadge(kind: 'verdor', size: 28),
            const SizedBox(height: 10),
            Text(
              '正在准备您的工作区…',
              style: TextStyle(
                fontSize: 13.5,
                fontWeight: FontWeight.w500,
                color: t.mutedForeground,
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildBanner({
    required PaperInkTokens t,
    required String message,
    required bool isError,
    required VoidCallback onDismiss,
  }) {
    final bg = isError ? t.destructiveSoft : t.emphasisSoft;
    final fg = isError ? t.destructive : t.emphasis;
    final icon = isError ? VerdorIconKind.shield : VerdorIconKind.check;
    return Container(
      padding: const EdgeInsets.fromLTRB(12, 10, 10, 10),
      decoration: BoxDecoration(
        color: bg,
        borderRadius: BorderRadius.circular(MobileRadii.ctrl),
        border: Border.all(color: fg.withValues(alpha: 0.24)),
      ),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: <Widget>[
          Padding(
            padding: const EdgeInsets.only(top: 1),
            child: VerdorIcon(icon, size: 15, color: fg),
          ),
          const SizedBox(width: 8),
          Expanded(
            child: Text(
              message,
              style: TextStyle(fontSize: 12.5, height: 1.45, color: fg),
            ),
          ),
          const SizedBox(width: 6),
          Semantics(
            button: true,
            label: '关闭提示',
            child: GestureDetector(
              behavior: HitTestBehavior.opaque,
              onTap: onDismiss,
              child: Padding(
                padding: const EdgeInsets.all(2),
                child: VerdorIcon(VerdorIconKind.close, size: 14, color: fg),
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildInlineHubLoginCard(BuildContext context, PaperInkTokens t) {
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: t.card,
        borderRadius: BorderRadius.circular(MobileRadii.card),
        border: Border.all(color: t.border),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: <Widget>[
          Row(
            children: <Widget>[
              const VerdorBrandBadge(kind: 'verdor', size: 32),
              const SizedBox(width: 11),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: <Widget>[
                    Text(
                      '连接你的电脑，随时随地接续研发',
                      style: TextStyle(
                        fontSize: 15,
                        fontWeight: FontWeight.w600,
                        color: t.foreground,
                      ),
                    ),
                    const SizedBox(height: 2),
                    Text(
                      '支持端到端加密中继与同一无线网络直连',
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
          const SizedBox(height: 10),
          Text(
            '登录幽篁账号即可自动发现名下在线电脑；若电脑就在身边，也可直接扫码或手动完成直连配对。',
            style: TextStyle(
              fontSize: 12.5,
              height: 1.55,
              color: t.mutedForeground,
            ),
          ),
          const SizedBox(height: 14),
          Row(
            children: <Widget>[
              Expanded(
                child: GestureDetector(
                  behavior: HitTestBehavior.opaque,
                  onTap: () {
                    HapticFeedback.selectionClick();
                    unawaited(_openHubLoginPopover(context));
                  },
                  child: Container(
                    height: 38,
                    padding: const EdgeInsets.symmetric(horizontal: 12),
                    decoration: BoxDecoration(
                      color: t.primary,
                      borderRadius: BorderRadius.circular(MobileRadii.ctrl),
                    ),
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: <Widget>[
                        VerdorIcon(
                          VerdorIconKind.globe,
                          size: 15,
                          color: t.primaryForeground,
                        ),
                        const SizedBox(width: 6),
                        Flexible(
                          child: Text(
                            '登录幽篁中继',
                            maxLines: 1,
                            overflow: TextOverflow.ellipsis,
                            style: TextStyle(
                              fontSize: 13,
                              fontWeight: FontWeight.w600,
                              color: t.primaryForeground,
                            ),
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
              ),
              const SizedBox(width: 8),
              GestureDetector(
                behavior: HitTestBehavior.opaque,
                onTap: () {
                  HapticFeedback.selectionClick();
                  unawaited(_openScanPairPopover(context));
                },
                child: Container(
                  height: 38,
                  padding: const EdgeInsets.symmetric(horizontal: 13),
                  decoration: BoxDecoration(
                    color: t.secondary,
                    borderRadius: BorderRadius.circular(MobileRadii.ctrl),
                  ),
                  child: Row(
                    mainAxisSize: MainAxisSize.min,
                    children: <Widget>[
                      VerdorIcon(
                        VerdorIconKind.scan,
                        size: 15,
                        color: t.foreground,
                      ),
                      const SizedBox(width: 6),
                      Text(
                        '扫码或手动直连',
                        style: TextStyle(
                          fontSize: 13,
                          fontWeight: FontWeight.w500,
                          color: t.foreground,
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

  Widget _buildDevicesSection({
    required BuildContext context,
    required PaperInkTokens t,
    required MobileWorkspaceState state,
    required MobileWorkspaceNotifier notifier,
    required List<_CrossDeviceApproval> crossApprovals,
  }) {
    final onlineCount = state.devices
        .where((d) => _isDeviceOnline(d, state))
        .length;

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: <Widget>[
        Padding(
          padding: const EdgeInsets.fromLTRB(2, 0, 2, 10),
          child: Row(
            children: <Widget>[
              Text(
                '我的电脑',
                style: TextStyle(
                  fontSize: 12.5,
                  fontWeight: FontWeight.w600,
                  color: t.mutedForeground,
                ),
              ),
              if (state.devices.isNotEmpty) ...<Widget>[
                const SizedBox(width: 8),
                Container(
                  padding: const EdgeInsets.symmetric(
                    horizontal: 7,
                    vertical: 2,
                  ),
                  decoration: BoxDecoration(
                    color: onlineCount > 0 ? t.emphasisSoft : t.secondary,
                    borderRadius: BorderRadius.circular(MobileRadii.pill),
                  ),
                  child: Text(
                    '$onlineCount/${state.devices.length} 在线',
                    style: TextStyle(
                      fontSize: 10.5,
                      fontWeight: FontWeight.w600,
                      color: onlineCount > 0 ? t.emphasis : t.mutedForeground,
                    ),
                  ),
                ),
              ],
              const Spacer(),
              if (state.hubSession != null)
                GestureDetector(
                  behavior: HitTestBehavior.opaque,
                  onTap: state.authBusy
                      ? null
                      : () {
                          HapticFeedback.selectionClick();
                          unawaited(notifier.refreshHubNodes());
                        },
                  child: Padding(
                    padding: const EdgeInsets.symmetric(
                      horizontal: 4,
                      vertical: 2,
                    ),
                    child: Text(
                      state.authBusy ? '同步中…' : '刷新列表',
                      style: TextStyle(
                        fontSize: 12,
                        fontWeight: FontWeight.w500,
                        color: state.authBusy ? t.mutedForeground : t.emphasis,
                      ),
                    ),
                  ),
                ),
            ],
          ),
        ),
        if (state.devices.isEmpty)
          _buildEmptyDevicesCard(context, t)
        else
          Column(
            children: <Widget>[
              for (var i = 0; i < state.devices.length; i++) ...<Widget>[
                if (i > 0) const SizedBox(height: 9),
                _buildDeviceCard(
                  t: t,
                  device: state.devices[i],
                  state: state,
                  crossApprovals: crossApprovals,
                ),
              ],
            ],
          ),
      ],
    );
  }

  Widget _buildEmptyDevicesCard(BuildContext context, PaperInkTokens t) {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.symmetric(horizontal: 18, vertical: 22),
      decoration: BoxDecoration(
        color: t.card,
        borderRadius: BorderRadius.circular(MobileRadii.card),
        border: Border.all(color: t.border),
      ),
      child: Column(
        children: <Widget>[
          Container(
            width: 42,
            height: 42,
            alignment: Alignment.center,
            decoration: BoxDecoration(
              color: t.sidebar,
              borderRadius: BorderRadius.circular(MobileRadii.ctrl),
            ),
            child: VerdorIcon(
              VerdorIconKind.laptop,
              size: 20,
              color: t.mutedForeground,
            ),
          ),
          const SizedBox(height: 10),
          Text(
            '还没有已连接的电脑',
            style: TextStyle(
              fontSize: 14,
              fontWeight: FontWeight.w600,
              color: t.foreground,
            ),
          ),
          const SizedBox(height: 4),
          Text(
            '登录幽篁中继可自动同步您的电脑，或点击右上角扫码与手动直连。',
            textAlign: TextAlign.center,
            style: TextStyle(
              fontSize: 12,
              height: 1.5,
              color: t.mutedForeground,
            ),
          ),
          const SizedBox(height: 14),
          GestureDetector(
            behavior: HitTestBehavior.opaque,
            onTap: () => unawaited(_openScanPairPopover(context)),
            child: Container(
              height: 34,
              padding: const EdgeInsets.symmetric(horizontal: 14),
              decoration: BoxDecoration(
                color: t.secondary,
                borderRadius: BorderRadius.circular(MobileRadii.pill),
              ),
              child: Row(
                mainAxisSize: MainAxisSize.min,
                children: <Widget>[
                  VerdorIcon(
                    VerdorIconKind.plus,
                    size: 14,
                    color: t.foreground,
                  ),
                  const SizedBox(width: 5),
                  Text(
                    '添加电脑',
                    style: TextStyle(
                      fontSize: 12.5,
                      fontWeight: FontWeight.w600,
                      color: t.foreground,
                    ),
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildDeviceCard({
    required PaperInkTokens t,
    required EndpointProfile device,
    required MobileWorkspaceState state,
    required List<_CrossDeviceApproval> crossApprovals,
  }) {
    final summary = state.deviceSummaries[device.daemonId];
    final isOnline = _isDeviceOnline(device, state);
    final isConnecting =
        device.daemonId == state.activeDeviceId &&
        (state.connectionStatus == DeviceConnectionStatus.connecting ||
            state.connectionStatus == DeviceConnectionStatus.reconnecting);
    final latency = device.latencyMs ?? summary?.latencyMs;
    final projCount = device.projectCount > 0
        ? device.projectCount
        : (summary?.projectCount ??
              (device.daemonId == state.activeDeviceId
                  ? state.projects.length
                  : 0));
    final pendingCount = crossApprovals
        .where((e) => e.targetDaemonId == device.daemonId)
        .length;
    final runningCount = device.daemonId == state.activeDeviceId
        ? state.sessions.where((s) => !s.isArchived && s.isRunning).length +
              (state.activeTurnRunning &&
                      !state.sessions.any((s) => !s.isArchived && s.isRunning)
                  ? 1
                  : 0)
        : (summary?.runningSessionCount ?? 0);
    final routeLabel = device.routeMode == ConnectionRouteMode.directTls
        ? '安全直连'
        : '加密中继';

    final metaParts = <String>[
      if (latency != null) '${latency}ms',
      '$projCount 个项目',
    ];

    Widget? trailingBadge;
    if (pendingCount > 0) {
      trailingBadge = _buildMicroBadge(
        label: '$pendingCount 待确认',
        background: t.amberSoft,
        foreground: t.amber,
      );
    } else if (runningCount > 0) {
      trailingBadge = _buildMicroBadge(
        label: '运行中',
        background: t.emphasisSoft,
        foreground: t.emphasis,
      );
    } else if (isConnecting) {
      trailingBadge = _buildMicroBadge(
        label: '连接中',
        background: t.secondary,
        foreground: t.mutedForeground,
      );
    } else if (!isOnline) {
      trailingBadge = _buildMicroBadge(
        label: '离线',
        background: t.secondary,
        foreground: t.mutedForeground,
      );
    }

    return GestureDetector(
      behavior: HitTestBehavior.opaque,
      onTap: () {
        HapticFeedback.selectionClick();
        widget.onOpenMachine(device.daemonId);
      },
      child: Opacity(
        opacity: isOnline || isConnecting ? 1.0 : 0.68,
        child: Container(
          padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 13),
          decoration: BoxDecoration(
            color: isOnline ? t.card : t.sidebar,
            borderRadius: BorderRadius.circular(MobileRadii.card),
            border: Border.all(
              color: device.daemonId == state.activeDeviceId && isOnline
                  ? t.border
                  : t.borderSubtle,
            ),
          ),
          child: Row(
            children: <Widget>[
              Container(
                width: 40,
                height: 40,
                alignment: Alignment.center,
                decoration: BoxDecoration(
                  color: isOnline ? t.emphasisSoft : t.secondary,
                  borderRadius: BorderRadius.circular(MobileRadii.ctrl),
                ),
                child: VerdorIcon(
                  _deviceIconKind(device),
                  size: 19,
                  color: isOnline ? t.emphasis : t.mutedForeground,
                ),
              ),
              const SizedBox(width: 12),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: <Widget>[
                    Row(
                      children: <Widget>[
                        Container(
                          width: 7,
                          height: 7,
                          decoration: BoxDecoration(
                            color: isOnline
                                ? t.primary
                                : t.mutedForeground.withValues(alpha: 0.5),
                            shape: BoxShape.circle,
                          ),
                        ),
                        const SizedBox(width: 7),
                        Expanded(
                          child: Text(
                            device.displayName,
                            maxLines: 1,
                            overflow: TextOverflow.ellipsis,
                            style: TextStyle(
                              fontSize: 14.5,
                              fontWeight: FontWeight.w600,
                              color: t.foreground,
                            ),
                          ),
                        ),
                      ],
                    ),
                    const SizedBox(height: 4),
                    Row(
                      children: <Widget>[
                        Container(
                          padding: const EdgeInsets.symmetric(
                            horizontal: 6,
                            vertical: 1.5,
                          ),
                          decoration: BoxDecoration(
                            color: t.secondary,
                            borderRadius: BorderRadius.circular(
                              MobileRadii.micro,
                            ),
                          ),
                          child: Text(
                            routeLabel,
                            style: TextStyle(
                              fontSize: 10.5,
                              fontWeight: FontWeight.w500,
                              color: t.sidebarForeground,
                            ),
                          ),
                        ),
                        const SizedBox(width: 6),
                        Expanded(
                          child: Text(
                            metaParts.join(' · '),
                            maxLines: 1,
                            overflow: TextOverflow.ellipsis,
                            style: TextStyle(
                              fontSize: 11.5,
                              color: t.mutedForeground,
                            ),
                          ),
                        ),
                      ],
                    ),
                  ],
                ),
              ),
              const SizedBox(width: 8),
              if (trailingBadge != null)
                trailingBadge
              else
                VerdorIcon(
                  VerdorIconKind.chevronRight,
                  size: 16,
                  color: t.mutedForeground,
                ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildCrossApprovalsSection(
    PaperInkTokens t,
    List<_CrossDeviceApproval> items,
  ) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: <Widget>[
        Padding(
          padding: const EdgeInsets.fromLTRB(2, 0, 2, 8),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: <Widget>[
              Text(
                '跨机需处理 (${items.length})',
                style: TextStyle(
                  fontSize: 12.5,
                  fontWeight: FontWeight.w600,
                  color: t.mutedForeground,
                ),
              ),
              Text(
                '点击前往确认',
                style: TextStyle(
                  fontSize: 11,
                  fontWeight: FontWeight.w500,
                  color: t.amber,
                ),
              ),
            ],
          ),
        ),
        Column(
          children: <Widget>[
            for (var i = 0; i < items.length; i++) ...<Widget>[
              if (i > 0) const SizedBox(height: 6),
              _buildCrossApprovalCard(t, items[i]),
            ],
          ],
        ),
      ],
    );
  }

  Widget _buildCrossApprovalCard(PaperInkTokens t, _CrossDeviceApproval entry) {
    final approval = entry.approval;
    final meta = <String>[
      if (approval.deviceName.isNotEmpty) approval.deviceName,
      if (approval.projectName.isNotEmpty) approval.projectName,
    ].join(' · ');

    return GestureDetector(
      behavior: HitTestBehavior.opaque,
      onTap: entry.targetDaemonId.isEmpty
          ? null
          : () {
              HapticFeedback.selectionClick();
              widget.onOpenMachine(
                entry.targetDaemonId,
                sessionId: approval.sessionId,
              );
            },
      child: Container(
        decoration: BoxDecoration(
          color: t.amberSoft,
          borderRadius: BorderRadius.circular(MobileRadii.ctrl),
        ),
        child: Stack(
          children: <Widget>[
            Positioned(
              left: 4,
              top: 10,
              bottom: 10,
              child: Container(
                width: 2.5,
                decoration: BoxDecoration(
                  color: t.amber,
                  borderRadius: BorderRadius.circular(MobileRadii.pill),
                ),
              ),
            ),
            Padding(
              padding: const EdgeInsets.fromLTRB(15, 11, 12, 11),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: <Widget>[
                  Row(
                    children: <Widget>[
                      Expanded(
                        child: Text(
                          meta.isNotEmpty ? meta : '远端电脑',
                          maxLines: 1,
                          overflow: TextOverflow.ellipsis,
                          style: TextStyle(
                            fontSize: 11.5,
                            color: t.mutedForeground,
                          ),
                        ),
                      ),
                      const SizedBox(width: 8),
                      _buildMicroBadge(
                        label: '待确认',
                        background: t.card.withValues(alpha: 0.72),
                        foreground: t.amber,
                      ),
                    ],
                  ),
                  const SizedBox(height: 4),
                  Text(
                    approval.title,
                    maxLines: 2,
                    overflow: TextOverflow.ellipsis,
                    style: TextStyle(
                      fontSize: 13.5,
                      fontWeight: FontWeight.w600,
                      color: t.foreground,
                    ),
                  ),
                  if (approval.commandPreview.isNotEmpty) ...<Widget>[
                    const SizedBox(height: 6),
                    Container(
                      width: double.infinity,
                      padding: const EdgeInsets.symmetric(
                        horizontal: 8,
                        vertical: 5,
                      ),
                      decoration: BoxDecoration(
                        color: t.card.withValues(alpha: 0.78),
                        borderRadius: BorderRadius.circular(MobileRadii.micro),
                      ),
                      child: Text(
                        approval.commandPreview,
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
                        style: TextStyle(
                          fontSize: 11.5,
                          fontFamily: 'monospace',
                          color: t.sidebarForeground,
                        ),
                      ),
                    ),
                  ],
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildRecentSessionsSection(
    PaperInkTokens t,
    List<CachedSessionDigest> sessions,
  ) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: <Widget>[
        Padding(
          padding: const EdgeInsets.fromLTRB(2, 0, 2, 8),
          child: Text(
            '近期对话',
            style: TextStyle(
              fontSize: 12.5,
              fontWeight: FontWeight.w600,
              color: t.mutedForeground,
            ),
          ),
        ),
        Column(
          children: <Widget>[
            for (var i = 0; i < sessions.length; i++) ...<Widget>[
              if (i > 0) const SizedBox(height: 4),
              _buildRecentSessionRow(t, sessions[i]),
            ],
          ],
        ),
      ],
    );
  }

  Widget _buildRecentSessionRow(PaperInkTokens t, CachedSessionDigest digest) {
    final spineColor = t.spineColor(digest.spineKind);
    final hasSpine = digest.spineKind != SessionSpineKind.idle;
    final meta = <String>[
      if (digest.deviceName.isNotEmpty) digest.deviceName,
      if (digest.projectName.isNotEmpty) digest.projectName,
      if (digest.timeLabel.isNotEmpty) digest.timeLabel,
    ].join(' · ');

    final Widget? statusBadge = switch (digest.spineKind) {
      SessionSpineKind.actionRequired => _buildMicroBadge(
        label: '待确认',
        background: t.amberSoft,
        foreground: t.amber,
      ),
      SessionSpineKind.running => _buildMicroBadge(
        label: '运行中',
        background: t.emphasisSoft,
        foreground: t.emphasis,
      ),
      SessionSpineKind.newlyCompleted => _buildMicroBadge(
        label: '新完成',
        background: t.doneSoft,
        foreground: t.done,
      ),
      SessionSpineKind.idle => null,
    };

    return GestureDetector(
      behavior: HitTestBehavior.opaque,
      onTap: digest.daemonId.isEmpty
          ? null
          : () {
              HapticFeedback.selectionClick();
              widget.onOpenMachine(
                digest.daemonId,
                sessionId: digest.sessionId,
              );
            },
      child: Container(
        decoration: BoxDecoration(
          color: digest.spineKind == SessionSpineKind.actionRequired
              ? t.amberSoft
              : null,
          borderRadius: BorderRadius.circular(MobileRadii.ctrl),
        ),
        child: Stack(
          children: <Widget>[
            if (hasSpine)
              Positioned(
                left: 3,
                top: 9,
                bottom: 9,
                child: Container(
                  width: 2.5,
                  decoration: BoxDecoration(
                    color: spineColor,
                    borderRadius: BorderRadius.circular(MobileRadii.pill),
                  ),
                ),
              ),
            Padding(
              padding: const EdgeInsets.fromLTRB(13, 10, 10, 10),
              child: Row(
                children: <Widget>[
                  VerdorBrandBadge(kind: digest.agentKind, size: 18),
                  const SizedBox(width: 10),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: <Widget>[
                        Row(
                          children: <Widget>[
                            if (digest.pinned) ...<Widget>[
                              VerdorIcon(
                                VerdorIconKind.pin,
                                size: 12,
                                color: t.emphasis,
                              ),
                              const SizedBox(width: 4),
                            ],
                            Expanded(
                              child: Text(
                                digest.title,
                                maxLines: 1,
                                overflow: TextOverflow.ellipsis,
                                style: TextStyle(
                                  fontSize: 13.5,
                                  fontWeight: FontWeight.w500,
                                  color: t.foreground,
                                ),
                              ),
                            ),
                          ],
                        ),
                        const SizedBox(height: 2),
                        Text(
                          meta,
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
                  if (statusBadge != null) ...<Widget>[
                    const SizedBox(width: 8),
                    statusBadge,
                  ],
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildBottomLightBar(
    BuildContext context,
    PaperInkTokens t,
    double bottomInset,
  ) {
    final isDark = t.brightness == Brightness.dark;
    return Container(
      padding: EdgeInsets.fromLTRB(12, 8, 12, bottomInset + 8),
      decoration: BoxDecoration(
        color: t.sidebar,
        border: Border(top: BorderSide(color: t.border)),
      ),
      child: Row(
        children: <Widget>[
          Expanded(
            child: _buildFooterAction(
              t: t,
              icon: VerdorIconKind.layers,
              label: '项目',
              onTap: () => widget.onOpenSubpage('/projects'),
            ),
          ),
          Expanded(
            child: _buildFooterAction(
              t: t,
              icon: VerdorIconKind.pie,
              label: '用量',
              onTap: () => widget.onOpenSubpage('/usage'),
            ),
          ),
          Expanded(
            child: _buildFooterAction(
              t: t,
              icon: VerdorIconKind.settings,
              label: '设置',
              onTap: () => widget.onOpenSubpage('/settings'),
            ),
          ),
          Expanded(
            child: _buildFooterAction(
              key: const ValueKey<String>('hub_theme_toggle'),
              t: t,
              icon: isDark ? VerdorIconKind.sun : VerdorIconKind.moon,
              label: isDark ? '浅色' : '深色',
              semanticsLabel: isDark ? '切换为浅色外观，长按选择配色' : '切换为深色外观，长按选择配色',
              onTap: () {
                HapticFeedback.selectionClick();
                unawaited(
                  ref
                      .read(mobilePreferencesProvider.notifier)
                      .toggleLightDark(isDark),
                );
              },
              onLongPress: () {
                HapticFeedback.mediumImpact();
                _openAppearanceQuickPopover(context, t);
              },
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildFooterAction({
    Key? key,
    required PaperInkTokens t,
    required VerdorIconKind icon,
    required String label,
    String? semanticsLabel,
    required VoidCallback onTap,
    VoidCallback? onLongPress,
  }) {
    return Semantics(
      button: true,
      label: semanticsLabel ?? label,
      child: GestureDetector(
        key: key,
        behavior: HitTestBehavior.opaque,
        onTap: onTap,
        onLongPress: onLongPress,
        child: Container(
          height: 36,
          alignment: Alignment.center,
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(MobileRadii.ctrl),
          ),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.center,
            mainAxisSize: MainAxisSize.min,
            children: <Widget>[
              VerdorIcon(icon, size: 15, color: t.sidebarForeground),
              const SizedBox(width: 5),
              Text(
                label,
                style: TextStyle(
                  fontSize: 12.5,
                  fontWeight: FontWeight.w500,
                  color: t.sidebarForeground,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  void _openAppearanceQuickPopover(
    BuildContext context,
    PaperInkTokens initialTokens,
  ) {
    unawaited(
      showAppearanceQuickPopover(
        context: context,
        initialTokens: initialTokens,
        builder: (dialogCtx, buildLiveModal) => Consumer(
          builder: (ctx, ref, _) {
            final p = ref.watch(mobilePreferencesProvider);
            final n = ref.read(mobilePreferencesProvider.notifier);
            final liveTokens = PaperInkTokens.resolve(
              preference: p.themePreference,
              platformBrightness: MediaQuery.platformBrightnessOf(ctx),
              palette: p.colorPalette,
            );
            return buildLiveModal(
              liveTokens: liveTokens,
              child: MobileAppearanceQuickPanel(
                tokens: liveTokens,
                themePreference: p.themePreference,
                colorPalette: p.colorPalette,
                onThemeChanged: (next) => unawaited(n.setThemePreference(next)),
                onPaletteChanged: (next) => unawaited(n.setColorPalette(next)),
              ),
            );
          },
        ),
      ),
    );
  }

  Widget _buildMicroBadge({
    required String label,
    required Color background,
    required Color foreground,
  }) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 7, vertical: 2.5),
      decoration: BoxDecoration(
        color: background,
        borderRadius: BorderRadius.circular(MobileRadii.micro),
      ),
      child: Text(
        label,
        style: TextStyle(
          fontSize: 10.5,
          fontWeight: FontWeight.w600,
          color: foreground,
        ),
      ),
    );
  }

  Future<void> _openHubLoginPopover(BuildContext context) async {
    final t = widget.tokens;
    await showHeadlessPopover<void>(
      context: context,
      tokens: t,
      builder: (_) => ClipRRect(
        borderRadius: BorderRadius.circular(MobileRadii.card),
        child: HubLoginView(tokens: t, isModal: true),
      ),
    );
  }

  Future<void> _openScanPairPopover(BuildContext context) async {
    final t = widget.tokens;
    final notifier = ref.read(mobileWorkspaceProvider.notifier);
    final result = await showHeadlessPopover<_ScanPopoverAction>(
      context: context,
      tokens: t,
      builder: (popCtx) => _ScanPairPopoverContent(
        tokens: t,
        onScanQr: () async {
          final before = ref.read(mobileWorkspaceProvider);
          final err = await notifier.scanPairingQrAndHandle();
          if (err != null) {
            return err;
          }
          final after = ref.read(mobileWorkspaceProvider);
          final handled =
              !identical(after.devices, before.devices) ||
              after.pendingOAuth != before.pendingOAuth ||
              after.hubSession != before.hubSession ||
              after.connectionStatus != before.connectionStatus;
          if (handled && popCtx.mounted) {
            Navigator.of(popCtx).pop();
            return null;
          }
          return '未能开启相机扫码或已取消，可使用下方粘贴链接或手动直连。';
        },
        onSubmitMagicLink: (rawLink) async {
          final err = await notifier.handleMagicLinkInput(rawLink);
          if (err == null && popCtx.mounted) {
            Navigator.of(popCtx).pop();
          }
          return err;
        },
        onOpenManualPair: () =>
            Navigator.of(popCtx).pop(_ScanPopoverAction.openManualPair),
      ),
    );

    if (result == _ScanPopoverAction.openManualPair &&
        mounted &&
        context.mounted) {
      await showHeadlessPopover<void>(
        context: context,
        tokens: widget.tokens,
        themedBuilder: (_, liveTokens) => PairDeviceSheet(
          tokens: liveTokens,
          onSubmit: (profile, credential) => unawaited(
            notifier.addDevice(profile, directCredential: credential),
          ),
        ),
      );
    }
  }

  List<_CrossDeviceApproval> _collectCrossDeviceApprovals(
    MobileWorkspaceState state,
  ) {
    final byId = <String, _CrossDeviceApproval>{};
    for (final a in state.approvals) {
      if (a.state != ApprovalDecisionState.pending) {
        continue;
      }
      final targetId = a.daemonId.isNotEmpty
          ? a.daemonId
          : state.activeDeviceId;
      byId[a.approvalId] = _CrossDeviceApproval(
        approval: a,
        targetDaemonId: targetId,
      );
    }
    for (final entry in state.deviceSummaries.values) {
      for (final a in entry.pendingApprovals) {
        if (a.state != ApprovalDecisionState.pending) {
          continue;
        }
        final targetId = a.daemonId.isNotEmpty ? a.daemonId : entry.daemonId;
        byId.putIfAbsent(
          a.approvalId,
          () => _CrossDeviceApproval(approval: a, targetDaemonId: targetId),
        );
      }
    }
    return byId.values.toList(growable: false);
  }

  bool _isDeviceOnline(EndpointProfile device, MobileWorkspaceState state) {
    if (device.daemonId == state.activeDeviceId) {
      if (state.connectionStatus == DeviceConnectionStatus.connected) {
        return true;
      }
      if (state.connectionStatus == DeviceConnectionStatus.reconnecting ||
          state.connectionStatus == DeviceConnectionStatus.error) {
        return false;
      }
    }
    return device.online;
  }

  VerdorIconKind _deviceIconKind(EndpointProfile device) {
    final os = device.osArch.toLowerCase();
    final name = device.displayName.toLowerCase();
    if (os.contains('linux') ||
        name.contains('server') ||
        name.contains('服务器') ||
        name.contains('linux')) {
      return VerdorIconKind.server;
    }
    return VerdorIconKind.laptop;
  }
}

class _ScanPairPopoverContent extends StatefulWidget {
  const _ScanPairPopoverContent({
    required this.tokens,
    required this.onScanQr,
    required this.onSubmitMagicLink,
    required this.onOpenManualPair,
  });

  final PaperInkTokens tokens; // 当前双配色四态主题令牌。
  final Future<String?> Function() onScanQr; // 拉起原生扫码器的异步回调。
  final Future<String?> Function(String rawLink)
  onSubmitMagicLink; // 提交粘贴魔术链文本的处理回调。
  final VoidCallback onOpenManualPair; // 切换至手动填写直连表单的回调。

  @override
  State<_ScanPairPopoverContent> createState() =>
      _ScanPairPopoverContentState();
}

class _ScanPairPopoverContentState extends State<_ScanPairPopoverContent> {
  final TextEditingController _linkController = TextEditingController();
  final FocusNode _linkFocusNode = FocusNode();
  bool _busy = false;
  String? _feedback;

  @override
  void dispose() {
    _linkController.dispose();
    _linkFocusNode.dispose();
    super.dispose();
  }

  Future<void> _handleScan() async {
    if (_busy) {
      return;
    }
    setState(() {
      _busy = true;
      _feedback = null;
    });
    final message = await widget.onScanQr();
    if (!mounted) {
      return;
    }
    setState(() {
      _busy = false;
      _feedback = message;
    });
  }

  Future<void> _handlePasteClipboard() async {
    final data = await Clipboard.getData(Clipboard.kTextPlain);
    final text = data?.text?.trim() ?? '';
    if (!mounted) {
      return;
    }
    if (text.isEmpty) {
      setState(() => _feedback = '剪贴板中暂无可识别的链接。');
      return;
    }
    _linkController.text = text;
    setState(() => _feedback = null);
  }

  Future<void> _handleSubmitLink() async {
    if (_busy) {
      return;
    }
    final raw = _linkController.text.trim();
    if (raw.isEmpty) {
      setState(() => _feedback = '请先粘贴幽篁配对或登录链接。');
      return;
    }
    setState(() {
      _busy = true;
      _feedback = null;
    });
    final err = await widget.onSubmitMagicLink(raw);
    if (!mounted) {
      return;
    }
    setState(() {
      _busy = false;
      _feedback = err;
    });
  }

  @override
  Widget build(BuildContext context) {
    final t = widget.tokens;
    return Padding(
      padding: const EdgeInsets.all(4),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: <Widget>[
          Row(
            children: <Widget>[
              Expanded(
                child: Text(
                  '添加或配对电脑',
                  style: TextStyle(
                    fontSize: 15.5,
                    fontWeight: FontWeight.w600,
                    color: t.foreground,
                  ),
                ),
              ),
              GestureDetector(
                behavior: HitTestBehavior.opaque,
                onTap: () => Navigator.of(context).pop(),
                child: Padding(
                  padding: const EdgeInsets.all(4),
                  child: VerdorIcon(
                    VerdorIconKind.close,
                    size: 16,
                    color: t.mutedForeground,
                  ),
                ),
              ),
            ],
          ),
          const SizedBox(height: 12),
          GestureDetector(
            behavior: HitTestBehavior.opaque,
            onTap: _busy ? null : _handleScan,
            child: Container(
              padding: const EdgeInsets.symmetric(horizontal: 13, vertical: 12),
              decoration: BoxDecoration(
                color: t.primary,
                borderRadius: BorderRadius.circular(MobileRadii.ctrl),
              ),
              child: Row(
                children: <Widget>[
                  VerdorIcon(
                    VerdorIconKind.scan,
                    size: 18,
                    color: t.primaryForeground,
                  ),
                  const SizedBox(width: 10),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: <Widget>[
                        Text(
                          _busy ? '正在识别二维码…' : '扫描电脑配对二维码',
                          style: TextStyle(
                            fontSize: 13.5,
                            fontWeight: FontWeight.w600,
                            color: t.primaryForeground,
                          ),
                        ),
                        const SizedBox(height: 1),
                        Text(
                          '快速识别桌面端配对或登录二维码',
                          style: TextStyle(
                            fontSize: 11.5,
                            color: t.primaryForeground.withValues(alpha: 0.8),
                          ),
                        ),
                      ],
                    ),
                  ),
                  VerdorIcon(
                    VerdorIconKind.chevronRight,
                    size: 15,
                    color: t.primaryForeground,
                  ),
                ],
              ),
            ),
          ),
          const SizedBox(height: 12),
          Container(
            padding: const EdgeInsets.all(12),
            decoration: BoxDecoration(
              color: t.sidebar,
              borderRadius: BorderRadius.circular(MobileRadii.ctrl),
              border: Border.all(color: t.borderSubtle),
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: <Widget>[
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: <Widget>[
                    Text(
                      '粘贴配对或登录链接',
                      style: TextStyle(
                        fontSize: 12.5,
                        fontWeight: FontWeight.w600,
                        color: t.foreground,
                      ),
                    ),
                    GestureDetector(
                      behavior: HitTestBehavior.opaque,
                      onTap: _handlePasteClipboard,
                      child: Text(
                        '粘贴剪贴板',
                        style: TextStyle(
                          fontSize: 12,
                          fontWeight: FontWeight.w500,
                          color: t.emphasis,
                        ),
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 8),
                GestureDetector(
                  behavior: HitTestBehavior.opaque,
                  onTap: _linkFocusNode.requestFocus,
                  child: Container(
                    height: 38,
                    padding: const EdgeInsets.symmetric(horizontal: 10),
                    alignment: Alignment.centerLeft,
                    decoration: BoxDecoration(
                      color: t.card,
                      borderRadius: BorderRadius.circular(MobileRadii.ctrl),
                      border: Border.all(color: t.input),
                    ),
                    child: Stack(
                      alignment: Alignment.centerLeft,
                      children: <Widget>[
                        ValueListenableBuilder<TextEditingValue>(
                          valueListenable: _linkController,
                          builder: (_, value, _) {
                            if (value.text.isNotEmpty) {
                              return const SizedBox.shrink();
                            }
                            return Text(
                              'verdor://connect?... 或 verdor://hub/login?...',
                              maxLines: 1,
                              overflow: TextOverflow.ellipsis,
                              style: TextStyle(
                                fontSize: 12,
                                color: t.mutedForeground,
                              ),
                            );
                          },
                        ),
                        EditableText(
                          controller: _linkController,
                          focusNode: _linkFocusNode,
                          maxLines: 1,
                          textInputAction: TextInputAction.done,
                          onSubmitted: (_) => unawaited(_handleSubmitLink()),
                          style: TextStyle(fontSize: 12.5, color: t.foreground),
                          cursorColor: t.primary,
                          backgroundCursorColor: t.secondary,
                          selectionColor: t.emphasisSoft,
                        ),
                      ],
                    ),
                  ),
                ),
                const SizedBox(height: 8),
                GestureDetector(
                  behavior: HitTestBehavior.opaque,
                  onTap: _busy ? null : _handleSubmitLink,
                  child: Container(
                    height: 34,
                    alignment: Alignment.center,
                    decoration: BoxDecoration(
                      color: t.secondary,
                      borderRadius: BorderRadius.circular(MobileRadii.ctrl),
                    ),
                    child: Text(
                      '识别并连接',
                      style: TextStyle(
                        fontSize: 12.5,
                        fontWeight: FontWeight.w600,
                        color: t.foreground,
                      ),
                    ),
                  ),
                ),
              ],
            ),
          ),
          if (_feedback != null) ...<Widget>[
            const SizedBox(height: 10),
            Container(
              padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 8),
              decoration: BoxDecoration(
                color: t.destructiveSoft,
                borderRadius: BorderRadius.circular(MobileRadii.ctrl),
              ),
              child: Text(
                _feedback!,
                style: TextStyle(
                  fontSize: 12,
                  height: 1.45,
                  color: t.destructive,
                ),
              ),
            ),
          ],
          const SizedBox(height: 10),
          GestureDetector(
            behavior: HitTestBehavior.opaque,
            onTap: widget.onOpenManualPair,
            child: Container(
              padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 11),
              decoration: BoxDecoration(
                color: t.secondary,
                borderRadius: BorderRadius.circular(MobileRadii.ctrl),
              ),
              child: Row(
                children: <Widget>[
                  VerdorIcon(
                    VerdorIconKind.laptop,
                    size: 16,
                    color: t.sidebarForeground,
                  ),
                  const SizedBox(width: 10),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: <Widget>[
                        Text(
                          '手动填写直连信息',
                          style: TextStyle(
                            fontSize: 13,
                            fontWeight: FontWeight.w500,
                            color: t.foreground,
                          ),
                        ),
                        Text(
                          '录入局域网地址与电脑安全指纹',
                          style: TextStyle(
                            fontSize: 11,
                            color: t.mutedForeground,
                          ),
                        ),
                      ],
                    ),
                  ),
                  VerdorIcon(
                    VerdorIconKind.chevronRight,
                    size: 15,
                    color: t.mutedForeground,
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}
