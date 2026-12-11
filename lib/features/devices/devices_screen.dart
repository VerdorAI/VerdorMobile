/// 首页 Tab 3「设备」视图：真实 `VerdorHub` OAuth2 账号卡、电脑列表与原生安全偏好。
library;

import 'package:flutter/widgets.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:verdor_mobile/features/auth_hub/hub_login_view.dart';
import 'package:verdor_mobile/features/connection/connection_sheets.dart';
import 'package:verdor_mobile/features/workspace_state.dart';
import 'package:verdor_mobile/transport/transport_contracts.dart';
import 'package:verdor_mobile/ui/shell/adaptive_shell.dart';
import 'package:verdor_mobile/ui/theme/native_tokens.dart';

/// 首页「设备」标签页内容。
class DevicesScreen extends ConsumerWidget {
  /// 构造设备与偏好页。
  const DevicesScreen({
    super.key,
    required this.tokens,
    required this.shellStyle,
  });

  /// 当前主题令牌。
  final NativeTokens tokens;

  /// 当前壳层范式（用于渲染原生开关）。
  final AdaptiveShellStyle shellStyle;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final t = tokens;
    final state = ref.watch(mobileWorkspaceProvider);
    final notifier = ref.read(mobileWorkspaceProvider.notifier);

    return ListView(
      padding: EdgeInsets.fromLTRB(
        18,
        MediaQuery.paddingOf(context).top + 14,
        18,
        112,
      ),
      children: <Widget>[
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: <Widget>[
            Text(
              '设备',
              style: TextStyle(
                fontSize: 22,
                fontWeight: FontWeight.w700,
                color: t.textPrimary,
              ),
            ),
            GestureDetector(
              onTap: () => showAdaptiveWorkspaceSheet(
                context: context,
                tokens: t,
                builder: (_) => PairDeviceSheet(
                  tokens: t,
                  onSubmit: notifier.addDevice,
                ),
              ),
              child: Container(
                padding: const EdgeInsets.symmetric(
                  horizontal: 12,
                  vertical: 7,
                ),
                decoration: BoxDecoration(
                  color: t.surface,
                  borderRadius: BorderRadius.circular(999),
                ),
                child: Text(
                  '+ 局域网直连',
                  style: TextStyle(
                    fontSize: 12.5,
                    fontWeight: FontWeight.w600,
                    color: t.textPrimary,
                  ),
                ),
              ),
            ),
          ],
        ),
        const SizedBox(height: 16),

        Text(
          '幽篁中继账号（OAuth2）',
          style: TextStyle(
            fontSize: 12,
            fontWeight: FontWeight.w600,
            color: t.textTertiary,
          ),
        ),
        const SizedBox(height: 10),
        _buildHubAccountCard(context, t, state, notifier),

        const SizedBox(height: 18),
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: <Widget>[
            Text(
              '我的电脑',
              style: TextStyle(
                fontSize: 12,
                fontWeight: FontWeight.w600,
                color: t.textTertiary,
              ),
            ),
            if (state.hubSession != null)
              GestureDetector(
                onTap: state.authBusy ? null : () => notifier.refreshHubNodes(),
                child: Text(
                  state.authBusy ? '正在同步...' : '刷新列表',
                  style: TextStyle(
                    fontSize: 12,
                    fontWeight: FontWeight.w600,
                    color: t.accentText,
                  ),
                ),
              ),
          ],
        ),
        const SizedBox(height: 10),
        if (state.devices.isEmpty)
          Container(
            padding: const EdgeInsets.all(15),
            decoration: BoxDecoration(
              color: t.surface,
              borderRadius: BorderRadius.circular(18),
            ),
            child: Text(
              state.hubSession == null
                  ? '请先登录幽篁中继账号，或点击右上角「+ 局域网直连」配对本地电脑。'
                  : '当前账号下还没有已登记的电脑节点，请先在电脑桌面端完成中继绑定。',
              style: TextStyle(fontSize: 13, height: 1.5, color: t.textSecondary),
            ),
          )
        else
          ...state.devices.map((dev) {
            final isSelected = dev.daemonId == state.activeDeviceId;
            final isConnected =
                isSelected &&
                state.connectionStatus == DeviceConnectionStatus.connected;
            final isConnecting =
                isSelected &&
                state.connectionStatus == DeviceConnectionStatus.connecting;
            final routeLabel = dev.routeMode == ConnectionRouteMode.directTls
                ? '安全直连'
                : '加密中继';
            final statusText = isConnected
                ? '已连接'
                : (isConnecting
                      ? '连接中...'
                      : (dev.online ? '在线（点此连接）' : '离线'));
            final dotColor = isConnected
                ? t.accent
                : (isConnecting
                      ? t.amber
                      : (dev.online ? t.accent : t.textTertiary));

            return GestureDetector(
              onTap: () => notifier.connectToDevice(dev.daemonId),
              child: Container(
                margin: const EdgeInsets.only(bottom: 10),
                padding: const EdgeInsets.all(15),
                decoration: BoxDecoration(
                  color: isSelected ? t.surface : t.canvas,
                  borderRadius: BorderRadius.circular(18),
                  border: isSelected ? null : Border.all(color: t.hairline),
                ),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: <Widget>[
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: <Widget>[
                          Row(
                            children: <Widget>[
                              Container(
                                width: 7.5,
                                height: 7.5,
                                decoration: BoxDecoration(
                                  color: dotColor,
                                  shape: BoxShape.circle,
                                ),
                              ),
                              const SizedBox(width: 7),
                              Text(
                                dev.displayName,
                                style: TextStyle(
                                  fontSize: 15,
                                  fontWeight: FontWeight.w600,
                                  color: t.textPrimary,
                                ),
                              ),
                            ],
                          ),
                          const SizedBox(height: 3),
                          Text(
                            '$routeLabel · $statusText'
                            '${dev.latencyMs != null ? ' · ${dev.latencyMs}ms' : ''}'
                            '${dev.osArch.isNotEmpty ? ' · ${dev.osArch}' : ''}',
                            style: TextStyle(
                              fontSize: 12.5,
                              color: t.textSecondary,
                            ),
                          ),
                          if (dev.pinnedFingerprintHex.isNotEmpty) ...<Widget>[
                            const SizedBox(height: 4),
                            Text(
                              '安全指纹 ${dev.pinnedFingerprintHex}',
                              style: TextStyle(
                                fontSize: 11,
                                fontFamily: 'monospace',
                                color: t.textTertiary,
                              ),
                            ),
                          ],
                        ],
                      ),
                    ),
                    if (isConnected)
                      Text(
                        '✓',
                        style: TextStyle(
                          fontSize: 16,
                          fontWeight: FontWeight.w700,
                          color: t.accent,
                        ),
                      )
                    else if (dev.routeMode == ConnectionRouteMode.directTls)
                      GestureDetector(
                        onTap: () => notifier.removeDirectDevice(dev.daemonId),
                        child: Text(
                          '移除',
                          style: TextStyle(fontSize: 12, color: t.danger),
                        ),
                      ),
                  ],
                ),
              ),
            );
          }),

        const SizedBox(height: 14),
        Text(
          '安全与原生体验',
          style: TextStyle(
            fontSize: 12,
            fontWeight: FontWeight.w600,
            color: t.textTertiary,
          ),
        ),
        const SizedBox(height: 10),
        Container(
          decoration: BoxDecoration(
            color: t.surface,
            borderRadius: BorderRadius.circular(18),
          ),
          child: Column(
            children: <Widget>[
              Padding(
                padding: const EdgeInsets.symmetric(
                  horizontal: 15,
                  vertical: 10,
                ),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: <Widget>[
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: <Widget>[
                          Text(
                            '高危审批需面容 / 指纹确认',
                            style: TextStyle(
                              fontSize: 14,
                              fontWeight: FontWeight.w500,
                              color: t.textPrimary,
                            ),
                          ),
                          Text(
                            '调用系统安全认证',
                            style: TextStyle(
                              fontSize: 12,
                              color: t.textSecondary,
                            ),
                          ),
                        ],
                      ),
                    ),
                    AdaptiveSwitch(
                      tokens: t,
                      style: shellStyle,
                      value: state.biometricRequiredForHighRisk,
                      onChanged: (v) => notifier.setBiometricRequired(v),
                    ),
                  ],
                ),
              ),
              Container(height: 1, color: t.hairline),
              Padding(
                padding: const EdgeInsets.symmetric(
                  horizontal: 15,
                  vertical: 10,
                ),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: <Widget>[
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: <Widget>[
                          Text(
                            '外观跟随系统深浅色',
                            style: TextStyle(
                              fontSize: 14,
                              fontWeight: FontWeight.w500,
                              color: t.textPrimary,
                            ),
                          ),
                          Text(
                            '自动贴合手机原生主题',
                            style: TextStyle(
                              fontSize: 12,
                              color: t.textSecondary,
                            ),
                          ),
                        ],
                      ),
                    ),
                    AdaptiveSwitch(
                      tokens: t,
                      style: shellStyle,
                      value: state.followSystemTheme,
                      onChanged: (v) => notifier.setFollowSystemTheme(v),
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
      ],
    );
  }

  Widget _buildHubAccountCard(
    BuildContext context,
    NativeTokens t,
    MobileWorkspaceState state,
    MobileWorkspaceNotifier notifier,
  ) {
    final session = state.hubSession;
    if (session == null) {
      return Container(
        padding: const EdgeInsets.all(15),
        decoration: BoxDecoration(
          color: t.surface,
          borderRadius: BorderRadius.circular(18),
        ),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: <Widget>[
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: <Widget>[
                  Text(
                    '尚未登录幽篁中继',
                    style: TextStyle(
                      fontSize: 14.5,
                      fontWeight: FontWeight.w600,
                      color: t.textPrimary,
                    ),
                  ),
                  const SizedBox(height: 3),
                  Text(
                    '通过 OAuth2 授权后即可访问名下所有远端电脑',
                    style: TextStyle(fontSize: 12, color: t.textSecondary),
                  ),
                ],
              ),
            ),
            const SizedBox(width: 10),
            GestureDetector(
              onTap: () => showAdaptiveWorkspaceSheet(
                context: context,
                tokens: t,
                builder: (_) => HubLoginView(tokens: t, isModal: true),
              ),
              child: Container(
                padding: const EdgeInsets.symmetric(
                  horizontal: 14,
                  vertical: 8,
                ),
                decoration: BoxDecoration(
                  color: t.primaryActionBg,
                  borderRadius: BorderRadius.circular(999),
                ),
                child: Text(
                  'OAuth2 登录',
                  style: TextStyle(
                    fontSize: 12.5,
                    fontWeight: FontWeight.w600,
                    color: t.primaryActionFg,
                  ),
                ),
              ),
            ),
          ],
        ),
      );
    }

    return Container(
      padding: const EdgeInsets.all(15),
      decoration: BoxDecoration(
        color: t.surface,
        borderRadius: BorderRadius.circular(18),
      ),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: <Widget>[
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: <Widget>[
                Text(
                  session.username.isNotEmpty ? session.username : '已授权用户',
                  style: TextStyle(
                    fontSize: 15,
                    fontWeight: FontWeight.w600,
                    color: t.textPrimary,
                  ),
                ),
                const SizedBox(height: 3),
                Text(
                  session.hubUrl,
                  overflow: TextOverflow.ellipsis,
                  style: TextStyle(fontSize: 12, color: t.textSecondary),
                ),
              ],
            ),
          ),
          GestureDetector(
            onTap: notifier.logoutHub,
            child: Container(
              padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 7),
              decoration: BoxDecoration(
                color: t.canvas,
                borderRadius: BorderRadius.circular(999),
              ),
              child: Text(
                '退出登录',
                style: TextStyle(
                  fontSize: 12,
                  fontWeight: FontWeight.w500,
                  color: t.danger,
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}
