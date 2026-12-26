/// 扫码与链接接入浮层、局域网直连配对、多机快切与 TOFU 安全指纹变更高危阻断视图。
///
/// 依据 `design/0018`、`design/0047`、`design/0057`、`design/0083` 与 `spec/0007`：
/// - 全面采用双配色四态（`design/0083`）无头一体式浮层工艺（[PaperInkTokens] + [MobileRadii]），零底部拖拽横条；
/// - 扫码与链接入口经 `VerdorMagicLinkParser` 白名单校验，拦截 `verdor://hub/pair` 防误销码；
/// - 检测到已钉扎设备指纹发生变更时弹出高危阻断视图，清晰对照旧/新指纹并默认建议中止连接。
library;

import 'dart:async';

import 'package:flutter/services.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:verdor_mobile/features/workspace_state.dart';
import 'package:verdor_mobile/transport/transport_contracts.dart';
import 'package:verdor_mobile/ui/icons/verdor_icons.dart';
import 'package:verdor_mobile/ui/theme/paper_ink_tokens.dart';

/// 扫码接入、粘贴 `verdor://` 链接与局域网手动直连一体化无头浮层。
///
/// 适用于启动落地页、设置与设备页及中继登录页复用；扫码或链接校验通过后
/// 自动关闭当前浮层并触发 [onConnected]。
class ScanOrConnectPopover extends ConsumerStatefulWidget {
  /// 构造扫码与直连接入浮层。
  const ScanOrConnectPopover({
    super.key,
    required this.tokens,
    this.onConnected,
    this.onOpenHubLogin,
  });

  /// 当前双配色四态主题令牌（`design/0083`）。
  final PaperInkTokens tokens;

  /// 成功触发直连添加或中继授权后的可选回调。
  final VoidCallback? onConnected;

  /// 可选跳转中继登录面板回调。
  final VoidCallback? onOpenHubLogin;

  @override
  ConsumerState<ScanOrConnectPopover> createState() =>
      _ScanOrConnectPopoverState();
}

/// 添加或配对局域网直连电脑的表单组件。
///
/// 当 [embedded] 为 `false` 时展示独立浮层标题与关闭按钮；为 `true` 时直接嵌入
/// 上级面板（如 [ScanOrConnectPopover]）内，避免重复页眉。
class PairDeviceSheet extends StatefulWidget {
  /// 构造直连配对表单，[onSubmit] 返回用户录入的设备档案与敏感访问凭证/一次性配对码。
  const PairDeviceSheet({
    super.key,
    required this.tokens,
    required this.onSubmit,
    this.embedded = false,
  });

  /// 当前双配色四态主题令牌（`design/0083`）。
  final PaperInkTokens tokens;

  /// 提交新设备档案与直连凭证回调（凭证仅落盘硬件级安全存储）。
  final void Function(EndpointProfile profile, String credential) onSubmit;

  /// 是否以内嵌表单形式呈现（省略独立浮层标题行）。
  final bool embedded;

  @override
  State<PairDeviceSheet> createState() => _PairDeviceSheetState();
}

/// 点击顶部电脑胶囊后弹出的无头多机快捷切换面板。
class DeviceQuickPickerSheet extends StatelessWidget {
  /// 构造快捷切换电脑面板。
  const DeviceQuickPickerSheet({
    super.key,
    required this.tokens,
    required this.devices,
    required this.activeDeviceId,
    required this.onSelect,
    required this.onOpenDevicesTab,
  });

  /// 当前双配色四态主题令牌（`design/0083`）。
  final PaperInkTokens tokens;

  /// 真实可用的远端电脑列表。
  final List<EndpointProfile> devices;

  /// 当前选中设备标识。
  final String activeDeviceId;

  /// 选择并切换电脑回调。
  final ValueChanged<String> onSelect;

  /// 前往设备与设置管理页回调。
  final VoidCallback onOpenDevicesTab;

  @override
  Widget build(BuildContext context) {
    final t = VerdorThemeScope.maybeOf(context, fallback: tokens);
    return Padding(
      padding: const EdgeInsets.all(4),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        crossAxisAlignment: CrossAxisAlignment.start,
        children: <Widget>[
          Row(
            children: <Widget>[
              VerdorIcon(
                VerdorIconKind.laptop,
                size: 16,
                color: t.emphasis,
              ),
              const SizedBox(width: 8),
              Expanded(
                child: Text(
                  '切换远端电脑',
                  style: TextStyle(
                    fontSize: 15.5,
                    fontWeight: FontWeight.w700,
                    color: t.foreground,
                  ),
                ),
              ),
              GestureDetector(
                behavior: HitTestBehavior.opaque,
                onTap: () {
                  Navigator.of(context).pop();
                  onOpenDevicesTab();
                },
                child: Padding(
                  padding: const EdgeInsets.symmetric(
                    horizontal: 6,
                    vertical: 4,
                  ),
                  child: Row(
                    mainAxisSize: MainAxisSize.min,
                    children: <Widget>[
                      Text(
                        '管理设备',
                        style: TextStyle(
                          fontSize: 12.5,
                          fontWeight: FontWeight.w600,
                          color: t.emphasis,
                        ),
                      ),
                      const SizedBox(width: 2),
                      VerdorIcon(
                        VerdorIconKind.chevronRight,
                        size: 14,
                        color: t.emphasis,
                      ),
                    ],
                  ),
                ),
              ),
            ],
          ),
          const SizedBox(height: 12),
          if (devices.isEmpty)
            Container(
              width: double.infinity,
              padding: const EdgeInsets.all(14),
              decoration: BoxDecoration(
                color: t.sidebar,
                borderRadius: BorderRadius.circular(MobileRadii.card),
                border: Border.all(color: t.border),
              ),
              child: Text(
                '暂无已连接电脑，请前往设备与设置页登录中继账号或添加直连主机。',
                style: TextStyle(
                  fontSize: 13,
                  height: 1.5,
                  color: t.mutedForeground,
                ),
              ),
            )
          else
            for (final d in devices) _buildDeviceRow(context, t, d),
        ],
      ),
    );
  }

  Widget _buildDeviceRow(
    BuildContext context,
    PaperInkTokens t,
    EndpointProfile device,
  ) {
    final active = device.daemonId == activeDeviceId;
    final routeLabel = device.routeMode == ConnectionRouteMode.directTls
        ? '安全直连'
        : '加密中继';
    final statusText = device.online ? '在线' : '离线';
    final latencyText = device.latencyMs != null
        ? ' · ${device.latencyMs}ms'
        : '';
    final projectText = device.projectCount > 0
        ? ' · ${device.projectCount} 个项目'
        : '';

    return Padding(
      padding: const EdgeInsets.only(bottom: 8),
      child: GestureDetector(
        behavior: HitTestBehavior.opaque,
        onTap: () {
          Navigator.of(context).pop();
          onSelect(device.daemonId);
        },
        child: Container(
          padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 11),
          decoration: BoxDecoration(
            color: active ? t.emphasisSoft : t.card,
            borderRadius: BorderRadius.circular(MobileRadii.card),
            border: Border.all(
              color: active ? t.emphasis.withValues(alpha: 0.35) : t.border,
            ),
          ),
          child: Row(
            children: <Widget>[
              Container(
                width: 8,
                height: 8,
                decoration: BoxDecoration(
                  color: device.online
                      ? t.primary
                      : t.mutedForeground.withValues(alpha: 0.45),
                  shape: BoxShape.circle,
                ),
              ),
              const SizedBox(width: 10),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: <Widget>[
                    Text(
                      device.displayName,
                      overflow: TextOverflow.ellipsis,
                      style: TextStyle(
                        fontSize: 14,
                        fontWeight: FontWeight.w600,
                        color: active ? t.emphasis : t.foreground,
                      ),
                    ),
                    const SizedBox(height: 2),
                    Text(
                      '$routeLabel · $statusText$latencyText$projectText',
                      overflow: TextOverflow.ellipsis,
                      style: TextStyle(
                        fontSize: 12,
                        color: t.mutedForeground,
                      ),
                    ),
                  ],
                ),
              ),
              if (active)
                VerdorIcon(
                  VerdorIconKind.check,
                  size: 16,
                  color: t.emphasis,
                ),
            ],
          ),
        ),
      ),
    );
  }
}

/// TOFU 设备安全指纹变更高危阻断提示视图。
///
/// 明确对照本地已记录的 [expectedFingerprint] 与本次握手收到的
/// [observedFingerprint]，仅在用户当面核对无误后方允许触发 [onTrustNew]。
class TofuMismatchBlockView extends StatelessWidget {
  /// 构造安全指纹变更高危阻断视图。
  const TofuMismatchBlockView({
    super.key,
    required this.tokens,
    required this.deviceName,
    required this.expectedFingerprint,
    required this.observedFingerprint,
    required this.onAbort,
    required this.onTrustNew,
  });

  /// 当前双配色四态主题令牌（`design/0083`）。
  final PaperInkTokens tokens;

  /// 目标电脑展示名。
  final String deviceName;

  /// 本地先前记录的安全指纹。
  final String expectedFingerprint;

  /// 本次握手收到的新安全指纹。
  final String observedFingerprint;

  /// 中止本次连接（默认推荐）。
  final VoidCallback onAbort;

  /// 人工核对无误后重新信任新指纹。
  final VoidCallback onTrustNew;

  @override
  Widget build(BuildContext context) {
    final t = VerdorThemeScope.maybeOf(context, fallback: tokens);
    return Padding(
      padding: const EdgeInsets.all(6),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        crossAxisAlignment: CrossAxisAlignment.start,
        children: <Widget>[
          Row(
            children: <Widget>[
              Container(
                width: 32,
                height: 32,
                alignment: Alignment.center,
                decoration: BoxDecoration(
                  color: t.destructiveSoft,
                  borderRadius: BorderRadius.circular(MobileRadii.ctrl),
                ),
                child: VerdorIcon(
                  VerdorIconKind.shield,
                  size: 17,
                  color: t.destructive,
                ),
              ),
              const SizedBox(width: 10),
              Expanded(
                child: Text(
                  '安全指纹变更提醒',
                  style: TextStyle(
                    fontSize: 16.5,
                    fontWeight: FontWeight.w700,
                    color: t.destructive,
                  ),
                ),
              ),
            ],
          ),
          const SizedBox(height: 10),
          Text(
            '「$deviceName」本次返回的安全指纹与之前记录不一致，已自动拦截连接。若非您在电脑端重装或重置了服务，请立即保持拦截。',
            style: TextStyle(
              fontSize: 13.5,
              height: 1.55,
              color: t.foreground,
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
            behavior: HitTestBehavior.opaque,
            onTap: onAbort,
            child: Container(
              width: double.infinity,
              height: 44,
              alignment: Alignment.center,
              decoration: BoxDecoration(
                color: t.primary,
                borderRadius: BorderRadius.circular(MobileRadii.pill),
              ),
              child: Text(
                '保持拦截并关闭',
                style: TextStyle(
                  fontSize: 14,
                  fontWeight: FontWeight.w600,
                  color: t.primaryForeground,
                ),
              ),
            ),
          ),
          const SizedBox(height: 8),
          GestureDetector(
            behavior: HitTestBehavior.opaque,
            onTap: onTrustNew,
            child: Container(
              width: double.infinity,
              height: 40,
              alignment: Alignment.center,
              decoration: BoxDecoration(
                color: t.destructiveSoft,
                borderRadius: BorderRadius.circular(MobileRadii.pill),
              ),
              child: Text(
                '我已当面核对，信任新指纹',
                style: TextStyle(
                  fontSize: 13,
                  fontWeight: FontWeight.w600,
                  color: t.destructive,
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}

// ==============================
// 私有浮层状态与表单输入原语
// ==============================

enum _ConnectTabMode { qrAndLink, manualDirect }

class _ScanOrConnectPopoverState extends ConsumerState<ScanOrConnectPopover> {
  final TextEditingController _magicLinkCtrl = TextEditingController();
  _ConnectTabMode _tab = _ConnectTabMode.qrAndLink;
  bool _busy = false;
  String? _feedbackError;
  String? _feedbackHint;

  @override
  void dispose() {
    _magicLinkCtrl.dispose();
    super.dispose();
  }

  Future<void> _invokeQrScan() async {
    if (_busy) {
      return;
    }
    setState(() {
      _busy = true;
      _feedbackError = null;
      _feedbackHint = null;
    });
    try {
      final raw = await ref
          .read(mobileRuntimeServicesProvider)
          .qrScanner
          .scanPairingQr();
      if (!mounted) {
        return;
      }
      if (raw == null || raw.trim().isEmpty) {
        setState(() {
          _busy = false;
          _feedbackHint = '未获取到二维码，可在下方粘贴配对链接或切换至手动直连。';
        });
        return;
      }
      final err = await ref
          .read(mobileWorkspaceProvider.notifier)
          .handleMagicLinkInput(raw);
      if (!mounted) {
        return;
      }
      if (err != null) {
        setState(() {
          _busy = false;
          _feedbackError = err;
        });
        return;
      }
      Navigator.of(context).pop();
      widget.onConnected?.call();
    } catch (e) {
      if (mounted) {
        setState(() {
          _busy = false;
          _feedbackError = '启动扫码失败：$e';
        });
      }
    }
  }

  Future<void> _pasteFromClipboard() async {
    final data = await Clipboard.getData(Clipboard.kTextPlain);
    final text = data?.text?.trim() ?? '';
    if (!mounted) {
      return;
    }
    if (text.isEmpty) {
      setState(() => _feedbackHint = '剪贴板中暂无可粘贴的链接。');
      return;
    }
    _magicLinkCtrl.text = text;
    setState(() {
      _feedbackError = null;
      _feedbackHint = null;
    });
  }

  Future<void> _submitMagicLink() async {
    if (_busy) {
      return;
    }
    final raw = _magicLinkCtrl.text.trim();
    if (raw.isEmpty) {
      setState(() {
        _feedbackError = '请先粘贴 verdor:// 配对或登录链接。';
        _feedbackHint = null;
      });
      return;
    }
    setState(() {
      _busy = true;
      _feedbackError = null;
      _feedbackHint = null;
    });
    try {
      final err = await ref
          .read(mobileWorkspaceProvider.notifier)
          .handleMagicLinkInput(raw);
      if (!mounted) {
        return;
      }
      if (err != null) {
        setState(() {
          _busy = false;
          _feedbackError = err;
        });
        return;
      }
      Navigator.of(context).pop();
      widget.onConnected?.call();
    } catch (e) {
      if (mounted) {
        setState(() {
          _busy = false;
          _feedbackError = '解析链接失败：$e';
        });
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    final t = VerdorThemeScope.maybeOf(context, fallback: widget.tokens);
    final notifier = ref.read(mobileWorkspaceProvider.notifier);

    return Padding(
      padding: const EdgeInsets.all(4),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        crossAxisAlignment: CrossAxisAlignment.start,
        children: <Widget>[
          Row(
            children: <Widget>[
              const VerdorBrandBadge(kind: 'verdor', size: 22),
              const SizedBox(width: 8),
              Expanded(
                child: Text(
                  '接入远端电脑',
                  style: TextStyle(
                    fontSize: 15.5,
                    fontWeight: FontWeight.w700,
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
          Container(
            padding: const EdgeInsets.all(3),
            decoration: BoxDecoration(
              color: t.segTrack,
              borderRadius: BorderRadius.circular(MobileRadii.ctrl),
            ),
            child: Row(
              children: <Widget>[
                Expanded(
                  child: _buildSegment(
                    t,
                    label: '扫码或链接',
                    selected: _tab == _ConnectTabMode.qrAndLink,
                    onTap: () => setState(() => _tab = _ConnectTabMode.qrAndLink),
                  ),
                ),
                Expanded(
                  child: _buildSegment(
                    t,
                    label: '手动直连',
                    selected: _tab == _ConnectTabMode.manualDirect,
                    onTap: () =>
                        setState(() => _tab = _ConnectTabMode.manualDirect),
                  ),
                ),
              ],
            ),
          ),
          const SizedBox(height: 14),
          if (_tab == _ConnectTabMode.qrAndLink)
            _buildQrAndLinkBody(t)
          else
            PairDeviceSheet(
              tokens: t,
              embedded: true,
              onSubmit: (profile, credential) {
                unawaited(
                  notifier.addDevice(profile, directCredential: credential),
                );
                widget.onConnected?.call();
              },
            ),
          if (widget.onOpenHubLogin != null) ...<Widget>[
            const SizedBox(height: 12),
            Container(height: 1, color: t.borderSubtle),
            const SizedBox(height: 10),
            GestureDetector(
              behavior: HitTestBehavior.opaque,
              onTap: () {
                Navigator.of(context).pop();
                widget.onOpenHubLogin?.call();
              },
              child: Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: <Widget>[
                  VerdorIcon(
                    VerdorIconKind.globe,
                    size: 14,
                    color: t.emphasis,
                  ),
                  const SizedBox(width: 6),
                  Text(
                    '或登录幽篁中继账号，自动发现名下电脑',
                    style: TextStyle(
                      fontSize: 12.5,
                      fontWeight: FontWeight.w600,
                      color: t.emphasis,
                    ),
                  ),
                ],
              ),
            ),
          ],
        ],
      ),
    );
  }

  Widget _buildSegment(
    PaperInkTokens t, {
    required String label,
    required bool selected,
    required VoidCallback onTap,
  }) {
    return GestureDetector(
      behavior: HitTestBehavior.opaque,
      onTap: onTap,
      child: Container(
        height: 32,
        alignment: Alignment.center,
        decoration: BoxDecoration(
          color: selected ? t.segThumb : const Color(0x00000000),
          borderRadius: BorderRadius.circular(MobileRadii.ctrl - 2),
          border: selected ? Border.all(color: t.borderSubtle) : null,
        ),
        child: Text(
          label,
          style: TextStyle(
            fontSize: 12.5,
            fontWeight: selected ? FontWeight.w600 : FontWeight.w500,
            color: selected ? t.emphasis : t.mutedForeground,
          ),
        ),
      ),
    );
  }

  Widget _buildQrAndLinkBody(PaperInkTokens t) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: <Widget>[
        GestureDetector(
          behavior: HitTestBehavior.opaque,
          onTap: _busy ? null : _invokeQrScan,
          child: Container(
            width: double.infinity,
            padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 13),
            decoration: BoxDecoration(
              color: t.primary,
              borderRadius: BorderRadius.circular(MobileRadii.card),
            ),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: <Widget>[
                VerdorIcon(
                  VerdorIconKind.scan,
                  size: 17,
                  color: t.primaryForeground,
                ),
                const SizedBox(width: 8),
                Text(
                  _busy ? '正在处理...' : '扫描电脑配对二维码',
                  style: TextStyle(
                    fontSize: 14,
                    fontWeight: FontWeight.w600,
                    color: t.primaryForeground,
                  ),
                ),
              ],
            ),
          ),
        ),
        const SizedBox(height: 14),
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: <Widget>[
            Text(
              '或粘贴幽篁链接',
              style: TextStyle(
                fontSize: 12,
                fontWeight: FontWeight.w500,
                color: t.mutedForeground,
              ),
            ),
            GestureDetector(
              behavior: HitTestBehavior.opaque,
              onTap: _pasteFromClipboard,
              child: Row(
                mainAxisSize: MainAxisSize.min,
                children: <Widget>[
                  VerdorIcon(
                    VerdorIconKind.copy,
                    size: 13,
                    color: t.emphasis,
                  ),
                  const SizedBox(width: 4),
                  Text(
                    '从剪贴板粘贴',
                    style: TextStyle(
                      fontSize: 12,
                      fontWeight: FontWeight.w600,
                      color: t.emphasis,
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
        const SizedBox(height: 6),
        _PaperInkInputRow(
          tokens: t,
          placeholder: 'verdor://connect?mode=direct&endpoint=...',
          controller: _magicLinkCtrl,
        ),
        if (_feedbackError != null) ...<Widget>[
          const SizedBox(height: 10),
          Container(
            width: double.infinity,
            padding: const EdgeInsets.all(10),
            decoration: BoxDecoration(
              color: t.destructiveSoft,
              borderRadius: BorderRadius.circular(MobileRadii.ctrl),
            ),
            child: Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: <Widget>[
                Padding(
                  padding: const EdgeInsets.only(top: 1),
                  child: VerdorIcon(
                    VerdorIconKind.shield,
                    size: 14,
                    color: t.destructive,
                  ),
                ),
                const SizedBox(width: 7),
                Expanded(
                  child: Text(
                    _feedbackError!,
                    style: TextStyle(
                      fontSize: 12,
                      height: 1.45,
                      color: t.destructive,
                    ),
                  ),
                ),
              ],
            ),
          ),
        ] else if (_feedbackHint != null) ...<Widget>[
          const SizedBox(height: 8),
          Text(
            _feedbackHint!,
            style: TextStyle(
              fontSize: 12,
              height: 1.45,
              color: t.mutedForeground,
            ),
          ),
        ],
        const SizedBox(height: 12),
        GestureDetector(
          behavior: HitTestBehavior.opaque,
          onTap: _busy ? null : _submitMagicLink,
          child: Container(
            width: double.infinity,
            height: 40,
            alignment: Alignment.center,
            decoration: BoxDecoration(
              color: t.secondary,
              borderRadius: BorderRadius.circular(MobileRadii.pill),
              border: Border.all(color: t.border),
            ),
            child: Text(
              _busy ? '正在校验...' : '识别并接入',
              style: TextStyle(
                fontSize: 13.5,
                fontWeight: FontWeight.w600,
                color: t.foreground,
              ),
            ),
          ),
        ),
      ],
    );
  }
}

class _PairDeviceSheetState extends State<PairDeviceSheet> {
  final TextEditingController _nameCtrl = TextEditingController();
  final TextEditingController _endpointCtrl = TextEditingController();
  final TextEditingController _pinCtrl = TextEditingController();
  final TextEditingController _credentialCtrl = TextEditingController();
  String? _validationError;

  @override
  void dispose() {
    _nameCtrl.dispose();
    _endpointCtrl.dispose();
    _pinCtrl.dispose();
    _credentialCtrl.dispose();
    super.dispose();
  }

  void _confirm() {
    final name = _nameCtrl.text.trim();
    final endpoint = _endpointCtrl.text.trim();
    final pin = _pinCtrl.text.trim();
    final credential = _credentialCtrl.text.trim();
    if (name.isEmpty || endpoint.isEmpty || pin.isEmpty || credential.isEmpty) {
      setState(() => _validationError = '请完整填写设备名称、直连地址、安全指纹与访问凭证。');
      return;
    }
    widget.onSubmit(
      EndpointProfile(
        daemonId: EndpointProfile.directDaemonIdForEndpoint(endpoint),
        displayName: name,
        routeMode: ConnectionRouteMode.directTls,
        endpoint: endpoint,
        pinnedFingerprintHex: pin,
      ),
      credential,
    );
    Navigator.of(context).pop();
  }

  @override
  Widget build(BuildContext context) {
    final t = VerdorThemeScope.maybeOf(context, fallback: widget.tokens);
    return Padding(
      padding: widget.embedded ? EdgeInsets.zero : const EdgeInsets.all(4),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        crossAxisAlignment: CrossAxisAlignment.start,
        children: <Widget>[
          if (!widget.embedded) ...<Widget>[
            Row(
              children: <Widget>[
                VerdorIcon(
                  VerdorIconKind.server,
                  size: 16,
                  color: t.emphasis,
                ),
                const SizedBox(width: 8),
                Expanded(
                  child: Text(
                    '局域网直连配对',
                    style: TextStyle(
                      fontSize: 15.5,
                      fontWeight: FontWeight.w700,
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
            const SizedBox(height: 6),
          ],
          Text(
            '适合手机与电脑处于同一局域网或私有组网时使用；随时随地远程访问推荐使用幽篁中继账号。',
            style: TextStyle(
              fontSize: 12.5,
              height: 1.5,
              color: t.mutedForeground,
            ),
          ),
          const SizedBox(height: 12),
          if (_validationError != null) ...<Widget>[
            Container(
              width: double.infinity,
              padding: const EdgeInsets.all(9),
              decoration: BoxDecoration(
                color: t.destructiveSoft,
                borderRadius: BorderRadius.circular(MobileRadii.ctrl),
              ),
              child: Text(
                _validationError!,
                style: TextStyle(fontSize: 12, color: t.destructive),
              ),
            ),
            const SizedBox(height: 10),
          ],
          _PaperInkInputRow(
            tokens: t,
            label: '设备名称',
            placeholder: '例如 工作室 MacBook',
            controller: _nameCtrl,
          ),
          const SizedBox(height: 10),
          _PaperInkInputRow(
            tokens: t,
            label: '直连地址（IP:端口）',
            placeholder: '例如 192.168.1.20:4820',
            controller: _endpointCtrl,
          ),
          const SizedBox(height: 10),
          _PaperInkInputRow(
            tokens: t,
            label: 'TLS 证书指纹（SHA-256）',
            placeholder: '在桌面端设置页复制 64 位安全指纹',
            controller: _pinCtrl,
          ),
          const SizedBox(height: 10),
          _PaperInkInputRow(
            tokens: t,
            label: '访问凭证或一次性配对码',
            placeholder: '在电脑端复制一次性配对码或直连访问凭证',
            controller: _credentialCtrl,
            obscureText: true,
          ),
          const SizedBox(height: 16),
          GestureDetector(
            behavior: HitTestBehavior.opaque,
            onTap: _confirm,
            child: Container(
              width: double.infinity,
              height: 44,
              alignment: Alignment.center,
              decoration: BoxDecoration(
                color: t.primary,
                borderRadius: BorderRadius.circular(MobileRadii.pill),
              ),
              child: Text(
                '添加并验证连接',
                style: TextStyle(
                  fontSize: 14,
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
}

class _PaperInkInputRow extends StatefulWidget {
  const _PaperInkInputRow({
    required this.tokens,
    this.label,
    required this.placeholder,
    required this.controller,
    this.obscureText = false,
  });

  final PaperInkTokens tokens;
  final String? label;
  final String placeholder;
  final TextEditingController controller;
  final bool obscureText;

  @override
  State<_PaperInkInputRow> createState() => _PaperInkInputRowState();
}

class _PaperInkInputRowState extends State<_PaperInkInputRow> {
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
        if (widget.label != null && widget.label!.isNotEmpty) ...<Widget>[
          Text(
            widget.label!,
            style: TextStyle(
              fontSize: 12,
              fontWeight: FontWeight.w500,
              color: t.mutedForeground,
            ),
          ),
          const SizedBox(height: 5),
        ],
        GestureDetector(
          behavior: HitTestBehavior.opaque,
          onTap: () => _focusNode.requestFocus(),
          child: Container(
            height: 42,
            padding: const EdgeInsets.symmetric(horizontal: 12),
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
                  valueListenable: widget.controller,
                  builder: (_, val, _) {
                    if (val.text.isNotEmpty) {
                      return const SizedBox.shrink();
                    }
                    return Text(
                      widget.placeholder,
                      overflow: TextOverflow.ellipsis,
                      style: TextStyle(
                        fontSize: 13,
                        color: t.mutedForeground.withValues(alpha: 0.72),
                      ),
                    );
                  },
                ),
                EditableText(
                  controller: widget.controller,
                  focusNode: _focusNode,
                  obscureText: widget.obscureText,
                  style: TextStyle(fontSize: 13.5, color: t.foreground),
                  cursorColor: t.primary,
                  backgroundCursorColor: t.border,
                  selectionColor: t.emphasisSoft,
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

  final PaperInkTokens tokens;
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
        color: highlightDanger ? t.destructiveSoft : t.sidebar,
        borderRadius: BorderRadius.circular(MobileRadii.ctrl),
        border: Border.all(
          color: highlightDanger
              ? t.destructive.withValues(alpha: 0.35)
              : t.border,
        ),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: <Widget>[
          Text(
            title,
            style: TextStyle(fontSize: 11.5, color: t.mutedForeground),
          ),
          const SizedBox(height: 4),
          Text(
            value,
            style: TextStyle(
              fontSize: 12.5,
              fontFamily: 'monospace',
              fontWeight: FontWeight.w600,
              color: highlightDanger ? t.destructive : t.foreground,
            ),
          ),
        ],
      ),
    );
  }
}
