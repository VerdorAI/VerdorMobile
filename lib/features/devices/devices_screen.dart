/// 首页 Tab 3「设备」视图：多机直连/中继切换与原生安全偏好。
library;

import 'package:flutter/widgets.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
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
        Text(
          '设备',
          style: TextStyle(
            fontSize: 22,
            fontWeight: FontWeight.w700,
            color: t.textPrimary,
          ),
        ),
        const SizedBox(height: 16),
        Text(
          '已连接主机',
          style: TextStyle(
            fontSize: 12,
            fontWeight: FontWeight.w600,
            color: t.textTertiary,
          ),
        ),
        const SizedBox(height: 10),
        ...state.devices.map((dev) {
          final active = dev.daemonId == state.activeDeviceId;
          final routeLabel = dev.routeMode == ConnectionRouteMode.directTls
              ? '安全直连'
              : '加密中继';
          return GestureDetector(
            onTap: () => notifier.selectDevice(dev.daemonId),
            child: Container(
              margin: const EdgeInsets.only(bottom: 10),
              padding: const EdgeInsets.all(15),
              decoration: BoxDecoration(
                color: active ? t.surface : t.canvas,
                borderRadius: BorderRadius.circular(18),
                border: active ? null : Border.all(color: t.hairline),
              ),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: <Widget>[
                  Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: <Widget>[
                      Row(
                        children: <Widget>[
                          Container(
                            width: 7.5,
                            height: 7.5,
                            decoration: BoxDecoration(
                              color: t.accent,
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
                        '$routeLabel · ${dev.latencyMs ?? 0}ms · ${dev.projectCount} 个项目',
                        style: TextStyle(fontSize: 12.5, color: t.textSecondary),
                      ),
                    ],
                  ),
                  if (active)
                    Text(
                      '✓',
                      style: TextStyle(
                        fontSize: 16,
                        fontWeight: FontWeight.w700,
                        color: t.accent,
                      ),
                    ),
                ],
              ),
            ),
          );
        }),
        const SizedBox(height: 12),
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
                      onChanged: notifier.setBiometricRequired,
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
                      onChanged: notifier.setFollowSystemTheme,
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
}
