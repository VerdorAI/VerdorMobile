/// 移动端「设置与设备」独立二级页（无框分节、外观预览、安全指纹与原生安全开关）。
///
/// 依据 `design/0018`、`spec/0007`、`spec/0013` 与 `spec/0020`：
/// 采用纸墨轩无框分节工艺，统一承载幽篁中继账号、已配对电脑与 4 组 SHA-256 指纹核对、
/// 三联主题可视化预览、两档动效切换以及生物识别、实况胶囊与锁屏脱敏三项原生体验开关。
library;

import 'dart:async';

import 'package:flutter/services.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:verdor_mobile/core/utils/fingerprint_format.dart';
import 'package:verdor_mobile/domain/workspace/mobile_domain_models.dart';
import 'package:verdor_mobile/features/auth_hub/hub_login_view.dart';
import 'package:verdor_mobile/features/connection/connection_sheets.dart';
import 'package:verdor_mobile/features/state/preferences_state.dart';
import 'package:verdor_mobile/features/workspace_state.dart';
import 'package:verdor_mobile/transport/transport_contracts.dart';
import 'package:verdor_mobile/ui/icons/verdor_icons.dart';
import 'package:verdor_mobile/ui/overlays/headless_popover.dart';
import 'package:verdor_mobile/ui/shell/adaptive_shell.dart';
import 'package:verdor_mobile/ui/theme/paper_ink_tokens.dart';

/// 设置与设备二级页面组件。
///
/// 需位于 [ProviderScope] 祖先树中，直接驱动 [mobileWorkspaceProvider] 与
/// [mobilePreferencesProvider]，严禁包含任何模拟开关或虚假数据。
class SettingsPage extends ConsumerWidget {
  /// 构造设置与设备二级页面。
  const SettingsPage({
    super.key,
    required this.tokens,
    required this.shellStyle,
    required this.onOpenMachine,
  });

  /// 当前纸墨轩主题令牌。
  final PaperInkTokens tokens;

  /// 当前平台壳层策略（用于 [AdaptiveSwitch] 自适应渲染）。
  final AdaptiveShellStyle shellStyle;

  /// 点击「进入此电脑」直达电脑工作区回调。
  final void Function(String deviceId, {String? sessionId}) onOpenMachine;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final t = tokens;
    final wsState = ref.watch(mobileWorkspaceProvider);
    final wsNotifier = ref.read(mobileWorkspaceProvider.notifier);
    final prefs = ref.watch(mobilePreferencesProvider);
    final prefsNotifier = ref.read(mobilePreferencesProvider.notifier);
    final bottomInset = MediaQuery.paddingOf(context).bottom;

    return ListView(
      padding: EdgeInsets.fromLTRB(16, 4, 16, bottomInset + 32),
      children: <Widget>[
        _buildSectionTitle(t, '幽篁中继账号'),
        _buildGroupCard(
          t,
          children: <Widget>[
            _buildHubAccountRow(context, t, wsState, wsNotifier),
            if (wsState.hubSession != null)
              GestureDetector(
                behavior: HitTestBehavior.opaque,
                onTap: wsState.authBusy
                    ? null
                    : () => unawaited(wsNotifier.refreshHubNodes()),
                child: Padding(
                  padding: const EdgeInsets.symmetric(vertical: 11),
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: <Widget>[
                      Text(
                        wsState.authBusy ? '正在同步名下电脑...' : '立即同步名下电脑目录',
                        style: TextStyle(
                          fontSize: 13,
                          fontWeight: FontWeight.w500,
                          color: t.primary,
                        ),
                      ),
                      VerdorIcon(
                        VerdorIconKind.rollback,
                        size: 14.5,
                        color: t.primary,
                      ),
                    ],
                  ),
                ),
              ),
          ],
        ),
        const SizedBox(height: 18),
        _buildSectionTitle(t, '我的电脑与安全指纹'),
        _buildGroupCard(
          t,
          children: <Widget>[
            if (wsState.devices.isEmpty)
              Padding(
                padding: const EdgeInsets.symmetric(vertical: 14),
                child: Text(
                  '尚未添加远端电脑，可登录中继账号自动发现或在下方添加局域网直连电脑。',
                  style: TextStyle(
                    fontSize: 12.5,
                    height: 1.5,
                    color: t.mutedForeground,
                  ),
                ),
              )
            else
              for (final device in wsState.devices)
                _buildDeviceRow(
                  context,
                  t,
                  device: device,
                  isActive: device.daemonId == wsState.activeDeviceId,
                  wsNotifier: wsNotifier,
                ),
            GestureDetector(
              behavior: HitTestBehavior.opaque,
              onTap: () => _openAddDirectDevicePopover(context, wsNotifier),
              child: Padding(
                padding: const EdgeInsets.symmetric(vertical: 12),
                child: Row(
                  children: <Widget>[
                    VerdorIcon(VerdorIconKind.plus, size: 16, color: t.primary),
                    const SizedBox(width: 9),
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: <Widget>[
                          Text(
                            '添加直连电脑',
                            style: TextStyle(
                              fontSize: 13.5,
                              fontWeight: FontWeight.w600,
                              color: t.primary,
                            ),
                          ),
                          const SizedBox(height: 1),
                          Text(
                            '填写局域网地址与 SHA-256 证书指纹建立加密直连',
                            style: TextStyle(
                              fontSize: 11.5,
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
        const SizedBox(height: 18),
        _buildSectionTitle(t, '外观与动效'),
        _buildGroupCard(
          t,
          children: <Widget>[
            Padding(
              padding: const EdgeInsets.symmetric(vertical: 12),
              child: _buildThemePreviewGrid(t, prefs, prefsNotifier),
            ),
            Padding(
              padding: const EdgeInsets.symmetric(vertical: 12),
              child: _buildMotionSelectorRow(t, prefs, prefsNotifier),
            ),
          ],
        ),
        const SizedBox(height: 18),
        _buildSectionTitle(t, '安全与系统体验'),
        _buildGroupCard(
          t,
          children: <Widget>[
            _buildSwitchRow(
              t,
              title: '高危操作生物识别确认',
              subtitle: '在执行敏感命令或推送修改前调起系统生物识别验证',
              value: prefs.biometricRequiredForHighRisk,
              onChanged: (v) {
                unawaited(prefsNotifier.setBiometricRequired(v));
                unawaited(wsNotifier.setBiometricRequired(v));
              },
            ),
            _buildSwitchRow(
              t,
              title: '实时进度胶囊与系统实况',
              subtitle: '后台运行任务或有待审批操作时在顶部持续展示进度',
              value: prefs.liveCapsuleEnabled,
              onChanged: (v) {
                unawaited(prefsNotifier.setLiveCapsuleEnabled(v));
                unawaited(wsNotifier.syncLiveActivity(enabled: v));
              },
            ),
            _buildSwitchRow(
              t,
              title: '锁屏通知内容脱敏',
              subtitle: '锁屏与悬浮胶囊仅提示待处理数量，隐藏具体命令与代码路径',
              value: prefs.privacyLockScreenEnabled,
              onChanged: (v) {
                unawaited(prefsNotifier.setPrivacyLockScreenEnabled(v));
              },
            ),
          ],
        ),
      ],
    );
  }

  // ==============================
  // 私有分节与设备指纹辅助构建
  // ==============================

  Widget _buildSectionTitle(PaperInkTokens t, String title) {
    return Padding(
      padding: const EdgeInsets.fromLTRB(4, 0, 4, 8),
      child: Text(
        title,
        style: TextStyle(
          fontSize: 12.5,
          fontWeight: FontWeight.w600,
          color: t.mutedForeground,
        ),
      ),
    );
  }

  Widget _buildGroupCard(PaperInkTokens t, {required List<Widget> children}) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 2),
      decoration: BoxDecoration(
        color: t.card,
        borderRadius: BorderRadius.circular(MobileRadii.card),
        border: Border.all(color: t.border),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: List<Widget>.generate(children.length, (index) {
          return Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: <Widget>[
              if (index > 0) Container(height: 1, color: t.borderSubtle),
              children[index],
            ],
          );
        }),
      ),
    );
  }

  Widget _buildHubAccountRow(
    BuildContext context,
    PaperInkTokens t,
    MobileWorkspaceState wsState,
    MobileWorkspaceNotifier wsNotifier,
  ) {
    final session = wsState.hubSession;
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 12),
      child: Row(
        children: <Widget>[
          const VerdorBrandBadge(kind: 'verdor', size: 30),
          const SizedBox(width: 11),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: <Widget>[
                Text(
                  session != null
                      ? (session.username.isNotEmpty
                            ? session.username
                            : '已登录中继账号')
                      : '尚未登录幽篁中继',
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                  style: TextStyle(
                    fontSize: 14,
                    fontWeight: FontWeight.w600,
                    color: t.foreground,
                  ),
                ),
                const SizedBox(height: 2),
                Text(
                  session != null
                      ? session.hubUrl
                      : '登录后可跨网络自动发现名下电脑并建立端到端加密隧道',
                  maxLines: 2,
                  overflow: TextOverflow.ellipsis,
                  style: TextStyle(fontSize: 11.5, color: t.mutedForeground),
                ),
              ],
            ),
          ),
          const SizedBox(width: 10),
          if (session != null)
            GestureDetector(
              behavior: HitTestBehavior.opaque,
              onTap: () => unawaited(wsNotifier.logoutHub()),
              child: Container(
                height: 32,
                padding: const EdgeInsets.symmetric(horizontal: 12),
                alignment: Alignment.center,
                decoration: BoxDecoration(
                  color: t.destructiveSoft,
                  borderRadius: BorderRadius.circular(MobileRadii.pill),
                ),
                child: Text(
                  '退出登录',
                  style: TextStyle(
                    fontSize: 12,
                    fontWeight: FontWeight.w600,
                    color: t.destructive,
                  ),
                ),
              ),
            )
          else
            GestureDetector(
              behavior: HitTestBehavior.opaque,
              onTap: () => _openHubLoginPopover(context),
              child: Container(
                height: 32,
                padding: const EdgeInsets.symmetric(horizontal: 12),
                alignment: Alignment.center,
                decoration: BoxDecoration(
                  color: t.primary,
                  borderRadius: BorderRadius.circular(MobileRadii.pill),
                ),
                child: Text(
                  '前往登录',
                  style: TextStyle(
                    fontSize: 12,
                    fontWeight: FontWeight.w600,
                    color: t.primaryForeground,
                  ),
                ),
              ),
            ),
        ],
      ),
    );
  }

  Widget _buildDeviceRow(
    BuildContext context,
    PaperInkTokens t, {
    required EndpointProfile device,
    required bool isActive,
    required MobileWorkspaceNotifier wsNotifier,
  }) {
    final routeLabel = device.routeMode == ConnectionRouteMode.directTls
        ? '安全直连'
        : '加密中继';
    final statusLabel = device.online ? '在线' : '离线';
    final fpPreview = _shortFingerprintLabel(device.pinnedFingerprintHex);

    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 12),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: <Widget>[
          GestureDetector(
            behavior: HitTestBehavior.opaque,
            onTap: () => _openFingerprintInspector(
              context,
              device: device,
              wsNotifier: wsNotifier,
            ),
            child: Row(
              children: <Widget>[
                Container(
                  width: 8,
                  height: 8,
                  decoration: BoxDecoration(
                    color: device.online ? t.primary : t.mutedForeground,
                    shape: BoxShape.circle,
                  ),
                ),
                const SizedBox(width: 10),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: <Widget>[
                      Row(
                        children: <Widget>[
                          Flexible(
                            child: Text(
                              device.displayName,
                              maxLines: 1,
                              overflow: TextOverflow.ellipsis,
                              style: TextStyle(
                                fontSize: 13.5,
                                fontWeight: FontWeight.w600,
                                color: t.foreground,
                              ),
                            ),
                          ),
                          if (isActive) ...<Widget>[
                            const SizedBox(width: 6),
                            Container(
                              padding: const EdgeInsets.symmetric(
                                horizontal: 6,
                                vertical: 2,
                              ),
                              decoration: BoxDecoration(
                                color: t.primarySoft,
                                borderRadius: BorderRadius.circular(
                                  MobileRadii.micro,
                                ),
                              ),
                              child: Text(
                                '当前',
                                style: TextStyle(
                                  fontSize: 10,
                                  fontWeight: FontWeight.w600,
                                  color: t.primary,
                                ),
                              ),
                            ),
                          ],
                        ],
                      ),
                      const SizedBox(height: 2),
                      Text(
                        '$routeLabel · $statusLabel'
                        '${device.latencyMs != null ? ' · ${device.latencyMs}ms' : ''}'
                        '${fpPreview.isNotEmpty ? ' · $fpPreview' : ''}',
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
                const SizedBox(width: 8),
                Container(
                  padding: const EdgeInsets.symmetric(
                    horizontal: 8,
                    vertical: 4,
                  ),
                  decoration: BoxDecoration(
                    color: t.primarySoft,
                    borderRadius: BorderRadius.circular(MobileRadii.micro),
                  ),
                  child: Row(
                    mainAxisSize: MainAxisSize.min,
                    children: <Widget>[
                      VerdorIcon(
                        VerdorIconKind.shield,
                        size: 12,
                        color: t.primary,
                      ),
                      const SizedBox(width: 4),
                      Text(
                        '安全指纹',
                        style: TextStyle(
                          fontSize: 11,
                          fontWeight: FontWeight.w600,
                          color: t.primary,
                        ),
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),
          const SizedBox(height: 9),
          Row(
            children: <Widget>[
              Expanded(
                child: GestureDetector(
                  behavior: HitTestBehavior.opaque,
                  onTap: () => onOpenMachine(device.daemonId),
                  child: Container(
                    height: 32,
                    alignment: Alignment.center,
                    decoration: BoxDecoration(
                      color: t.secondary,
                      borderRadius: BorderRadius.circular(MobileRadii.ctrl),
                    ),
                    child: Text(
                      '进入此电脑',
                      style: TextStyle(
                        fontSize: 12,
                        fontWeight: FontWeight.w600,
                        color: t.foreground,
                      ),
                    ),
                  ),
                ),
              ),
              if (device.routeMode ==
                  ConnectionRouteMode.directTls) ...<Widget>[
                const SizedBox(width: 8),
                GestureDetector(
                  behavior: HitTestBehavior.opaque,
                  onTap: () =>
                      unawaited(wsNotifier.removeDirectDevice(device.daemonId)),
                  child: Container(
                    height: 32,
                    padding: const EdgeInsets.symmetric(horizontal: 14),
                    alignment: Alignment.center,
                    decoration: BoxDecoration(
                      color: t.destructiveSoft,
                      borderRadius: BorderRadius.circular(MobileRadii.ctrl),
                    ),
                    child: Text(
                      '移除',
                      style: TextStyle(
                        fontSize: 12,
                        fontWeight: FontWeight.w600,
                        color: t.destructive,
                      ),
                    ),
                  ),
                ),
              ],
            ],
          ),
        ],
      ),
    );
  }

  Widget _buildThemePreviewGrid(
    PaperInkTokens t,
    MobilePreferencesState prefs,
    MobilePreferencesNotifier prefsNotifier,
  ) {
    const items = <(ThemePreference, String)>[
      (ThemePreference.light, '日和浅色'),
      (ThemePreference.dark, '墨竹暗色'),
      (ThemePreference.system, '跟随系统'),
    ];
    return Row(
      children: List<Widget>.generate(items.length, (index) {
        final (pref, label) = items[index];
        final active = prefs.themePreference == pref;
        return Expanded(
          child: Padding(
            padding: EdgeInsets.only(right: index == items.length - 1 ? 0 : 8),
            child: GestureDetector(
              behavior: HitTestBehavior.opaque,
              onTap: () => unawaited(prefsNotifier.setThemePreference(pref)),
              child: Container(
                padding: const EdgeInsets.all(7),
                decoration: BoxDecoration(
                  color: active ? t.primarySoft : t.sidebar,
                  borderRadius: BorderRadius.circular(MobileRadii.ctrl),
                  border: Border.all(
                    color: active ? t.primary : t.border,
                    width: active ? 1.5 : 1,
                  ),
                ),
                child: Column(
                  children: <Widget>[
                    _buildThemeSwatch(pref),
                    const SizedBox(height: 6),
                    Text(
                      label,
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                      style: TextStyle(
                        fontSize: 11.5,
                        fontWeight: active ? FontWeight.w600 : FontWeight.w500,
                        color: active ? t.primary : t.foreground,
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ),
        );
      }),
    );
  }

  Widget _buildThemeSwatch(ThemePreference pref) {
    if (pref == ThemePreference.system) {
      return ClipRRect(
        borderRadius: BorderRadius.circular(8),
        child: Container(
          height: 38,
          decoration: BoxDecoration(
            border: Border.all(color: const Color(0x2E808080)),
            borderRadius: BorderRadius.circular(8),
          ),
          child: const Row(
            children: <Widget>[
              Expanded(child: ColoredBox(color: Color(0xFFFAF9F5))),
              Expanded(child: ColoredBox(color: Color(0xFF141518))),
            ],
          ),
        ),
      );
    }

    final isDark = pref == ThemePreference.dark;
    final bg = isDark ? const Color(0xFF141518) : const Color(0xFFFAF9F5);
    final card = isDark ? const Color(0xFF1B1D21) : const Color(0xFFFFFFFF);
    final accent = isDark ? const Color(0xFF4A9976) : const Color(0xFF1E4D3B);
    final line = isDark ? const Color(0xFF2A2D34) : const Color(0xFFE4E1D8);

    return Container(
      height: 38,
      padding: const EdgeInsets.all(6),
      decoration: BoxDecoration(
        color: bg,
        borderRadius: BorderRadius.circular(8),
        border: Border.all(color: line),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: <Widget>[
          Row(
            children: <Widget>[
              Container(
                width: 6,
                height: 6,
                decoration: BoxDecoration(
                  color: accent,
                  shape: BoxShape.circle,
                ),
              ),
              const SizedBox(width: 4),
              Expanded(
                child: Container(
                  height: 4,
                  decoration: BoxDecoration(
                    color: line,
                    borderRadius: BorderRadius.circular(2),
                  ),
                ),
              ),
            ],
          ),
          Container(
            height: 11,
            decoration: BoxDecoration(
              color: card,
              borderRadius: BorderRadius.circular(4),
              border: Border.all(color: line),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildMotionSelectorRow(
    PaperInkTokens t,
    MobilePreferencesState prefs,
    MobilePreferencesNotifier prefsNotifier,
  ) {
    const options = <(MotionPreference, String)>[
      (MotionPreference.standard, '标准灵动'),
      (MotionPreference.reduced, '精简克制'),
    ];
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: <Widget>[
        Text(
          '界面过渡动效',
          style: TextStyle(
            fontSize: 13.5,
            fontWeight: FontWeight.w500,
            color: t.foreground,
          ),
        ),
        const SizedBox(height: 2),
        Text(
          prefs.motionPreference == MotionPreference.standard
              ? '保留平滑弹簧手感与手势视差反馈'
              : '缩短过渡时长并降低动态幅度，减少视觉干扰',
          style: TextStyle(fontSize: 11.5, color: t.mutedForeground),
        ),
        const SizedBox(height: 9),
        Container(
          padding: const EdgeInsets.all(3),
          decoration: BoxDecoration(
            color: t.segTrack,
            borderRadius: BorderRadius.circular(MobileRadii.ctrl),
          ),
          child: Row(
            children: options
                .map((entry) {
                  final (pref, label) = entry;
                  final active = prefs.motionPreference == pref;
                  return Expanded(
                    child: GestureDetector(
                      behavior: HitTestBehavior.opaque,
                      onTap: () =>
                          unawaited(prefsNotifier.setMotionPreference(pref)),
                      child: Container(
                        height: 30,
                        alignment: Alignment.center,
                        decoration: BoxDecoration(
                          color: active ? t.segThumb : const Color(0x00000000),
                          borderRadius: BorderRadius.circular(
                            MobileRadii.ctrl - 2,
                          ),
                        ),
                        child: Text(
                          label,
                          style: TextStyle(
                            fontSize: 12,
                            fontWeight: active
                                ? FontWeight.w600
                                : FontWeight.w500,
                            color: active ? t.foreground : t.mutedForeground,
                          ),
                        ),
                      ),
                    ),
                  );
                })
                .toList(growable: false),
          ),
        ),
      ],
    );
  }

  Widget _buildSwitchRow(
    PaperInkTokens t, {
    required String title,
    required String subtitle,
    required bool value,
    required ValueChanged<bool> onChanged,
  }) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 12),
      child: Row(
        children: <Widget>[
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: <Widget>[
                Text(
                  title,
                  style: TextStyle(
                    fontSize: 13.5,
                    fontWeight: FontWeight.w500,
                    color: t.foreground,
                  ),
                ),
                const SizedBox(height: 2),
                Text(
                  subtitle,
                  style: TextStyle(
                    fontSize: 11.5,
                    height: 1.45,
                    color: t.mutedForeground,
                  ),
                ),
              ],
            ),
          ),
          const SizedBox(width: 12),
          AdaptiveSwitch(
            tokens: t,
            style: shellStyle,
            value: value,
            onChanged: onChanged,
          ),
        ],
      ),
    );
  }

  void _openHubLoginPopover(BuildContext context) {
    unawaited(
      showHeadlessPopover<void>(
        context: context,
        tokens: tokens,
        builder: (_) => HubLoginView(tokens: tokens, isModal: true),
      ),
    );
  }

  void _openAddDirectDevicePopover(
    BuildContext context,
    MobileWorkspaceNotifier wsNotifier,
  ) {
    unawaited(
      showHeadlessPopover<void>(
        context: context,
        tokens: tokens,
        builder: (_) =>
            PairDeviceSheet(tokens: tokens, onSubmit: wsNotifier.addDevice),
      ),
    );
  }

  void _openFingerprintInspector(
    BuildContext context, {
    required EndpointProfile device,
    required MobileWorkspaceNotifier wsNotifier,
  }) {
    final groups = _formatFingerprintGroups(device.pinnedFingerprintHex);
    final routeLabel = device.routeMode == ConnectionRouteMode.directTls
        ? 'TLS 安全直连'
        : '零知识加密中继';

    unawaited(
      showHeadlessPopover<void>(
        context: context,
        tokens: tokens,
        builder: (popCtx) => _FingerprintInspectorBody(
          tokens: tokens,
          device: device,
          routeLabel: routeLabel,
          groups: groups,
          onEnterMachine: () {
            Navigator.of(popCtx).pop();
            onOpenMachine(device.daemonId);
          },
          onRemoveDirect: device.routeMode == ConnectionRouteMode.directTls
              ? () {
                  Navigator.of(popCtx).pop();
                  unawaited(wsNotifier.removeDirectDevice(device.daemonId));
                }
              : null,
        ),
      ),
    );
  }

  List<String> _formatFingerprintGroups(String rawFingerprint) {
    final cleanHex = rawFingerprint
        .replaceAll(RegExp(r'[^0-9a-fA-F]'), '')
        .toUpperCase();
    if (cleanHex.isEmpty) {
      return const <String>[];
    }
    if (cleanHex.length.isEven) {
      final bytes = <int>[];
      for (var i = 0; i < cleanHex.length; i += 2) {
        bytes.add(int.parse(cleanHex.substring(i, i + 2), radix: 16));
      }
      return formatFingerprint(bytes, groupSize: 4).toUpperCase().split('-');
    }
    final groups = <String>[];
    for (var i = 0; i < cleanHex.length; i += 4) {
      final end = i + 4 <= cleanHex.length ? i + 4 : cleanHex.length;
      groups.add(cleanHex.substring(i, end));
    }
    return groups;
  }

  String _shortFingerprintLabel(String rawFingerprint) {
    final groups = _formatFingerprintGroups(rawFingerprint);
    if (groups.isEmpty) {
      return '';
    }
    return groups.take(4).join(' · ');
  }
}

class _FingerprintInspectorBody extends StatefulWidget {
  const _FingerprintInspectorBody({
    required this.tokens,
    required this.device,
    required this.routeLabel,
    required this.groups,
    required this.onEnterMachine,
    this.onRemoveDirect,
  });

  final PaperInkTokens tokens;
  final EndpointProfile device;
  final String routeLabel;
  final List<String> groups;
  final VoidCallback onEnterMachine;
  final VoidCallback? onRemoveDirect;

  @override
  State<_FingerprintInspectorBody> createState() =>
      _FingerprintInspectorBodyState();
}

class _FingerprintInspectorBodyState extends State<_FingerprintInspectorBody> {
  bool _copied = false;

  Future<void> _copyFingerprint() async {
    final text = widget.groups.isNotEmpty
        ? widget.groups.join('-')
        : widget.device.pinnedFingerprintHex;
    if (text.isEmpty) {
      return;
    }
    await Clipboard.setData(ClipboardData(text: text));
    if (!mounted) {
      return;
    }
    setState(() => _copied = true);
  }

  @override
  Widget build(BuildContext context) {
    final t = widget.tokens;
    final topFour = widget.groups.take(4).toList(growable: false);
    final hasMore = widget.groups.length > 4;

    return Padding(
      padding: const EdgeInsets.all(6),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: <Widget>[
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: <Widget>[
              Row(
                children: <Widget>[
                  VerdorIcon(VerdorIconKind.shield, size: 16, color: t.primary),
                  const SizedBox(width: 7),
                  Text(
                    '核对端到端安全指纹',
                    style: TextStyle(
                      fontSize: 15,
                      fontWeight: FontWeight.w600,
                      color: t.foreground,
                    ),
                  ),
                ],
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
          const SizedBox(height: 8),
          Text(
            widget.device.displayName,
            style: TextStyle(
              fontSize: 14,
              fontWeight: FontWeight.w600,
              color: t.foreground,
            ),
          ),
          const SizedBox(height: 2),
          Text(
            '${widget.routeLabel} · ${widget.device.online ? '在线' : '离线'} · ${widget.device.endpoint}',
            style: TextStyle(fontSize: 12, color: t.mutedForeground),
          ),
          const SizedBox(height: 12),
          if (topFour.isEmpty)
            Container(
              padding: const EdgeInsets.all(12),
              decoration: BoxDecoration(
                color: t.sidebar,
                borderRadius: BorderRadius.circular(MobileRadii.ctrl),
              ),
              child: Text(
                '首次握手建连后将自动记录并锁定该电脑的 SHA-256 安全指纹。',
                style: TextStyle(
                  fontSize: 12,
                  height: 1.5,
                  color: t.mutedForeground,
                ),
              ),
            )
          else ...<Widget>[
            Text(
              '前 4 组 SHA-256 指纹核对码',
              style: TextStyle(
                fontSize: 11.5,
                fontWeight: FontWeight.w500,
                color: t.mutedForeground,
              ),
            ),
            const SizedBox(height: 7),
            Row(
              children: List<Widget>.generate(topFour.length, (index) {
                return Expanded(
                  child: Container(
                    margin: EdgeInsets.only(
                      right: index == topFour.length - 1 ? 0 : 6,
                    ),
                    padding: const EdgeInsets.symmetric(vertical: 10),
                    alignment: Alignment.center,
                    decoration: BoxDecoration(
                      color: t.sidebar,
                      borderRadius: BorderRadius.circular(MobileRadii.ctrl),
                      border: Border.all(color: t.border),
                    ),
                    child: Text(
                      topFour[index],
                      style: TextStyle(
                        fontSize: 14,
                        fontFamily: 'monospace',
                        fontWeight: FontWeight.w700,
                        letterSpacing: 0.8,
                        color: t.primary,
                      ),
                    ),
                  ),
                );
              }),
            ),
            if (hasMore) ...<Widget>[
              const SizedBox(height: 8),
              Container(
                padding: const EdgeInsets.all(10),
                decoration: BoxDecoration(
                  color: t.sidebar,
                  borderRadius: BorderRadius.circular(MobileRadii.ctrl),
                ),
                child: Text(
                  widget.groups.join(' · '),
                  style: TextStyle(
                    fontSize: 11,
                    height: 1.55,
                    fontFamily: 'monospace',
                    color: t.sidebarForeground,
                  ),
                ),
              ),
            ],
            const SizedBox(height: 8),
            Align(
              alignment: Alignment.centerRight,
              child: GestureDetector(
                behavior: HitTestBehavior.opaque,
                onTap: () => unawaited(_copyFingerprint()),
                child: Padding(
                  padding: const EdgeInsets.symmetric(vertical: 4),
                  child: Row(
                    mainAxisSize: MainAxisSize.min,
                    children: <Widget>[
                      VerdorIcon(
                        _copied ? VerdorIconKind.check : VerdorIconKind.copy,
                        size: 13.5,
                        color: t.primary,
                      ),
                      const SizedBox(width: 4),
                      Text(
                        _copied ? '已复制完整指纹' : '复制完整指纹',
                        style: TextStyle(
                          fontSize: 12,
                          fontWeight: FontWeight.w600,
                          color: t.primary,
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            ),
          ],
          const SizedBox(height: 12),
          Row(
            children: <Widget>[
              if (widget.onRemoveDirect != null) ...<Widget>[
                Expanded(
                  child: GestureDetector(
                    behavior: HitTestBehavior.opaque,
                    onTap: widget.onRemoveDirect,
                    child: Container(
                      height: 38,
                      alignment: Alignment.center,
                      decoration: BoxDecoration(
                        color: t.destructiveSoft,
                        borderRadius: BorderRadius.circular(MobileRadii.ctrl),
                      ),
                      child: Text(
                        '移除',
                        style: TextStyle(
                          fontSize: 13,
                          fontWeight: FontWeight.w600,
                          color: t.destructive,
                        ),
                      ),
                    ),
                  ),
                ),
                const SizedBox(width: 8),
              ],
              Expanded(
                flex: 2,
                child: GestureDetector(
                  behavior: HitTestBehavior.opaque,
                  onTap: widget.onEnterMachine,
                  child: Container(
                    height: 38,
                    alignment: Alignment.center,
                    decoration: BoxDecoration(
                      color: t.primary,
                      borderRadius: BorderRadius.circular(MobileRadii.ctrl),
                    ),
                    child: Text(
                      '进入此电脑',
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
