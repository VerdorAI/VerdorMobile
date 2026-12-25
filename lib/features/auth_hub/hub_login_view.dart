/// 幽篁中继授权登录主视图与账号密码/两步验证备选面板。
///
/// 依据 `design/0018`、`design/0057`、`design/0083` 与 `spec/0007`：
/// - 全面采用双配色四态语义令牌（`design/0083`，[PaperInkTokens]）、[VerdorBrandBadge]、[VerdorWordmark]
///   与无头一体式浮层工艺，支持独立页面展示及内嵌无头浮层模态复用；
/// - 主路径为浏览器安全授权登录（支持 `verdor://oauth/callback` 深链自动回跳、
///   本机回环回调与手动粘贴授权码兜底）；
/// - 全部采用纯 `package:flutter/widgets.dart` 构建，零外部 UI 库耦合。
library;

import 'package:flutter/services.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:verdor_mobile/features/connection/connection_sheets.dart';
import 'package:verdor_mobile/features/workspace_state.dart';
import 'package:verdor_mobile/ui/icons/verdor_icons.dart';
import 'package:verdor_mobile/ui/overlays/headless_popover.dart';
import 'package:verdor_mobile/ui/theme/paper_ink_tokens.dart';

/// 幽篁中继授权登录视图（支持独立整页与无头浮层复用）。
class HubLoginView extends ConsumerStatefulWidget {
  /// 构造幽篁中继登录视图。
  const HubLoginView({
    super.key,
    required this.tokens,
    this.isModal = false,
  });

  /// 当前双配色四态主题令牌（`design/0083`）。
  final PaperInkTokens tokens;

  /// 是否处于无头浮层内（启用右上关闭图标并在登录成功后自动关闭）。
  final bool isModal;

  @override
  ConsumerState<HubLoginView> createState() => _HubLoginViewState();
}

// ==============================
// 私有登录状态机与面板构建辅助
// ==============================

class _HubLoginViewState extends ConsumerState<HubLoginView> {
  late final TextEditingController _hubUrlCtrl;
  final TextEditingController _manualCallbackCtrl = TextEditingController();
  final TextEditingController _usernameCtrl = TextEditingController();
  final TextEditingController _passwordCtrl = TextEditingController();
  final TextEditingController _mfaCodeCtrl = TextEditingController();

  bool _useLoopbackCallback = false;
  bool _showPasswordFallback = false;
  bool _copiedAuthorizeUrl = false;

  @override
  void initState() {
    super.initState();
    final initialUrl = ref.read(mobileWorkspaceProvider).lastHubUrl;
    _hubUrlCtrl = TextEditingController(text: initialUrl);
  }

  @override
  void dispose() {
    _hubUrlCtrl.dispose();
    _manualCallbackCtrl.dispose();
    _usernameCtrl.dispose();
    _passwordCtrl.dispose();
    _mfaCodeCtrl.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final t = widget.tokens;
    final state = ref.watch(mobileWorkspaceProvider);
    final notifier = ref.read(mobileWorkspaceProvider.notifier);

    ref.listen<MobileWorkspaceState>(mobileWorkspaceProvider, (prev, next) {
      if (widget.isModal &&
          prev?.hubSession == null &&
          next.hubSession != null &&
          mounted) {
        Navigator.of(context).pop();
      }
    });

    final body = _buildContent(context, t, state, notifier);
    if (widget.isModal) {
      return Padding(
        padding: const EdgeInsets.all(4),
        child: body,
      );
    }

    final topPad = MediaQuery.paddingOf(context).top + 24;
    final bottomPad =
        MediaQuery.viewInsetsOf(context).bottom +
        MediaQuery.paddingOf(context).bottom +
        24;

    return ColoredBox(
      color: t.background,
      child: DecoratedBox(
        decoration: BoxDecoration(gradient: t.ambientStageGradient),
        child: SingleChildScrollView(
          padding: EdgeInsets.fromLTRB(20, topPad, 20, bottomPad),
          child: body,
        ),
      ),
    );
  }

  Widget _buildContent(
    BuildContext context,
    PaperInkTokens t,
    MobileWorkspaceState state,
    MobileWorkspaceNotifier notifier,
  ) {
    return Column(
      mainAxisSize: MainAxisSize.min,
      crossAxisAlignment: CrossAxisAlignment.start,
      children: <Widget>[
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: <Widget>[
            Row(
              children: <Widget>[
                const VerdorBrandBadge(kind: 'verdor', size: 28),
                const SizedBox(width: 9),
                VerdorWordmark(color: t.foreground, height: 22),
              ],
            ),
            if (widget.isModal)
              GestureDetector(
                behavior: HitTestBehavior.opaque,
                onTap: () => Navigator.of(context).pop(),
                child: Padding(
                  padding: const EdgeInsets.all(4),
                  child: VerdorIcon(
                    VerdorIconKind.close,
                    size: 17,
                    color: t.mutedForeground,
                  ),
                ),
              ),
          ],
        ),
        const SizedBox(height: 16),
        Text(
          '登录幽篁中继，远程掌控你的电脑',
          style: TextStyle(
            fontSize: 18,
            fontWeight: FontWeight.w700,
            color: t.foreground,
          ),
        ),
        const SizedBox(height: 6),
        Text(
          '通过浏览器安全授权接入名下电脑节点，所有指令与代码变更均在端到端加密通道中传输。',
          style: TextStyle(
            fontSize: 13,
            height: 1.55,
            color: t.mutedForeground,
          ),
        ),
        const SizedBox(height: 18),
        if (state.authError != null) ...<Widget>[
          Container(
            width: double.infinity,
            padding: const EdgeInsets.all(11),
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
                    state.authError!,
                    style: TextStyle(
                      fontSize: 12.5,
                      height: 1.45,
                      color: t.destructive,
                    ),
                  ),
                ),
              ],
            ),
          ),
          const SizedBox(height: 14),
        ],
        if (state.pendingOAuth != null)
          _buildPendingOAuthPanel(t, state, notifier)
        else if (state.mfaChallengeToken != null)
          _buildMfaPanel(t, state, notifier)
        else
          _buildPrimaryLoginPanel(context, t, state, notifier),
      ],
    );
  }

  Widget _buildPrimaryLoginPanel(
    BuildContext context,
    PaperInkTokens t,
    MobileWorkspaceState state,
    MobileWorkspaceNotifier notifier,
  ) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: <Widget>[
        _LabeledPaperInput(
          tokens: t,
          label: '中继服务器地址',
          placeholder: '例如 https://hub.verdor.dev',
          controller: _hubUrlCtrl,
        ),
        const SizedBox(height: 10),
        GestureDetector(
          behavior: HitTestBehavior.opaque,
          onTap: () =>
              setState(() => _useLoopbackCallback = !_useLoopbackCallback),
          child: Container(
            padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 10),
            decoration: BoxDecoration(
              color: _useLoopbackCallback ? t.emphasisSoft : t.sidebar,
              borderRadius: BorderRadius.circular(MobileRadii.ctrl),
              border: Border.all(
                color: _useLoopbackCallback
                    ? t.emphasis.withValues(alpha: 0.35)
                    : t.border,
              ),
            ),
            child: Row(
              children: <Widget>[
                VerdorIcon(
                  VerdorIconKind.globe,
                  size: 15,
                  color: t.emphasis,
                ),
                const SizedBox(width: 10),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: <Widget>[
                      Text(
                        _useLoopbackCallback
                            ? '使用本机回环回调（127.0.0.1）'
                            : '使用应用深链自动回跳',
                        style: TextStyle(
                          fontSize: 13,
                          fontWeight: _useLoopbackCallback
                              ? FontWeight.w600
                              : FontWeight.w500,
                          color: _useLoopbackCallback
                              ? t.emphasis
                              : t.foreground,
                        ),
                      ),
                      const SizedBox(height: 1),
                      Text(
                        _useLoopbackCallback
                            ? '适合局域网调试或本机同步验证'
                            : '手机浏览器确认后自动切回幽篁',
                        style: TextStyle(
                          fontSize: 11.5,
                          color: t.mutedForeground,
                        ),
                      ),
                    ],
                  ),
                ),
                Text(
                  '切换',
                  style: TextStyle(
                    fontSize: 12.5,
                    fontWeight: FontWeight.w600,
                    color: t.emphasis,
                  ),
                ),
              ],
            ),
          ),
        ),
        const SizedBox(height: 16),
        GestureDetector(
          behavior: HitTestBehavior.opaque,
          onTap: state.authBusy
              ? null
              : () => notifier.startHubOAuthLogin(
                    hubUrlInput: _hubUrlCtrl.text,
                    useLoopbackCallback: _useLoopbackCallback,
                  ),
          child: Container(
            width: double.infinity,
            height: 44,
            alignment: Alignment.center,
            decoration: BoxDecoration(
              color: state.authBusy ? t.secondary : t.primary,
              borderRadius: BorderRadius.circular(MobileRadii.pill),
            ),
            child: Text(
              state.authBusy ? '正在准备安全授权...' : '前往浏览器完成授权登录',
              style: TextStyle(
                fontSize: 14,
                fontWeight: FontWeight.w600,
                color: state.authBusy ? t.mutedForeground : t.primaryForeground,
              ),
            ),
          ),
        ),
        const SizedBox(height: 16),
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: <Widget>[
            GestureDetector(
              behavior: HitTestBehavior.opaque,
              onTap: () =>
                  setState(() => _showPasswordFallback = !_showPasswordFallback),
              child: Row(
                mainAxisSize: MainAxisSize.min,
                children: <Widget>[
                  Text(
                    _showPasswordFallback ? '收起账号密码登录' : '使用账号密码登录',
                    style: TextStyle(fontSize: 12.5, color: t.mutedForeground),
                  ),
                  const SizedBox(width: 3),
                  VerdorIcon(
                    _showPasswordFallback
                        ? VerdorIconKind.chevronUp
                        : VerdorIconKind.chevronDown,
                    size: 13.5,
                    color: t.mutedForeground,
                  ),
                ],
              ),
            ),
            if (!widget.isModal)
              GestureDetector(
                behavior: HitTestBehavior.opaque,
                onTap: () => showHeadlessPopover<void>(
                  context: context,
                  tokens: t,
                  builder: (_) => ScanOrConnectPopover(tokens: t),
                ),
                child: Row(
                  mainAxisSize: MainAxisSize.min,
                  children: <Widget>[
                    Text(
                      '扫码或直连配对',
                      style: TextStyle(
                        fontSize: 12.5,
                        fontWeight: FontWeight.w600,
                        color: t.emphasis,
                      ),
                    ),
                    const SizedBox(width: 2),
                    VerdorIcon(
                      VerdorIconKind.chevronRight,
                      size: 13.5,
                      color: t.emphasis,
                    ),
                  ],
                ),
              ),
          ],
        ),
        if (_showPasswordFallback) ...<Widget>[
          const SizedBox(height: 12),
          Container(
            padding: const EdgeInsets.all(14),
            decoration: BoxDecoration(
              color: t.sidebar,
              borderRadius: BorderRadius.circular(MobileRadii.card),
              border: Border.all(color: t.border),
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: <Widget>[
                _LabeledPaperInput(
                  tokens: t,
                  label: '账号用户名',
                  placeholder: '输入中继登录账号',
                  controller: _usernameCtrl,
                ),
                const SizedBox(height: 10),
                _LabeledPaperInput(
                  tokens: t,
                  label: '登录密码',
                  placeholder: '输入账号密码',
                  controller: _passwordCtrl,
                  obscureText: true,
                ),
                const SizedBox(height: 12),
                GestureDetector(
                  behavior: HitTestBehavior.opaque,
                  onTap: state.authBusy
                      ? null
                      : () => notifier.loginHubWithPassword(
                            hubUrlInput: _hubUrlCtrl.text,
                            username: _usernameCtrl.text,
                            password: _passwordCtrl.text,
                          ),
                  child: Container(
                    width: double.infinity,
                    height: 40,
                    alignment: Alignment.center,
                    decoration: BoxDecoration(
                      color: t.primary,
                      borderRadius: BorderRadius.circular(MobileRadii.pill),
                    ),
                    child: Text(
                      state.authBusy ? '正在验证...' : '账号密码登录',
                      style: TextStyle(
                        fontSize: 13.5,
                        fontWeight: FontWeight.w600,
                        color: t.primaryForeground,
                      ),
                    ),
                  ),
                ),
              ],
            ),
          ),
        ],
      ],
    );
  }

  Widget _buildPendingOAuthPanel(
    PaperInkTokens t,
    MobileWorkspaceState state,
    MobileWorkspaceNotifier notifier,
  ) {
    final pending = state.pendingOAuth!;
    return Container(
      padding: const EdgeInsets.all(14),
      decoration: BoxDecoration(
        color: t.sidebar,
        borderRadius: BorderRadius.circular(MobileRadii.card),
        border: Border.all(color: t.border),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: <Widget>[
          Text(
            '等待浏览器完成授权',
            style: TextStyle(
              fontSize: 15,
              fontWeight: FontWeight.w700,
              color: t.foreground,
            ),
          ),
          const SizedBox(height: 6),
          Text(
            '请在系统浏览器中登录并点击「允许接入」。完成后会自动切回幽篁；若未自动跳转，可将回调链接或授权码粘贴在下方完成登录。',
            style: TextStyle(
              fontSize: 12.5,
              height: 1.55,
              color: t.mutedForeground,
            ),
          ),
          const SizedBox(height: 12),
          Row(
            children: <Widget>[
              Expanded(
                child: GestureDetector(
                  behavior: HitTestBehavior.opaque,
                  onTap: () => ref
                      .read(mobileRuntimeServicesProvider)
                      .systemLink
                      .openExternalUrl(pending.authorizeUrl),
                  child: Container(
                    height: 36,
                    alignment: Alignment.center,
                    decoration: BoxDecoration(
                      color: t.card,
                      borderRadius: BorderRadius.circular(MobileRadii.pill),
                      border: Border.all(color: t.border),
                    ),
                    child: Row(
                      mainAxisSize: MainAxisSize.min,
                      children: <Widget>[
                        VerdorIcon(
                          VerdorIconKind.globe,
                          size: 13.5,
                          color: t.foreground,
                        ),
                        const SizedBox(width: 5),
                        Text(
                          '重新打开浏览器',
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
              ),
              const SizedBox(width: 8),
              Expanded(
                child: GestureDetector(
                  behavior: HitTestBehavior.opaque,
                  onTap: () async {
                    await Clipboard.setData(
                      ClipboardData(text: pending.authorizeUrl),
                    );
                    if (mounted) {
                      setState(() => _copiedAuthorizeUrl = true);
                    }
                  },
                  child: Container(
                    height: 36,
                    alignment: Alignment.center,
                    decoration: BoxDecoration(
                      color: _copiedAuthorizeUrl ? t.doneSoft : t.emphasisSoft,
                      borderRadius: BorderRadius.circular(MobileRadii.pill),
                      border: Border.all(
                        color: _copiedAuthorizeUrl
                            ? t.done.withValues(alpha: 0.35)
                            : t.emphasis.withValues(alpha: 0.3),
                      ),
                    ),
                    child: Row(
                      mainAxisSize: MainAxisSize.min,
                      children: <Widget>[
                        VerdorIcon(
                          _copiedAuthorizeUrl
                              ? VerdorIconKind.check
                              : VerdorIconKind.copy,
                          size: 13.5,
                          color: _copiedAuthorizeUrl ? t.done : t.emphasis,
                        ),
                        const SizedBox(width: 5),
                        Text(
                          _copiedAuthorizeUrl ? '已复制链接' : '复制授权链接',
                          style: TextStyle(
                            fontSize: 12.5,
                            fontWeight: FontWeight.w500,
                            color: _copiedAuthorizeUrl ? t.done : t.emphasis,
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
              ),
            ],
          ),
          const SizedBox(height: 14),
          _LabeledPaperInput(
            tokens: t,
            label: '手动粘贴回调链接或授权码',
            placeholder: 'verdor://oauth/callback?code=... 或授权码',
            controller: _manualCallbackCtrl,
          ),
          const SizedBox(height: 12),
          Row(
            children: <Widget>[
              Expanded(
                child: GestureDetector(
                  behavior: HitTestBehavior.opaque,
                  onTap: state.authBusy
                      ? null
                      : () => notifier.completeHubOAuthWithInput(
                            _manualCallbackCtrl.text,
                          ),
                  child: Container(
                    height: 40,
                    alignment: Alignment.center,
                    decoration: BoxDecoration(
                      color: t.primary,
                      borderRadius: BorderRadius.circular(MobileRadii.pill),
                    ),
                    child: Text(
                      state.authBusy ? '正在完成登录...' : '完成登录',
                      style: TextStyle(
                        fontSize: 13.5,
                        fontWeight: FontWeight.w600,
                        color: t.primaryForeground,
                      ),
                    ),
                  ),
                ),
              ),
              const SizedBox(width: 8),
              GestureDetector(
                behavior: HitTestBehavior.opaque,
                onTap: notifier.cancelPendingOAuth,
                child: Container(
                  height: 40,
                  padding: const EdgeInsets.symmetric(horizontal: 16),
                  alignment: Alignment.center,
                  decoration: BoxDecoration(
                    color: t.card,
                    borderRadius: BorderRadius.circular(MobileRadii.pill),
                    border: Border.all(color: t.border),
                  ),
                  child: Text(
                    '取消',
                    style: TextStyle(fontSize: 13, color: t.mutedForeground),
                  ),
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }

  Widget _buildMfaPanel(
    PaperInkTokens t,
    MobileWorkspaceState state,
    MobileWorkspaceNotifier notifier,
  ) {
    return Container(
      padding: const EdgeInsets.all(14),
      decoration: BoxDecoration(
        color: t.sidebar,
        borderRadius: BorderRadius.circular(MobileRadii.card),
        border: Border.all(color: t.border),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: <Widget>[
          Row(
            children: <Widget>[
              VerdorIcon(
                VerdorIconKind.shield,
                size: 16,
                color: t.emphasis,
              ),
              const SizedBox(width: 7),
              Text(
                '需要两步验证',
                style: TextStyle(
                  fontSize: 15,
                  fontWeight: FontWeight.w700,
                  color: t.foreground,
                ),
              ),
            ],
          ),
          const SizedBox(height: 6),
          Text(
            '请输入身份验证器中的 6 位动态码，以完成「${state.mfaPendingUsername ?? ''}」的安全登录。',
            style: TextStyle(
              fontSize: 12.5,
              height: 1.5,
              color: t.mutedForeground,
            ),
          ),
          const SizedBox(height: 12),
          _LabeledPaperInput(
            tokens: t,
            label: '6 位动态码',
            placeholder: '123456',
            controller: _mfaCodeCtrl,
          ),
          const SizedBox(height: 12),
          GestureDetector(
            behavior: HitTestBehavior.opaque,
            onTap: state.authBusy
                ? null
                : () => notifier.submitHubMfaCode(_mfaCodeCtrl.text),
            child: Container(
              width: double.infinity,
              height: 42,
              alignment: Alignment.center,
              decoration: BoxDecoration(
                color: t.primary,
                borderRadius: BorderRadius.circular(MobileRadii.pill),
              ),
              child: Text(
                state.authBusy ? '正在验证...' : '验证并登录',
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

class _LabeledPaperInput extends StatefulWidget {
  const _LabeledPaperInput({
    required this.tokens,
    required this.label,
    required this.placeholder,
    required this.controller,
    this.obscureText = false,
  });

  final PaperInkTokens tokens;
  final String label;
  final String placeholder;
  final TextEditingController controller;
  final bool obscureText;

  @override
  State<_LabeledPaperInput> createState() => _LabeledPaperInputState();
}

class _LabeledPaperInputState extends State<_LabeledPaperInput> {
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
            color: t.mutedForeground,
          ),
        ),
        const SizedBox(height: 5),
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
