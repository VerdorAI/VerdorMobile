/// 进机三栏空间左翼幽篁侧栏抽屉。
///
/// 依据 `design/0018`、`design/0057`、`design/0083`、`design/0094`、`spec/0007`、`spec/0008`、`spec/0015` 与 `BUG 0195`：
/// - 顶部展示静态 [VerdorWordmark] 与 `< 全部机器` 返航胶囊及当前电脑快切卡；
/// - 中部提供实时搜索、实心主色「新对话」入口、双排类型/项目筛选胶囊，以及按
///   「需处理 / 进行中 / 已置顶 / 近期对话」分组的 `2.5px` 四态语义书脊会话列表；
/// - 支持长按或点击尾随 `…` 唤起无头上下文菜单（置顶、重命名、查看项目、归档），
///   底部固定提供「项目 / 用量 / 设置 / 外观快切（单击切明暗，长按呼出配色浮层）」快捷条。
library;

import 'dart:async';

import 'package:flutter/services.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:verdor_mobile/data/mobile_repositories.dart';
import 'package:verdor_mobile/domain/workspace/mobile_domain_models.dart';
import 'package:verdor_mobile/features/state/preferences_state.dart';
import 'package:verdor_mobile/features/workspace_state.dart';
import 'package:verdor_mobile/transport/transport_contracts.dart';
import 'package:verdor_mobile/ui/icons/verdor_icons.dart';
import 'package:verdor_mobile/ui/overlays/appearance_pickers.dart';
import 'package:verdor_mobile/ui/overlays/headless_popover.dart';
import 'package:verdor_mobile/ui/theme/paper_ink_tokens.dart';

/// 进机三栏空间左翼抽屉组件。
///
/// 须放置于有界宽度与高度的父级容器（如三栏壳层左翼）及 [ProviderScope] 内。
/// 内部自持搜索框 [TextEditingController] 与 [FocusNode]，并在释放时自动销毁。
class MachineSidebarDrawer extends ConsumerStatefulWidget {
  /// 构造左翼幽篁侧栏抽屉。
  const MachineSidebarDrawer({
    super.key,
    required this.tokens,
    required this.deviceId,
    required this.onBackToHub,
    required this.onSwitchDevice,
    required this.onSelectSession,
    required this.onStartWelcome,
    required this.onOpenSubpage,
  });

  /// 当前生效的主题令牌。
  final PaperInkTokens tokens;

  /// 当前所在远端电脑标识。
  final String deviceId;

  /// 返回落地页全部机器回调。
  final VoidCallback onBackToHub;

  /// 切换其他远端电脑回调。
  final ValueChanged<String> onSwitchDevice;

  /// 选中并进入指定会话回调。
  final ValueChanged<String> onSelectSession;

  /// 返回当前电脑欢迎舞台以发起新对话回调。
  final VoidCallback onStartWelcome;

  /// 打开独立二级全屏页回调。
  final ValueChanged<String> onOpenSubpage;

  @override
  ConsumerState<MachineSidebarDrawer> createState() =>
      _MachineSidebarDrawerState();
}

// ==============================
// 私有筛选状态与侧栏抽屉实现
// ==============================

enum _SessionKindFilter { all, free, project }

enum _SessionMenuAction { togglePin, rename, viewProjects, archive }

class _MachineSidebarDrawerState extends ConsumerState<MachineSidebarDrawer> {
  final TextEditingController _searchController = TextEditingController();
  final FocusNode _searchFocusNode = FocusNode();

  _SessionKindFilter _kindFilter = _SessionKindFilter.all;
  String? _selectedProject;
  String _searchQuery = '';

  @override
  void initState() {
    super.initState();
    _searchController.addListener(_onSearchChanged);
  }

  @override
  void didUpdateWidget(covariant MachineSidebarDrawer oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (oldWidget.deviceId != widget.deviceId) {
      _selectedProject = null;
      _kindFilter = _SessionKindFilter.all;
      if (_searchController.text.isNotEmpty) {
        _searchController.clear();
      }
    }
  }

  @override
  void dispose() {
    _searchController.removeListener(_onSearchChanged);
    _searchController.dispose();
    _searchFocusNode.dispose();
    super.dispose();
  }

  void _onSearchChanged() {
    final next = _searchController.text;
    if (next != _searchQuery) {
      setState(() => _searchQuery = next);
    }
  }

  @override
  Widget build(BuildContext context) {
    final t = widget.tokens;
    final state = ref.watch(mobileWorkspaceProvider);
    final topInset = MediaQuery.paddingOf(context).top;
    final bottomInset = MediaQuery.paddingOf(context).bottom;

    final activeDevice = _resolveCurrentDevice(state);
    final activeSessions = state.sessions
        .where((s) => !s.isArchived)
        .toList(growable: false);
    final projectNames = _extractProjectNames(activeSessions);
    final effectiveProject =
        (_selectedProject != null && projectNames.contains(_selectedProject))
        ? _selectedProject
        : null;
    final filtered = _filterSessions(
      sessions: activeSessions,
      kindFilter: _kindFilter,
      selectedProject: effectiveProject,
      query: _searchQuery,
    );

    final actionList = <SessionSummary>[];
    final runningList = <SessionSummary>[];
    final pinnedList = <SessionSummary>[];
    final recentList = <SessionSummary>[];
    for (final s in filtered) {
      if (s.spineKind == SessionSpineKind.actionRequired) {
        actionList.add(s);
      } else if (s.spineKind == SessionSpineKind.running) {
        runningList.add(s);
      } else if (s.pinned) {
        pinnedList.add(s);
      } else {
        recentList.add(s);
      }
    }

    final hasActiveFilters =
        _searchQuery.trim().isNotEmpty ||
        _kindFilter != _SessionKindFilter.all ||
        effectiveProject != null;

    return ColoredBox(
      color: t.sidebar,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: <Widget>[
          Padding(
            padding: EdgeInsets.fromLTRB(14, topInset + 10, 14, 10),
            child: Column(
              children: <Widget>[
                _buildTopRow(t),
                const SizedBox(height: 10),
                _buildMachineSwitcherCard(context, t, state, activeDevice),
              ],
            ),
          ),
          Padding(
            padding: const EdgeInsets.fromLTRB(14, 0, 14, 8),
            child: _buildSearchAndNewChatRow(t),
          ),
          Padding(
            padding: const EdgeInsets.fromLTRB(14, 0, 14, 8),
            child: _buildKindSegmentedBar(t),
          ),
          if (projectNames.isNotEmpty &&
              _kindFilter != _SessionKindFilter.free) ...<Widget>[
            _buildProjectChipsRow(t, projectNames, effectiveProject),
            const SizedBox(height: 8),
          ],
          Expanded(
            child: filtered.isEmpty
                ? _buildEmptySessionsView(
                    t: t,
                    hasActiveFilters: hasActiveFilters,
                  )
                : ListView(
                    padding: const EdgeInsets.fromLTRB(10, 2, 10, 12),
                    children: <Widget>[
                      if (actionList.isNotEmpty) ...<Widget>[
                        _buildSessionGroup(
                          context: context,
                          t: t,
                          title: '需处理 (${actionList.length})',
                          sessions: actionList,
                          activeSessionId: state.activeSessionId,
                        ),
                        const SizedBox(height: 12),
                      ],
                      if (runningList.isNotEmpty) ...<Widget>[
                        _buildSessionGroup(
                          context: context,
                          t: t,
                          title: '进行中 (${runningList.length})',
                          sessions: runningList,
                          activeSessionId: state.activeSessionId,
                        ),
                        const SizedBox(height: 12),
                      ],
                      if (pinnedList.isNotEmpty) ...<Widget>[
                        _buildSessionGroup(
                          context: context,
                          t: t,
                          title: '已置顶 (${pinnedList.length})',
                          sessions: pinnedList,
                          activeSessionId: state.activeSessionId,
                        ),
                        const SizedBox(height: 12),
                      ],
                      if (recentList.isNotEmpty)
                        _buildSessionGroup(
                          context: context,
                          t: t,
                          title: '近期对话 (${recentList.length})',
                          sessions: recentList,
                          activeSessionId: state.activeSessionId,
                        ),
                    ],
                  ),
          ),
          _buildBottomQuickBar(context, t, bottomInset),
        ],
      ),
    );
  }

  Widget _buildTopRow(PaperInkTokens t) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: <Widget>[
        VerdorWordmark(color: t.foreground, height: 20),
        Semantics(
          button: true,
          label: '返回全部机器',
          child: GestureDetector(
            behavior: HitTestBehavior.opaque,
            onTap: () {
              HapticFeedback.selectionClick();
              widget.onBackToHub();
            },
            child: Container(
              height: 29,
              padding: const EdgeInsets.symmetric(horizontal: 10),
              decoration: BoxDecoration(
                color: t.secondary,
                borderRadius: BorderRadius.circular(MobileRadii.pill),
              ),
              child: Row(
                mainAxisSize: MainAxisSize.min,
                children: <Widget>[
                  VerdorIcon(
                    VerdorIconKind.chevronLeft,
                    size: 13,
                    color: t.sidebarForeground,
                  ),
                  const SizedBox(width: 3),
                  Text(
                    '全部机器',
                    style: TextStyle(
                      fontSize: 11.5,
                      fontWeight: FontWeight.w500,
                      color: t.sidebarForeground,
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

  Widget _buildMachineSwitcherCard(
    BuildContext context,
    PaperInkTokens t,
    MobileWorkspaceState state,
    EndpointProfile? device,
  ) {
    final name = device?.displayName ?? '当前电脑';
    final isOnline =
        device != null &&
        ((device.daemonId == state.activeDeviceId &&
                state.connectionStatus == DeviceConnectionStatus.connected) ||
            (device.daemonId != state.activeDeviceId && device.online));
    final isConnecting =
        device != null &&
        device.daemonId == state.activeDeviceId &&
        state.connectionStatus == DeviceConnectionStatus.connecting;
    final isReconnecting =
        device != null &&
        device.daemonId == state.activeDeviceId &&
        state.connectionStatus == DeviceConnectionStatus.reconnecting;
    final routeLabel = device == null
        ? '未连接'
        : (device.routeMode == ConnectionRouteMode.directTls ? '安全直连' : '加密中继');
    final latency =
        device?.latencyMs ??
        (device != null
            ? state.deviceSummaries[device.daemonId]?.latencyMs
            : null);
    final statusText = isReconnecting
        ? '重连中…'
        : (isConnecting ? '连接中…' : (isOnline ? '在线' : '离线'));
    final subtitle = <String>[
      routeLabel,
      if (device != null) statusText,
      if (latency != null) '${latency}ms',
    ].join(' · ');

    return Semantics(
      button: true,
      label: '切换远端电脑',
      child: GestureDetector(
        behavior: HitTestBehavior.opaque,
        onTap: () {
          HapticFeedback.selectionClick();
          unawaited(_openDeviceSwitcher(context, state));
        },
        child: Container(
          padding: const EdgeInsets.symmetric(horizontal: 11, vertical: 9),
          decoration: BoxDecoration(
            color: t.card,
            borderRadius: BorderRadius.circular(MobileRadii.ctrl),
            border: Border.all(color: t.border),
          ),
          child: Row(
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
              const SizedBox(width: 9),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: <Widget>[
                    Text(
                      name,
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                      style: TextStyle(
                        fontSize: 13,
                        fontWeight: FontWeight.w600,
                        color: t.foreground,
                      ),
                    ),
                    const SizedBox(height: 1),
                    Text(
                      subtitle,
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                      style: TextStyle(fontSize: 11, color: t.mutedForeground),
                    ),
                  ],
                ),
              ),
              const SizedBox(width: 6),
              VerdorIcon(
                VerdorIconKind.chevronDown,
                size: 15,
                color: t.mutedForeground,
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildSearchAndNewChatRow(PaperInkTokens t) {
    return Row(
      children: <Widget>[
        Expanded(
          child: GestureDetector(
            behavior: HitTestBehavior.opaque,
            onTap: _searchFocusNode.requestFocus,
            child: Container(
              height: 36,
              padding: const EdgeInsets.symmetric(horizontal: 10),
              decoration: BoxDecoration(
                color: t.secondary,
                borderRadius: BorderRadius.circular(MobileRadii.ctrl),
              ),
              child: Row(
                children: <Widget>[
                  VerdorIcon(
                    VerdorIconKind.search,
                    size: 14,
                    color: t.mutedForeground,
                  ),
                  const SizedBox(width: 6),
                  Expanded(
                    child: Stack(
                      alignment: Alignment.centerLeft,
                      children: <Widget>[
                        if (_searchQuery.isEmpty)
                          Text(
                            '搜索对话…',
                            maxLines: 1,
                            overflow: TextOverflow.ellipsis,
                            style: TextStyle(
                              fontSize: 12.5,
                              color: t.mutedForeground,
                            ),
                          ),
                        EditableText(
                          controller: _searchController,
                          focusNode: _searchFocusNode,
                          maxLines: 1,
                          textInputAction: TextInputAction.search,
                          style: TextStyle(fontSize: 12.5, color: t.foreground),
                          cursorColor: t.primary,
                          backgroundCursorColor: t.card,
                          selectionColor: t.emphasisSoft,
                        ),
                      ],
                    ),
                  ),
                  if (_searchQuery.isNotEmpty)
                    GestureDetector(
                      behavior: HitTestBehavior.opaque,
                      onTap: () => _searchController.clear(),
                      child: Padding(
                        padding: const EdgeInsets.only(left: 4),
                        child: VerdorIcon(
                          VerdorIconKind.close,
                          size: 13,
                          color: t.mutedForeground,
                        ),
                      ),
                    ),
                ],
              ),
            ),
          ),
        ),
        const SizedBox(width: 8),
        Semantics(
          button: true,
          label: '发起新对话',
          child: GestureDetector(
            key: const ValueKey<String>('sidebar_new_chat_button'),
            behavior: HitTestBehavior.opaque,
            onTap: () {
              HapticFeedback.selectionClick();
              widget.onStartWelcome();
            },
            child: Container(
              height: 36,
              padding: const EdgeInsets.symmetric(horizontal: 11),
              decoration: BoxDecoration(
                color: t.primary,
                borderRadius: BorderRadius.circular(MobileRadii.ctrl),
              ),
              child: Row(
                mainAxisSize: MainAxisSize.min,
                children: <Widget>[
                  VerdorIcon(
                    VerdorIconKind.compose,
                    size: 13,
                    color: t.primaryForeground,
                  ),
                  const SizedBox(width: 5),
                  Text(
                    '新对话',
                    style: TextStyle(
                      fontSize: 12,
                      fontWeight: FontWeight.w600,
                      color: t.primaryForeground,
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

  Widget _buildKindSegmentedBar(PaperInkTokens t) {
    return Container(
      padding: const EdgeInsets.all(3),
      decoration: BoxDecoration(
        color: t.segTrack,
        borderRadius: BorderRadius.circular(MobileRadii.ctrl),
      ),
      child: Row(
        children: <Widget>[
          _buildKindSegmentItem(t, _SessionKindFilter.all, '全部'),
          _buildKindSegmentItem(t, _SessionKindFilter.free, '自由对话'),
          _buildKindSegmentItem(t, _SessionKindFilter.project, '项目'),
        ],
      ),
    );
  }

  Widget _buildKindSegmentItem(
    PaperInkTokens t,
    _SessionKindFilter value,
    String label,
  ) {
    final active = _kindFilter == value;
    return Expanded(
      child: GestureDetector(
        behavior: HitTestBehavior.opaque,
        onTap: () {
          if (_kindFilter == value) {
            return;
          }
          HapticFeedback.selectionClick();
          setState(() {
            _kindFilter = value;
            if (value == _SessionKindFilter.free) {
              _selectedProject = null;
            }
          });
        },
        child: Container(
          height: 28,
          alignment: Alignment.center,
          decoration: BoxDecoration(
            color: active ? t.segThumb : null,
            borderRadius: BorderRadius.circular(9),
          ),
          child: Text(
            label,
            maxLines: 1,
            overflow: TextOverflow.ellipsis,
            style: TextStyle(
              fontSize: 12,
              fontWeight: active ? FontWeight.w600 : FontWeight.w500,
              color: active ? t.emphasis : t.mutedForeground,
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildProjectChipsRow(
    PaperInkTokens t,
    List<String> projectNames,
    String? effectiveProject,
  ) {
    return SizedBox(
      height: 28,
      child: ListView(
        scrollDirection: Axis.horizontal,
        padding: const EdgeInsets.symmetric(horizontal: 14),
        children: <Widget>[
          _buildProjectChip(
            t: t,
            label: '全部项目',
            active: effectiveProject == null,
            onTap: () => setState(() => _selectedProject = null),
          ),
          for (final proj in projectNames) ...<Widget>[
            const SizedBox(width: 6),
            _buildProjectChip(
              t: t,
              label: proj,
              active: effectiveProject == proj,
              onTap: () {
                HapticFeedback.selectionClick();
                setState(() => _selectedProject = proj);
              },
            ),
          ],
        ],
      ),
    );
  }

  Widget _buildProjectChip({
    required PaperInkTokens t,
    required String label,
    required bool active,
    required VoidCallback onTap,
  }) {
    return GestureDetector(
      behavior: HitTestBehavior.opaque,
      onTap: onTap,
      child: Container(
        alignment: Alignment.center,
        padding: const EdgeInsets.symmetric(horizontal: 10),
        decoration: BoxDecoration(
          color: active ? t.emphasisSoft : t.secondary,
          borderRadius: BorderRadius.circular(MobileRadii.pill),
        ),
        child: Text(
          label,
          maxLines: 1,
          overflow: TextOverflow.ellipsis,
          style: TextStyle(
            fontSize: 11.5,
            fontWeight: active ? FontWeight.w600 : FontWeight.w500,
            color: active ? t.emphasis : t.mutedForeground,
          ),
        ),
      ),
    );
  }

  Widget _buildSessionGroup({
    required BuildContext context,
    required PaperInkTokens t,
    required String title,
    required List<SessionSummary> sessions,
    required String activeSessionId,
  }) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: <Widget>[
        Padding(
          padding: const EdgeInsets.fromLTRB(6, 0, 6, 5),
          child: Text(
            title,
            style: TextStyle(
              fontSize: 11,
              fontWeight: FontWeight.w600,
              color: t.mutedForeground,
            ),
          ),
        ),
        for (var i = 0; i < sessions.length; i++) ...<Widget>[
          if (i > 0) const SizedBox(height: 3),
          _buildSessionRow(
            context: context,
            t: t,
            session: sessions[i],
            isActive: sessions[i].sessionId == activeSessionId,
          ),
        ],
      ],
    );
  }

  Widget _buildSessionRow({
    required BuildContext context,
    required PaperInkTokens t,
    required SessionSummary session,
    required bool isActive,
  }) {
    final spineColor = t.spineColor(session.spineKind);
    final hasSpine = session.spineKind != SessionSpineKind.idle;
    final isActionRequired =
        session.spineKind == SessionSpineKind.actionRequired;
    final projectLabel = _isFreeSession(session) ? '自由对话' : session.projectName;
    final metaParts = <String>[
      projectLabel,
      if (session.subtitle.isNotEmpty && session.subtitle != projectLabel)
        session.subtitle,
      if (session.timeLabel.isNotEmpty) session.timeLabel,
    ];

    final Color? rowBg;
    if (isActionRequired) {
      rowBg = t.amberSoft;
    } else if (isActive) {
      rowBg = t.emphasisSoft;
    } else {
      rowBg = null;
    }

    return GestureDetector(
      behavior: HitTestBehavior.opaque,
      onTap: () {
        HapticFeedback.selectionClick();
        widget.onSelectSession(session.sessionId);
      },
      onLongPress: () {
        HapticFeedback.mediumImpact();
        unawaited(_openSessionMenu(context, session));
      },
      child: Container(
        decoration: BoxDecoration(
          color: rowBg,
          borderRadius: BorderRadius.circular(MobileRadii.ctrl),
          border: isActive && isActionRequired
              ? Border.all(color: t.amberBorder)
              : null,
        ),
        child: Stack(
          children: <Widget>[
            if (hasSpine)
              Positioned(
                left: 3,
                top: 8,
                bottom: 8,
                child: Container(
                  width: 2.5,
                  decoration: BoxDecoration(
                    color: spineColor,
                    borderRadius: BorderRadius.circular(MobileRadii.pill),
                  ),
                ),
              ),
            Padding(
              padding: const EdgeInsets.fromLTRB(12, 9, 6, 9),
              child: Row(
                children: <Widget>[
                  VerdorBrandBadge(kind: session.agentKind, size: 16),
                  const SizedBox(width: 9),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: <Widget>[
                        Row(
                          children: <Widget>[
                            if (session.pinned) ...<Widget>[
                              VerdorIcon(
                                VerdorIconKind.pin,
                                size: 11,
                                color: t.emphasis,
                              ),
                              const SizedBox(width: 4),
                            ],
                            Expanded(
                              child: Text(
                                session.title,
                                maxLines: 1,
                                overflow: TextOverflow.ellipsis,
                                style: TextStyle(
                                  fontSize: 13,
                                  fontWeight: isActive
                                      ? FontWeight.w600
                                      : FontWeight.w500,
                                  color: t.foreground,
                                ),
                              ),
                            ),
                          ],
                        ),
                        const SizedBox(height: 2),
                        Text(
                          metaParts.join(' · '),
                          maxLines: 1,
                          overflow: TextOverflow.ellipsis,
                          style: TextStyle(
                            fontSize: 11,
                            color: t.mutedForeground,
                          ),
                        ),
                      ],
                    ),
                  ),
                  const SizedBox(width: 4),
                  Semantics(
                    button: true,
                    label: '更多操作',
                    child: GestureDetector(
                      behavior: HitTestBehavior.opaque,
                      onTap: () {
                        HapticFeedback.selectionClick();
                        unawaited(_openSessionMenu(context, session));
                      },
                      child: SizedBox(
                        width: 28,
                        height: 28,
                        child: Center(
                          child: VerdorIcon(
                            VerdorIconKind.more,
                            size: 15,
                            color: t.mutedForeground,
                          ),
                        ),
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildEmptySessionsView({
    required PaperInkTokens t,
    required bool hasActiveFilters,
  }) {
    return Center(
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 20),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: <Widget>[
            Text(
              hasActiveFilters ? '没有匹配的对话' : '当前电脑还没有对话记录',
              textAlign: TextAlign.center,
              style: TextStyle(
                fontSize: 13,
                fontWeight: FontWeight.w500,
                color: t.mutedForeground,
              ),
            ),
            const SizedBox(height: 10),
            GestureDetector(
              behavior: HitTestBehavior.opaque,
              onTap: () {
                if (hasActiveFilters) {
                  _searchController.clear();
                  setState(() {
                    _kindFilter = _SessionKindFilter.all;
                    _selectedProject = null;
                  });
                } else {
                  widget.onStartWelcome();
                }
              },
              child: Container(
                height: 32,
                padding: const EdgeInsets.symmetric(horizontal: 13),
                decoration: BoxDecoration(
                  color: t.secondary,
                  borderRadius: BorderRadius.circular(MobileRadii.pill),
                ),
                alignment: Alignment.center,
                child: Text(
                  hasActiveFilters ? '清除筛选' : '发起新对话',
                  style: TextStyle(
                    fontSize: 12,
                    fontWeight: FontWeight.w600,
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

  Widget _buildBottomQuickBar(
    BuildContext context,
    PaperInkTokens t,
    double bottomInset,
  ) {
    final isDark = t.brightness == Brightness.dark;
    return Container(
      padding: EdgeInsets.fromLTRB(10, 8, 10, bottomInset + 8),
      decoration: BoxDecoration(
        border: Border(top: BorderSide(color: t.border)),
      ),
      child: Row(
        children: <Widget>[
          Expanded(
            child: _buildQuickNavButton(
              t: t,
              icon: VerdorIconKind.layers,
              label: '项目',
              onTap: () => widget.onOpenSubpage('/projects'),
            ),
          ),
          Expanded(
            child: _buildQuickNavButton(
              t: t,
              icon: VerdorIconKind.pie,
              label: '用量',
              onTap: () => widget.onOpenSubpage('/usage'),
            ),
          ),
          Expanded(
            child: _buildQuickNavButton(
              t: t,
              icon: VerdorIconKind.settings,
              label: '设置',
              onTap: () => widget.onOpenSubpage('/settings'),
            ),
          ),
          const SizedBox(width: 4),
          Semantics(
            button: true,
            label: isDark ? '切换为浅色外观，长按选择配色' : '切换为深色外观，长按选择配色',
            child: GestureDetector(
              key: const ValueKey<String>('sidebar_theme_toggle'),
              behavior: HitTestBehavior.opaque,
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
              child: Container(
                width: 34,
                height: 34,
                alignment: Alignment.center,
                decoration: BoxDecoration(
                  color: t.secondary,
                  borderRadius: BorderRadius.circular(MobileRadii.pill),
                ),
                child: VerdorIcon(
                  isDark ? VerdorIconKind.sun : VerdorIconKind.moon,
                  size: 15,
                  color: t.foreground,
                ),
              ),
            ),
          ),
        ],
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

  Widget _buildQuickNavButton({
    required PaperInkTokens t,
    required VerdorIconKind icon,
    required String label,
    required VoidCallback onTap,
  }) {
    return GestureDetector(
      behavior: HitTestBehavior.opaque,
      onTap: onTap,
      child: Container(
        height: 34,
        alignment: Alignment.center,
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(MobileRadii.ctrl),
        ),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.center,
          mainAxisSize: MainAxisSize.min,
          children: <Widget>[
            VerdorIcon(icon, size: 14, color: t.sidebarForeground),
            const SizedBox(width: 4),
            Text(
              label,
              maxLines: 1,
              overflow: TextOverflow.ellipsis,
              style: TextStyle(
                fontSize: 12,
                fontWeight: FontWeight.w500,
                color: t.sidebarForeground,
              ),
            ),
          ],
        ),
      ),
    );
  }

  Future<void> _openDeviceSwitcher(
    BuildContext context,
    MobileWorkspaceState state,
  ) async {
    if (state.devices.isEmpty) {
      return;
    }
    final t = widget.tokens;
    final currentId = widget.deviceId.isNotEmpty
        ? widget.deviceId
        : state.activeDeviceId;
    final actions = state.devices
        .map((d) {
          final route = d.routeMode == ConnectionRouteMode.directTls
              ? '安全直连'
              : '加密中继';
          final lat =
              d.latencyMs ?? state.deviceSummaries[d.daemonId]?.latencyMs;
          final sub = <String>[
            route,
            d.online ? '在线' : '离线',
            if (lat != null) '${lat}ms',
          ].join(' · ');
          final isServer =
              d.osArch.toLowerCase().contains('linux') ||
              d.displayName.toLowerCase().contains('server');
          return HeadlessMenuAction<String>(
            value: d.daemonId,
            label: d.displayName,
            subtitle: sub,
            icon: isServer ? VerdorIconKind.server : VerdorIconKind.laptop,
            selected: d.daemonId == currentId,
          );
        })
        .toList(growable: false);

    final picked = await showAdaptiveContextMenu<String>(
      context: context,
      tokens: t,
      headerLabel: '切换远端电脑',
      actions: actions,
    );
    if (picked != null && picked.isNotEmpty && mounted) {
      widget.onSwitchDevice(picked);
    }
  }

  Future<void> _openSessionMenu(
    BuildContext context,
    SessionSummary session,
  ) async {
    final t = widget.tokens;
    final notifier = ref.read(mobileWorkspaceProvider.notifier);
    final action = await showAdaptiveContextMenu<_SessionMenuAction>(
      context: context,
      tokens: t,
      headerLabel: session.title,
      actions: <HeadlessMenuAction<_SessionMenuAction>>[
        HeadlessMenuAction<_SessionMenuAction>(
          value: _SessionMenuAction.togglePin,
          label: session.pinned ? '取消置顶' : '置顶对话',
          icon: VerdorIconKind.pin,
        ),
        const HeadlessMenuAction<_SessionMenuAction>(
          value: _SessionMenuAction.rename,
          label: '重命名',
          icon: VerdorIconKind.compose,
        ),
        const HeadlessMenuAction<_SessionMenuAction>(
          value: _SessionMenuAction.viewProjects,
          label: '查看项目',
          icon: VerdorIconKind.layers,
        ),
        const HeadlessMenuAction<_SessionMenuAction>(
          value: _SessionMenuAction.archive,
          label: '归档对话',
          icon: VerdorIconKind.archive,
          destructive: true,
        ),
      ],
    );

    if (action == null || !mounted) {
      return;
    }

    switch (action) {
      case _SessionMenuAction.togglePin:
        unawaited(notifier.toggleSessionPinned(session.sessionId));
      case _SessionMenuAction.rename:
        if (context.mounted) {
          final newTitle = await showHeadlessPopover<String>(
            context: context,
            tokens: widget.tokens,
            centered: true,
            builder: (_) => _RenameSessionPopover(
              tokens: widget.tokens,
              initialTitle: session.title,
            ),
          );
          if (newTitle != null &&
              newTitle.trim().isNotEmpty &&
              newTitle.trim() != session.title) {
            unawaited(notifier.renameSession(session.sessionId, newTitle));
          }
        }
      case _SessionMenuAction.viewProjects:
        widget.onOpenSubpage('/projects');
      case _SessionMenuAction.archive:
        unawaited(notifier.archiveSession(session.sessionId));
    }
  }

  EndpointProfile? _resolveCurrentDevice(MobileWorkspaceState state) {
    for (final d in state.devices) {
      if (d.daemonId == widget.deviceId) {
        return d;
      }
    }
    return state.activeDevice;
  }

  bool _isFreeSession(SessionSummary session) {
    final name = session.projectName.trim();
    return name.isEmpty || name == '自由对话';
  }

  List<String> _extractProjectNames(List<SessionSummary> sessions) {
    final seen = <String>{};
    final result = <String>[];
    for (final s in sessions) {
      if (_isFreeSession(s)) {
        continue;
      }
      final name = s.projectName.trim();
      if (seen.add(name)) {
        result.add(name);
      }
    }
    return result;
  }

  List<SessionSummary> _filterSessions({
    required List<SessionSummary> sessions,
    required _SessionKindFilter kindFilter,
    required String? selectedProject,
    required String query,
  }) {
    final normalizedQuery = query.trim().toLowerCase();
    return sessions
        .where((s) {
          if (kindFilter == _SessionKindFilter.free && !_isFreeSession(s)) {
            return false;
          }
          if (kindFilter == _SessionKindFilter.project && _isFreeSession(s)) {
            return false;
          }
          if (selectedProject != null &&
              kindFilter != _SessionKindFilter.free &&
              s.projectName.trim() != selectedProject) {
            return false;
          }
          if (normalizedQuery.isNotEmpty) {
            final matchesTitle = s.title.toLowerCase().contains(
              normalizedQuery,
            );
            final matchesProject = s.projectName.toLowerCase().contains(
              normalizedQuery,
            );
            final matchesSub = s.subtitle.toLowerCase().contains(
              normalizedQuery,
            );
            if (!matchesTitle && !matchesProject && !matchesSub) {
              return false;
            }
          }
          return true;
        })
        .toList(growable: false);
  }
}

class _RenameSessionPopover extends StatefulWidget {
  const _RenameSessionPopover({
    required this.tokens,
    required this.initialTitle,
  });

  final PaperInkTokens tokens; // 当前双配色四态主题令牌。
  final String initialTitle; // 重命名输入框的初始会话标题。

  @override
  State<_RenameSessionPopover> createState() => _RenameSessionPopoverState();
}

class _RenameSessionPopoverState extends State<_RenameSessionPopover> {
  late final TextEditingController _controller;
  final FocusNode _focusNode = FocusNode();

  @override
  void initState() {
    super.initState();
    _controller = TextEditingController(text: widget.initialTitle);
    WidgetsBinding.instance.addPostFrameCallback((_) {
      if (mounted) {
        _focusNode.requestFocus();
      }
    });
  }

  @override
  void dispose() {
    _controller.dispose();
    _focusNode.dispose();
    super.dispose();
  }

  void _submit() {
    final value = _controller.text.trim();
    if (value.isEmpty) {
      return;
    }
    Navigator.of(context).pop(value);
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
          Text(
            '重命名对话',
            style: TextStyle(
              fontSize: 15,
              fontWeight: FontWeight.w600,
              color: t.foreground,
            ),
          ),
          const SizedBox(height: 10),
          GestureDetector(
            behavior: HitTestBehavior.opaque,
            onTap: _focusNode.requestFocus,
            child: Container(
              height: 40,
              padding: const EdgeInsets.symmetric(horizontal: 11),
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
                    valueListenable: _controller,
                    builder: (_, val, _) {
                      if (val.text.isNotEmpty) {
                        return const SizedBox.shrink();
                      }
                      return Text(
                        '输入新的对话标题',
                        style: TextStyle(
                          fontSize: 13,
                          color: t.mutedForeground,
                        ),
                      );
                    },
                  ),
                  EditableText(
                    controller: _controller,
                    focusNode: _focusNode,
                    maxLines: 1,
                    textInputAction: TextInputAction.done,
                    onSubmitted: (_) => _submit(),
                    style: TextStyle(fontSize: 13.5, color: t.foreground),
                    cursorColor: t.primary,
                    backgroundCursorColor: t.secondary,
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
                  onTap: () => Navigator.of(context).pop(),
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
                  behavior: HitTestBehavior.opaque,
                  onTap: _submit,
                  child: Container(
                    height: 36,
                    alignment: Alignment.center,
                    decoration: BoxDecoration(
                      color: t.primary,
                      borderRadius: BorderRadius.circular(MobileRadii.ctrl),
                    ),
                    child: Text(
                      '保存',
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
