/// 直连设备配对表单、多设备快速切换器与 TOFU 安全指纹变更高危阻断视图。
///
/// 依据 `design/0018`：
/// - 局域网/内网直连 TLS 配对需录入连接地址与 64 位 SHA-256 证书指纹（零假数据预填）；
/// - 当检测到已钉扎设备指纹发生变更时，弹出高危阻断视图，明确对照旧/新指纹，
///   仅允许用户人工二次确认后才可重新信任。
library;

import 'package:flutter/widgets.dart';
import 'package:verdor_mobile/transport/transport_contracts.dart';
import 'package:verdor_mobile/ui/theme/native_tokens.dart';

/// 添加/配对直连电脑的原生半模态表单视图。
class PairDeviceSheet extends StatefulWidget {
  /// 构造直连配对 Sheet，[onSubmit] 返回用户录入的设备档案。
  const PairDeviceSheet({
    super.key,
    required this.tokens,
    required this.onSubmit,
  });

  /// 当前主题令牌。
  final NativeTokens tokens;

  /// 提交新设备档案回调。
  final ValueChanged<EndpointProfile> onSubmit;

  @override
  State<PairDeviceSheet> createState() => _PairDeviceSheetState();
}

class _PairDeviceSheetState extends State<PairDeviceSheet> {
  final TextEditingController _nameCtrl = TextEditingController();
  final TextEditingController _endpointCtrl = TextEditingController();
  final TextEditingController _pinCtrl = TextEditingController();
  String? _validationError;

  @override
  void dispose() {
    _nameCtrl.dispose();
    _endpointCtrl.dispose();
    _pinCtrl.dispose();
    super.dispose();
  }

  void _confirm() {
    final name = _nameCtrl.text.trim();
    final endpoint = _endpointCtrl.text.trim();
    final pin = _pinCtrl.text.trim();
    if (name.isEmpty || endpoint.isEmpty || pin.isEmpty) {
      setState(() => _validationError = '请完整填写设备名称、直连地址与安全指纹。');
      return;
    }
    widget.onSubmit(
      EndpointProfile(
        daemonId: 'direct-${endpoint.replaceAll(RegExp(r'[^a-zA-Z0-9._-]'), '_')}',
        displayName: name,
        routeMode: ConnectionRouteMode.directTls,
        endpoint: endpoint,
        pinnedFingerprintHex: pin,
      ),
    );
    Navigator.of(context).pop();
  }

  @override
  Widget build(BuildContext context) {
    final t = widget.tokens;
    final bottomInset = MediaQuery.viewInsetsOf(context).bottom;

    return Padding(
      padding: EdgeInsets.fromLTRB(18, 12, 18, bottomInset + 24),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        crossAxisAlignment: CrossAxisAlignment.start,
        children: <Widget>[
          Center(
            child: Container(
              width: 38,
              height: 4.5,
              decoration: BoxDecoration(
                color: t.surfaceStrong,
                borderRadius: BorderRadius.circular(999),
              ),
            ),
          ),
          const SizedBox(height: 14),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: <Widget>[
              Text(
                '局域网直连配对',
                style: TextStyle(
                  fontSize: 17,
                  fontWeight: FontWeight.w700,
                  color: t.textPrimary,
                ),
              ),
              GestureDetector(
                onTap: () => Navigator.of(context).pop(),
                child: Text(
                  '取消',
                  style: TextStyle(fontSize: 14, color: t.textSecondary),
                ),
              ),
            ],
          ),
          const SizedBox(height: 6),
          Text(
            '直连适合手机与电脑在同一局域网或虚拟组网内时使用；外网随时随地接入推荐使用中继 OAuth2 登录。',
            style: TextStyle(fontSize: 12.5, height: 1.5, color: t.textSecondary),
          ),
          const SizedBox(height: 14),
          if (_validationError != null) ...<Widget>[
            Text(
              _validationError!,
              style: TextStyle(fontSize: 12.5, color: t.danger),
            ),
            const SizedBox(height: 8),
          ],
          _InputRow(
            tokens: t,
            label: '设备名称',
            placeholder: '例如 工作室 MacBook',
            controller: _nameCtrl,
          ),
          const SizedBox(height: 10),
          _InputRow(
            tokens: t,
            label: '直连地址（IP:端口）',
            placeholder: '例如 192.168.1.20:4820',
            controller: _endpointCtrl,
          ),
          const SizedBox(height: 10),
          _InputRow(
            tokens: t,
            label: '电脑证书 SHA-256 指纹',
            placeholder: '在桌面端设置里查看并复制',
            controller: _pinCtrl,
          ),
          const SizedBox(height: 16),
          GestureDetector(
            onTap: _confirm,
            child: Container(
              width: double.infinity,
              height: 44,
              alignment: Alignment.center,
              decoration: BoxDecoration(
                color: t.primaryActionBg,
                borderRadius: BorderRadius.circular(999),
              ),
              child: Text(
                '添加并验证连接',
                style: TextStyle(
                  fontSize: 14.5,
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
}

/// 在「会话」页顶部点击设备胶囊后弹出的快捷切机面板。
class DeviceQuickPickerSheet extends StatelessWidget {
  /// 构造快捷切换设备面板。
  const DeviceQuickPickerSheet({
    super.key,
    required this.tokens,
    required this.devices,
    required this.activeDeviceId,
    required this.onSelect,
    required this.onOpenDevicesTab,
  });

  /// 当前主题令牌。
  final NativeTokens tokens;

  /// 真实可用的远端电脑列表。
  final List<EndpointProfile> devices;

  /// 当前选中设备 ID。
  final String activeDeviceId;

  /// 选择并连接设备回调。
  final ValueChanged<String> onSelect;

  /// 前往「设备」管理页回调。
  final VoidCallback onOpenDevicesTab;

  @override
  Widget build(BuildContext context) {
    final t = tokens;
    return Padding(
      padding: const EdgeInsets.fromLTRB(18, 12, 18, 24),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        crossAxisAlignment: CrossAxisAlignment.start,
        children: <Widget>[
          Center(
            child: Container(
              width: 38,
              height: 4.5,
              decoration: BoxDecoration(
                color: t.surfaceStrong,
                borderRadius: BorderRadius.circular(999),
              ),
            ),
          ),
          const SizedBox(height: 14),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: <Widget>[
              Text(
                '切换远端电脑',
                style: TextStyle(
                  fontSize: 17,
                  fontWeight: FontWeight.w700,
                  color: t.textPrimary,
                ),
              ),
              GestureDetector(
                onTap: () {
                  Navigator.of(context).pop();
                  onOpenDevicesTab();
                },
                child: Text(
                  '管理设备 ›',
                  style: TextStyle(
                    fontSize: 13,
                    fontWeight: FontWeight.w600,
                    color: t.accentText,
                  ),
                ),
              ),
            ],
          ),
          const SizedBox(height: 12),
          if (devices.isEmpty)
            Padding(
              padding: const EdgeInsets.symmetric(vertical: 16),
              child: Text(
                '暂无已连接电脑，请前往「设备」登录中继或添加直连主机。',
                style: TextStyle(fontSize: 13.5, color: t.textSecondary),
              ),
            )
          else
            ...devices.map((d) {
              final active = d.daemonId == activeDeviceId;
              final routeLabel = d.routeMode == ConnectionRouteMode.directTls
                  ? '安全直连'
                  : '加密中继';
              final statusText = d.online ? '在线' : '离线';
              return GestureDetector(
                onTap: () {
                  Navigator.of(context).pop();
                  onSelect(d.daemonId);
                },
                child: Container(
                  margin: const EdgeInsets.only(bottom: 8),
                  padding: const EdgeInsets.all(14),
                  decoration: BoxDecoration(
                    color: active ? t.surface : t.canvas,
                    borderRadius: BorderRadius.circular(16),
                    border: active ? null : Border.all(color: t.hairline),
                  ),
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: <Widget>[
                      Row(
                        children: <Widget>[
                          Container(
                            width: 8,
                            height: 8,
                            decoration: BoxDecoration(
                              color: d.online ? t.accent : t.textTertiary,
                              shape: BoxShape.circle,
                            ),
                          ),
                          const SizedBox(width: 10),
                          Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: <Widget>[
                              Text(
                                d.displayName,
                                style: TextStyle(
                                  fontSize: 14.5,
                                  fontWeight: FontWeight.w600,
                                  color: t.textPrimary,
                                ),
                              ),
                              Text(
                                '$routeLabel · $statusText'
                                '${d.latencyMs != null ? ' · ${d.latencyMs}ms' : ''}',
                                style: TextStyle(
                                  fontSize: 12,
                                  color: t.textSecondary,
                                ),
                              ),
                            ],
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
        ],
      ),
    );
  }
}

/// TOFU 设备安全指纹变更高危阻断提示视图。
class TofuMismatchBlockView extends StatelessWidget {
  /// 构造高危阻断视图，清晰对照 [expectedFingerprint] 与 [observedFingerprint]。
  const TofuMismatchBlockView({
    super.key,
    required this.tokens,
    required this.deviceName,
    required this.expectedFingerprint,
    required this.observedFingerprint,
    required this.onAbort,
    required this.onTrustNew,
  });

  /// 当前主题令牌。
  final NativeTokens tokens;

  /// 目标设备名。
  final String deviceName;

  /// 本地原已钉扎的旧指纹。
  final String expectedFingerprint;

  /// 本次握手收到的新指纹。
  final String observedFingerprint;

  /// 中止本次连接（默认推荐）。
  final VoidCallback onAbort;

  /// 人工核对无误后重新信任新指纹。
  final VoidCallback onTrustNew;

  @override
  Widget build(BuildContext context) {
    final t = tokens;
    return Container(
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        color: t.canvas,
        borderRadius: const BorderRadius.vertical(top: Radius.circular(28)),
      ),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        crossAxisAlignment: CrossAxisAlignment.start,
        children: <Widget>[
          Text(
            '安全指纹变更提醒',
            style: TextStyle(
              fontSize: 18,
              fontWeight: FontWeight.w700,
              color: t.danger,
            ),
          ),
          const SizedBox(height: 8),
          Text(
            '「$deviceName」本次返回的安全指纹与之前记录不一致，已自动拦截连接。若非您重装了电脑端服务，请立即中止连接。',
            style: TextStyle(
              fontSize: 14,
              height: 1.6,
              color: t.textPrimary,
            ),
          ),
          const SizedBox(height: 14),
          _FingerprintBox(
            tokens: t,
            title: '之前记录的指纹',
            value: expectedFingerprint,
          ),
          const SizedBox(height: 8),
          _FingerprintBox(
            tokens: t,
            title: '本次收到的新指纹',
            value: observedFingerprint,
            highlightDanger: true,
          ),
          const SizedBox(height: 18),
          GestureDetector(
            onTap: onAbort,
            child: Container(
              width: double.infinity,
              height: 44,
              alignment: Alignment.center,
              decoration: BoxDecoration(
                color: t.primaryActionBg,
                borderRadius: BorderRadius.circular(999),
              ),
              child: Text(
                '保持拦截并关闭',
                style: TextStyle(
                  fontSize: 14.5,
                  fontWeight: FontWeight.w600,
                  color: t.primaryActionFg,
                ),
              ),
            ),
          ),
          const SizedBox(height: 10),
          GestureDetector(
            onTap: onTrustNew,
            child: Container(
              width: double.infinity,
              height: 40,
              alignment: Alignment.center,
              decoration: BoxDecoration(
                color: t.surface,
                borderRadius: BorderRadius.circular(999),
              ),
              child: Text(
                '我已当面核对，信任新指纹',
                style: TextStyle(
                  fontSize: 13.5,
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

class _InputRow extends StatefulWidget {
  const _InputRow({
    required this.tokens,
    required this.label,
    required this.placeholder,
    required this.controller,
  });

  final NativeTokens tokens;
  final String label;
  final String placeholder;
  final TextEditingController controller;

  @override
  State<_InputRow> createState() => _InputRowState();
}

class _InputRowState extends State<_InputRow> {
  late final FocusNode _focusNode;

  @override
  void initState() {
    super.initState();
    _focusNode = FocusNode();
  }

  @override
  void dispose() {
    _focusNode.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final t = widget.tokens;
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: <Widget>[
        Text(
          widget.label,
          style: TextStyle(
            fontSize: 12,
            fontWeight: FontWeight.w500,
            color: t.textSecondary,
          ),
        ),
        const SizedBox(height: 5),
        GestureDetector(
          onTap: () => _focusNode.requestFocus(),
          child: Container(
            height: 42,
            padding: const EdgeInsets.symmetric(horizontal: 12),
            alignment: Alignment.centerLeft,
            decoration: BoxDecoration(
              color: t.surface,
              borderRadius: BorderRadius.circular(12),
            ),
            child: Stack(
              alignment: Alignment.centerLeft,
              children: <Widget>[
                ValueListenableBuilder<TextEditingValue>(
                  valueListenable: widget.controller,
                  builder: (_, val, _) {
                    if (val.text.isNotEmpty) {
                      return const SizedBox.shrink();
                    }
                    return Text(
                      widget.placeholder,
                      overflow: TextOverflow.ellipsis,
                      style: TextStyle(fontSize: 13.5, color: t.textTertiary),
                    );
                  },
                ),
                EditableText(
                  controller: widget.controller,
                  focusNode: _focusNode,
                  style: TextStyle(fontSize: 14, color: t.textPrimary),
                  cursorColor: t.accent,
                  backgroundCursorColor: t.surfaceStrong,
                ),
              ],
            ),
          ),
        ),
      ],
    );
  }
}

class _FingerprintBox extends StatelessWidget {
  const _FingerprintBox({
    required this.tokens,
    required this.title,
    required this.value,
    this.highlightDanger = false,
  });

  final NativeTokens tokens;
  final String title;
  final String value;
  final bool highlightDanger;

  @override
  Widget build(BuildContext context) {
    final t = tokens;
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(12),
      decoration: BoxDecoration(
        color: t.surface,
        borderRadius: BorderRadius.circular(14),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: <Widget>[
          Text(
            title,
            style: TextStyle(fontSize: 12, color: t.textSecondary),
          ),
          const SizedBox(height: 4),
          Text(
            value,
            style: TextStyle(
              fontSize: 13,
              fontFamily: 'monospace',
              fontWeight: FontWeight.w600,
              color: highlightDanger ? t.danger : t.textPrimary,
            ),
          ),
        ],
      ),
    );
  }
}
