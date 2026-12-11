/// `VerdorHub` OAuth2（PKCE S256）登录主视图与账密/MFA 备选面板。
///
/// 依据 `design/0018` 与 `spec/0007`：
/// - 打开应用且尚未绑定任何 Hub 账号或直连电脑时直接呈现本引导；
/// - 主路径为浏览器 OAuth2 PKCE 安全授权（支持 `verdor://oauth/callback` 深链回跳、
///   本机回环回调与手动粘贴回调地址/授权码兜底）；
/// - 全部采用纯 `flutter/widgets.dart` 构建，零 MD3 依赖。
library;

import 'package:flutter/services.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:verdor_mobile/features/connection/connection_sheets.dart';
import 'package:verdor_mobile/features/workspace_state.dart';
import 'package:verdor_mobile/ui/shell/adaptive_shell.dart';
import 'package:verdor_mobile/ui/theme/native_tokens.dart';

/// `VerdorHub` OAuth2 授权登录页面组件（支持独立首屏与半模态复用）。
class HubLoginView extends ConsumerStatefulWidget {
  /// 构造 Hub 登录视图。
  const HubLoginView({
    super.key,
    required this.tokens,
    this.isModal = false,
  });

  /// 当前主题令牌。
  final NativeTokens tokens;

  /// 是否处于半模态弹出层内（启用关闭按钮并在成功后自动关闭）。
  final bool isModal;

  @override
  ConsumerState<HubLoginView> createState() => _HubLoginViewState();
}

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

    final topPad = widget.isModal ? 12.0 : MediaQuery.paddingOf(context).top + 24;
    final bottomPad = MediaQuery.paddingOf(context).bottom + 24;

    return ColoredBox(
      color: t.canvas,
      child: ListView(
        shrinkWrap: widget.isModal,
        padding: EdgeInsets.fromLTRB(20, topPad, 20, bottomPad),
        children: <Widget>[
          if (widget.isModal) ...<Widget>[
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
            const SizedBox(height: 12),
          ],
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: <Widget>[
              Row(
                children: <Widget>[
                  ClipRRect(
                    borderRadius: BorderRadius.circular(10),
                    child: Image.asset(
                      'assets/icons/verdor-squircle-64.png',
                      width: 32,
                      height: 32,
                    ),
                  ),
                  const SizedBox(width: 10),
                  Text(
                    '幽篁',
                    style: TextStyle(
                      fontSize: 22,
                      fontWeight: FontWeight.w700,
                      color: t.textPrimary,
                    ),
                  ),
                ],
              ),
              if (widget.isModal)
                GestureDetector(
                  onTap: () => Navigator.of(context).pop(),
                  child: Text(
                    '关闭',
                    style: TextStyle(fontSize: 14, color: t.textSecondary),
                  ),
                ),
            ],
          ),
          const SizedBox(height: 18),
          Text(
            '登录幽篁中继，远程掌控你的电脑',
            style: TextStyle(
              fontSize: 20,
              fontWeight: FontWeight.w700,
              color: t.textPrimary,
            ),
          ),
          const SizedBox(height: 6),
          Text(
            '通过安全的 OAuth2 浏览器授权接入你的电脑节点，所有指令与文件变更均在端到端加密通道中传输。',
            style: TextStyle(fontSize: 13.5, height: 1.55, color: t.textSecondary),
          ),
          const SizedBox(height: 20),

          if (state.authError != null) ...<Widget>[
            Container(
              padding: const EdgeInsets.all(12),
              decoration: BoxDecoration(
                color: t.dangerSoft,
                borderRadius: BorderRadius.circular(14),
              ),
              child: Text(
                state.authError!,
                style: TextStyle(fontSize: 13, height: 1.45, color: t.danger),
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
      ),
    );
  }

  Widget _buildPrimaryLoginPanel(
    BuildContext context,
    NativeTokens t,
    MobileWorkspaceState state,
    MobileWorkspaceNotifier notifier,
  ) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: <Widget>[
        _LabeledTextInput(
          tokens: t,
          label: '中继服务器地址',
          placeholder: '例如 https://hub.verdor.dev 或 http://127.0.0.1:8080',
          controller: _hubUrlCtrl,
        ),
        const SizedBox(height: 12),
        GestureDetector(
          onTap: () =>
              setState(() => _useLoopbackCallback = !_useLoopbackCallback),
          child: Container(
            padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 10),
            decoration: BoxDecoration(
              color: t.surface,
              borderRadius: BorderRadius.circular(12),
            ),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: <Widget>[
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: <Widget>[
                      Text(
                        _useLoopbackCallback
                            ? '使用本机回环回调（127.0.0.1）'
                            : '使用应用深链自动回跳（verdor://）',
                        style: TextStyle(
                          fontSize: 13,
                          fontWeight: FontWeight.w500,
                          color: t.textPrimary,
                        ),
                      ),
                      Text(
                        _useLoopbackCallback
                            ? '适合本地开发或电脑同步联调'
                            : '手机浏览器确认后自动切回本应用',
                        style: TextStyle(fontSize: 11.5, color: t.textSecondary),
                      ),
                    ],
                  ),
                ),
                Text(
                  '切换',
                  style: TextStyle(
                    fontSize: 12.5,
                    fontWeight: FontWeight.w600,
                    color: t.accentText,
                  ),
                ),
              ],
            ),
          ),
        ),
        const SizedBox(height: 16),
        GestureDetector(
          onTap: state.authBusy
              ? null
              : () => notifier.startHubOAuthLogin(
                    hubUrlInput: _hubUrlCtrl.text,
                    useLoopbackCallback: _useLoopbackCallback,
                  ),
          child: Container(
            width: double.infinity,
            height: 46,
            alignment: Alignment.center,
            decoration: BoxDecoration(
              color: state.authBusy ? t.surfaceStrong : t.primaryActionBg,
              borderRadius: BorderRadius.circular(999),
            ),
            child: Text(
              state.authBusy ? '正在准备安全授权...' : '前往浏览器完成 OAuth2 登录',
              style: TextStyle(
                fontSize: 14.5,
                fontWeight: FontWeight.w600,
                color: state.authBusy ? t.textSecondary : t.primaryActionFg,
              ),
            ),
          ),
        ),
        const SizedBox(height: 18),
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: <Widget>[
            GestureDetector(
              onTap: () =>
                  setState(() => _showPasswordFallback = !_showPasswordFallback),
              child: Text(
                _showPasswordFallback ? '收起账号密码登录 ▲' : '使用账号密码直接登录 ▼',
                style: TextStyle(fontSize: 12.5, color: t.textSecondary),
              ),
            ),
            if (!widget.isModal)
              GestureDetector(
                onTap: () => showAdaptiveWorkspaceSheet(
                  context: context,
                  tokens: t,
                  builder: (_) => PairDeviceSheet(
                    tokens: t,
                    onSubmit: notifier.addDevice,
                  ),
                ),
                child: Text(
                  '局域网地址直连 ›',
                  style: TextStyle(
                    fontSize: 12.5,
                    fontWeight: FontWeight.w600,
                    color: t.accentText,
                  ),
                ),
              ),
          ],
        ),
        if (_showPasswordFallback) ...<Widget>[
          const SizedBox(height: 12),
          Container(
            padding: const EdgeInsets.all(14),
            decoration: BoxDecoration(
              color: t.surface,
              borderRadius: BorderRadius.circular(18),
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: <Widget>[
                _LabeledTextInput(
                  tokens: t,
                  label: '账号用户名',
                  placeholder: '输入中继登录账号',
                  controller: _usernameCtrl,
                  fillColor: t.canvas,
                ),
                const SizedBox(height: 10),
                _LabeledTextInput(
                  tokens: t,
                  label: '登录密码',
                  placeholder: '输入账号密码',
                  controller: _passwordCtrl,
                  obscureText: true,
                  fillColor: t.canvas,
                ),
                const SizedBox(height: 12),
                GestureDetector(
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
                      color: t.accent,
                      borderRadius: BorderRadius.circular(999),
                    ),
                    child: Text(
                      state.authBusy ? '正在验证...' : '账号密码登录',
                      style: const TextStyle(
                        fontSize: 13.5,
                        fontWeight: FontWeight.w600,
                        color: Color(0xFFFFFFFF),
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
    NativeTokens t,
    MobileWorkspaceState state,
    MobileWorkspaceNotifier notifier,
  ) {
    final pending = state.pendingOAuth!;
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: t.surface,
        borderRadius: BorderRadius.circular(18),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: <Widget>[
          Text(
            '等待浏览器完成授权',
            style: TextStyle(
              fontSize: 15.5,
              fontWeight: FontWeight.w700,
              color: t.textPrimary,
            ),
          ),
          const SizedBox(height: 6),
          Text(
            '请在系统浏览器中登录账号并点击「允许接入」。完成后页面会自动切回本应用；若未自动跳转，可将浏览器回调链接或授权码粘贴在下方完成登录。',
            style: TextStyle(fontSize: 13, height: 1.55, color: t.textSecondary),
          ),
          const SizedBox(height: 12),
          Row(
            children: <Widget>[
              Expanded(
                child: GestureDetector(
                  onTap: () => ref
                      .read(mobileRuntimeServicesProvider)
                      .systemLink
                      .openExternalUrl(pending.authorizeUrl),
                  child: Container(
                    height: 36,
                    alignment: Alignment.center,
                    decoration: BoxDecoration(
                      color: t.canvas,
                      borderRadius: BorderRadius.circular(999),
                    ),
                    child: Text(
                      '重新打开浏览器',
                      style: TextStyle(
                        fontSize: 12.5,
                        fontWeight: FontWeight.w600,
                        color: t.textPrimary,
                      ),
                    ),
                  ),
                ),
              ),
              const SizedBox(width: 8),
              Expanded(
                child: GestureDetector(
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
                      color: t.canvas,
                      borderRadius: BorderRadius.circular(999),
                    ),
                    child: Text(
                      _copiedAuthorizeUrl ? '已复制授权链接' : '复制授权链接',
                      style: TextStyle(
                        fontSize: 12.5,
                        fontWeight: FontWeight.w500,
                        color: t.accentText,
                      ),
                    ),
                  ),
                ),
              ),
            ],
          ),
          const SizedBox(height: 14),
          _LabeledTextInput(
            tokens: t,
            label: '手动粘贴回调链接或授权码（兜底）',
            placeholder: 'verdor://oauth/callback?code=... 或 vhuba_...',
            controller: _manualCallbackCtrl,
            fillColor: t.canvas,
          ),
          const SizedBox(height: 12),
          Row(
            children: <Widget>[
              Expanded(
                child: GestureDetector(
                  onTap: state.authBusy
                      ? null
                      : () => notifier.completeHubOAuthWithInput(
                            _manualCallbackCtrl.text,
                          ),
                  child: Container(
                    height: 42,
                    alignment: Alignment.center,
                    decoration: BoxDecoration(
                      color: t.primaryActionBg,
                      borderRadius: BorderRadius.circular(999),
                    ),
                    child: Text(
                      state.authBusy ? '正在兑换凭据...' : '完成登录',
                      style: TextStyle(
                        fontSize: 13.5,
                        fontWeight: FontWeight.w600,
                        color: t.primaryActionFg,
                      ),
                    ),
                  ),
                ),
              ),
              const SizedBox(width: 10),
              GestureDetector(
                onTap: notifier.cancelPendingOAuth,
                child: Container(
                  height: 42,
                  padding: const EdgeInsets.symmetric(horizontal: 16),
                  alignment: Alignment.center,
                  decoration: BoxDecoration(
                    color: t.canvas,
                    borderRadius: BorderRadius.circular(999),
                  ),
                  child: Text(
                    '取消',
                    style: TextStyle(fontSize: 13, color: t.textSecondary),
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
    NativeTokens t,
    MobileWorkspaceState state,
    MobileWorkspaceNotifier notifier,
  ) {
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: t.surface,
        borderRadius: BorderRadius.circular(18),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: <Widget>[
          Text(
            '需要两步验证',
            style: TextStyle(
              fontSize: 15.5,
              fontWeight: FontWeight.w700,
              color: t.textPrimary,
            ),
          ),
          const SizedBox(height: 6),
          Text(
            '请输入身份验证器中的 6 位动态码，以完成「${state.mfaPendingUsername ?? ''}」的安全登录。',
            style: TextStyle(fontSize: 13, color: t.textSecondary),
          ),
          const SizedBox(height: 12),
          _LabeledTextInput(
            tokens: t,
            label: '6 位动态码',
            placeholder: '123456',
            controller: _mfaCodeCtrl,
            fillColor: t.canvas,
          ),
          const SizedBox(height: 12),
          GestureDetector(
            onTap: state.authBusy
                ? null
                : () => notifier.submitHubMfaCode(_mfaCodeCtrl.text),
            child: Container(
              width: double.infinity,
              height: 42,
              alignment: Alignment.center,
              decoration: BoxDecoration(
                color: t.primaryActionBg,
                borderRadius: BorderRadius.circular(999),
              ),
              child: Text(
                state.authBusy ? '正在验证...' : '验证并登录',
                style: TextStyle(
                  fontSize: 14,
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

class _LabeledTextInput extends StatefulWidget {
  const _LabeledTextInput({
    required this.tokens,
    required this.label,
    required this.placeholder,
    required this.controller,
    this.obscureText = false,
    this.fillColor,
  });

  final NativeTokens tokens;
  final String label;
  final String placeholder;
  final TextEditingController controller;
  final bool obscureText;
  final Color? fillColor;

  @override
  State<_LabeledTextInput> createState() => _LabeledTextInputState();
}

class _LabeledTextInputState extends State<_LabeledTextInput> {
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
              color: widget.fillColor ?? t.surface,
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
                  obscureText: widget.obscureText,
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
