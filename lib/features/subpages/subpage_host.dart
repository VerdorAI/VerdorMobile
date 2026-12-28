/// 独立二级全屏页宿主（`/projects` · `/usage` · `/settings`）。
///
/// 依据 `design/0018`、`design/0047`、`design/0083`、`spec/0007` 与 `spec/0013`：
/// 提供统一双配色四态（`design/0083`）顶栏（左上返回、居中标题、右上扫码与配对入口）、三段式分栏切换器
/// 及 `PopScope` 返回兼容承载 [ProjectsPage]、[UsagePage] 与 [SettingsPage]。
library;

import 'dart:async';

import 'package:flutter/widgets.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:verdor_mobile/features/connection/connection_sheets.dart';
import 'package:verdor_mobile/features/subpages/projects_page.dart';
import 'package:verdor_mobile/features/subpages/settings_page.dart';
import 'package:verdor_mobile/features/subpages/usage_page.dart';
import 'package:verdor_mobile/features/workspace_state.dart';
import 'package:verdor_mobile/ui/icons/verdor_icons.dart';
import 'package:verdor_mobile/ui/overlays/headless_popover.dart';
import 'package:verdor_mobile/ui/shell/adaptive_shell.dart';
import 'package:verdor_mobile/ui/theme/paper_ink_tokens.dart';

/// 独立二级全屏页分栏标识。
enum SubpageSection {
  /// 已登记项目库与独立工作目录。
  projects,

  /// 智能体订阅配额与 7 日用量。
  usage,

  /// 账号、我的电脑、外观与原生安全设置。
  settings,
}

/// 统一二级全屏页导航宿主。
///
/// 需位于 [ProviderScope] 与路由导航树内；顶部扫码入口支持原生扫码、
/// `verdor://` 链接解析与手动局域网直连闭环。
class SubpageHost extends ConsumerWidget {
  /// 构造二级全屏页宿主。
  const SubpageHost({
    super.key,
    required this.tokens,
    required this.shellStyle,
    required this.activeSection,
    required this.onSwitchSection,
    required this.onBack,
    required this.onOpenMachine,
  });

  /// 当前双配色四态（`design/0083`）主题令牌。
  final PaperInkTokens tokens;

  /// 当前平台壳层策略。
  final AdaptiveShellStyle shellStyle;

  /// 当前活跃二级分栏。
  final SubpageSection activeSection;

  /// 切换分段器分栏回调。
  final ValueChanged<SubpageSection> onSwitchSection;

  /// 返回上一页回调。
  final VoidCallback onBack;

  /// 从项目或设置直达电脑工作区回调。
  final void Function(String deviceId, {String? sessionId}) onOpenMachine;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final t = tokens;
    final title = switch (activeSection) {
      SubpageSection.projects => '项目',
      SubpageSection.usage => '用量',
      SubpageSection.settings => '设置与设备',
    };

    return PopScope(
      canPop: true,
      child: ColoredBox(
        color: t.background,
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: <Widget>[
            SafeArea(
              bottom: false,
              child: Padding(
                padding: const EdgeInsets.fromLTRB(16, 6, 16, 10),
                child: Row(
                  children: <Widget>[
                    GestureDetector(
                      key: const ValueKey<String>('subpage_back_button'),
                      behavior: HitTestBehavior.opaque,
                      onTap: onBack,
                      child: Container(
                        width: 34,
                        height: 34,
                        alignment: Alignment.center,
                        decoration: BoxDecoration(
                          color: t.secondary,
                          borderRadius: BorderRadius.circular(MobileRadii.pill),
                        ),
                        child: VerdorIcon(
                          VerdorIconKind.chevronLeft,
                          size: 18,
                          color: t.foreground,
                        ),
                      ),
                    ),
                    Expanded(
                      child: Text(
                        title,
                        textAlign: TextAlign.center,
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
                        style: TextStyle(
                          fontSize: 15.5,
                          fontWeight: FontWeight.w600,
                          color: t.foreground,
                        ),
                      ),
                    ),
                    GestureDetector(
                      key: const ValueKey<String>('subpage_scan_button'),
                      behavior: HitTestBehavior.opaque,
                      onTap: () => _openScanAndPairPopover(context, ref),
                      child: Container(
                        width: 34,
                        height: 34,
                        alignment: Alignment.center,
                        decoration: BoxDecoration(
                          color: t.secondary,
                          borderRadius: BorderRadius.circular(MobileRadii.pill),
                        ),
                        child: VerdorIcon(
                          VerdorIconKind.scan,
                          size: 17,
                          color: t.foreground,
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            ),
            Padding(
              padding: const EdgeInsets.fromLTRB(16, 0, 16, 10),
              child: _buildSectionSwitcher(t),
            ),
            Expanded(
              child: switch (activeSection) {
                SubpageSection.projects => ProjectsPage(
                  tokens: t,
                  onOpenMachine: onOpenMachine,
                ),
                SubpageSection.usage => UsagePage(tokens: t),
                SubpageSection.settings => SettingsPage(
                  tokens: t,
                  shellStyle: shellStyle,
                  onOpenMachine: onOpenMachine,
                ),
              },
            ),
          ],
        ),
      ),
    );
  }

  // ==============================
  // 私有导航分段器与扫码配对浮层
  // ==============================

  Widget _buildSectionSwitcher(PaperInkTokens t) {
    const sections = <(SubpageSection, String)>[
      (SubpageSection.projects, '项目'),
      (SubpageSection.usage, '用量'),
      (SubpageSection.settings, '设置与设备'),
    ];
    return Container(
      padding: const EdgeInsets.all(3),
      decoration: BoxDecoration(
        color: t.segTrack,
        borderRadius: BorderRadius.circular(MobileRadii.ctrl),
      ),
      child: Row(
        children: sections
            .map((entry) {
              final (section, label) = entry;
              final active = activeSection == section;
              return Expanded(
                child: GestureDetector(
                  behavior: HitTestBehavior.opaque,
                  onTap: () {
                    if (!active) {
                      onSwitchSection(section);
                    }
                  },
                  child: Container(
                    height: 32,
                    alignment: Alignment.center,
                    decoration: BoxDecoration(
                      color: active ? t.segThumb : const Color(0x00000000),
                      borderRadius: BorderRadius.circular(MobileRadii.ctrl - 2),
                    ),
                    child: Text(
                      label,
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                      style: TextStyle(
                        fontSize: 12.5,
                        fontWeight: active ? FontWeight.w600 : FontWeight.w500,
                        color: active ? t.foreground : t.mutedForeground,
                      ),
                    ),
                  ),
                ),
              );
            })
            .toList(growable: false),
      ),
    );
  }

  void _openScanAndPairPopover(BuildContext hostContext, WidgetRef ref) {
    final notifier = ref.read(mobileWorkspaceProvider.notifier);
    unawaited(
      showHeadlessPopover<void>(
        context: hostContext,
        tokens: tokens,
        builder: (popCtx) => _ScanAndPairPopover(
          tokens: tokens,
          onScanQr: () => notifier.scanPairingQrAndHandle(),
          onHandleMagicLink: (raw) => notifier.handleMagicLinkInput(raw),
          onOpenManualDirectConnect: () {
            Navigator.of(popCtx).pop();
            if (!hostContext.mounted) {
              return;
            }
            unawaited(
              showHeadlessPopover<void>(
                context: hostContext,
                tokens: tokens,
                themedBuilder: (_, liveTokens) => PairDeviceSheet(
                  tokens: liveTokens,
                  onSubmit: (profile, credential) => unawaited(
                    notifier.addDevice(profile, directCredential: credential),
                  ),
                ),
              ),
            );
          },
        ),
      ),
    );
  }
}

class _ScanAndPairPopover extends StatefulWidget {
  const _ScanAndPairPopover({
    required this.tokens,
    required this.onScanQr,
    required this.onHandleMagicLink,
    required this.onOpenManualDirectConnect,
  });

  final PaperInkTokens tokens; // 当前双配色四态主题令牌。
  final Future<String?> Function() onScanQr; // 拉起原生扫码配对的异步回调。
  final Future<String?> Function(String raw)
  onHandleMagicLink; // 解析并执行魔术链文本的回调。
  final VoidCallback onOpenManualDirectConnect; // 打开手动直连配置浮层的回调。

  @override
  State<_ScanAndPairPopover> createState() => _ScanAndPairPopoverState();
}

class _ScanAndPairPopoverState extends State<_ScanAndPairPopover> {
  final TextEditingController _linkCtrl = TextEditingController();
  final FocusNode _linkFocus = FocusNode();
  bool _busy = false;
  String? _feedbackMessage;
  bool _feedbackIsError = false;

  @override
  void dispose() {
    _linkCtrl.dispose();
    _linkFocus.dispose();
    super.dispose();
  }

  Future<void> _triggerScan() async {
    setState(() {
      _busy = true;
      _feedbackMessage = null;
      _feedbackIsError = false;
    });
    final err = await widget.onScanQr();
    if (!mounted) {
      return;
    }
    if (err != null && err.isNotEmpty) {
      setState(() {
        _busy = false;
        _feedbackMessage = err;
        _feedbackIsError = true;
      });
      return;
    }
    setState(() {
      _busy = false;
      _feedbackMessage = '若当前设备未启动系统扫码，可直接粘贴配对链接或手动添加电脑。';
      _feedbackIsError = false;
    });
  }

  Future<void> _submitMagicLink() async {
    final raw = _linkCtrl.text.trim();
    if (raw.isEmpty) {
      setState(() {
        _feedbackMessage = '请先粘贴 verdor:// 配对或登录链接。';
        _feedbackIsError = true;
      });
      return;
    }
    setState(() {
      _busy = true;
      _feedbackMessage = null;
      _feedbackIsError = false;
    });
    final err = await widget.onHandleMagicLink(raw);
    if (!mounted) {
      return;
    }
    if (err != null && err.isNotEmpty) {
      setState(() {
        _busy = false;
        _feedbackMessage = err;
        _feedbackIsError = true;
      });
      return;
    }
    Navigator.of(context).pop();
  }

  @override
  Widget build(BuildContext context) {
    final t = widget.tokens;
    return Padding(
      padding: const EdgeInsets.all(6),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: <Widget>[
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: <Widget>[
              Text(
                '扫码或添加远端电脑',
                style: TextStyle(
                  fontSize: 15.5,
                  fontWeight: FontWeight.w600,
                  color: t.foreground,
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
          Text(
            '扫描电脑端配对二维码，或粘贴配对链接、填写局域网地址建立安全加密连接。',
            style: TextStyle(
              fontSize: 12.5,
              height: 1.5,
              color: t.mutedForeground,
            ),
          ),
          const SizedBox(height: 12),
          GestureDetector(
            behavior: HitTestBehavior.opaque,
            onTap: _busy ? null : () => unawaited(_triggerScan()),
            child: Container(
              height: 42,
              alignment: Alignment.center,
              decoration: BoxDecoration(
                color: _busy ? t.secondary : t.primary,
                borderRadius: BorderRadius.circular(MobileRadii.ctrl),
              ),
              child: Row(
                mainAxisSize: MainAxisSize.min,
                children: <Widget>[
                  VerdorIcon(
                    VerdorIconKind.scan,
                    size: 16,
                    color: _busy ? t.mutedForeground : t.primaryForeground,
                  ),
                  const SizedBox(width: 7),
                  Text(
                    _busy ? '正在处理...' : '扫描配对二维码',
                    style: TextStyle(
                      fontSize: 13.5,
                      fontWeight: FontWeight.w600,
                      color: _busy ? t.mutedForeground : t.primaryForeground,
                    ),
                  ),
                ],
              ),
            ),
          ),
          const SizedBox(height: 14),
          Text(
            '粘贴配对链接',
            style: TextStyle(
              fontSize: 12,
              fontWeight: FontWeight.w500,
              color: t.mutedForeground,
            ),
          ),
          const SizedBox(height: 6),
          Row(
            children: <Widget>[
              Expanded(
                child: GestureDetector(
                  behavior: HitTestBehavior.opaque,
                  onTap: () => _linkFocus.requestFocus(),
                  child: Container(
                    height: 40,
                    padding: const EdgeInsets.symmetric(horizontal: 11),
                    alignment: Alignment.centerLeft,
                    decoration: BoxDecoration(
                      color: t.sidebar,
                      borderRadius: BorderRadius.circular(MobileRadii.ctrl),
                      border: Border.all(color: t.input),
                    ),
                    child: Stack(
                      alignment: Alignment.centerLeft,
                      children: <Widget>[
                        ValueListenableBuilder<TextEditingValue>(
                          valueListenable: _linkCtrl,
                          builder: (_, val, _) {
                            if (val.text.isNotEmpty) {
                              return const SizedBox.shrink();
                            }
                            return Text(
                              'verdor://connect?mode=direct&...',
                              maxLines: 1,
                              overflow: TextOverflow.ellipsis,
                              style: TextStyle(
                                fontSize: 12.5,
                                color: t.mutedForeground,
                              ),
                            );
                          },
                        ),
                        EditableText(
                          controller: _linkCtrl,
                          focusNode: _linkFocus,
                          style: TextStyle(
                            fontSize: 12.5,
                            fontFamily: 'monospace',
                            color: t.foreground,
                          ),
                          cursorColor: t.primary,
                          backgroundCursorColor: t.border,
                          selectionColor: t.emphasisSoft,
                          onSubmitted: (_) => unawaited(_submitMagicLink()),
                        ),
                      ],
                    ),
                  ),
                ),
              ),
              const SizedBox(width: 8),
              GestureDetector(
                behavior: HitTestBehavior.opaque,
                onTap: _busy ? null : () => unawaited(_submitMagicLink()),
                child: Container(
                  height: 40,
                  padding: const EdgeInsets.symmetric(horizontal: 12),
                  alignment: Alignment.center,
                  decoration: BoxDecoration(
                    color: t.secondary,
                    borderRadius: BorderRadius.circular(MobileRadii.ctrl),
                  ),
                  child: Text(
                    '接入',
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
          if (_feedbackMessage != null) ...<Widget>[
            const SizedBox(height: 10),
            Container(
              padding: const EdgeInsets.symmetric(horizontal: 11, vertical: 8),
              decoration: BoxDecoration(
                color: _feedbackIsError ? t.destructiveSoft : t.sidebar,
                borderRadius: BorderRadius.circular(MobileRadii.ctrl),
              ),
              child: Text(
                _feedbackMessage!,
                style: TextStyle(
                  fontSize: 12,
                  height: 1.45,
                  color: _feedbackIsError ? t.destructive : t.mutedForeground,
                ),
              ),
            ),
          ],
          const SizedBox(height: 12),
          Container(height: 1, color: t.borderSubtle),
          const SizedBox(height: 10),
          GestureDetector(
            behavior: HitTestBehavior.opaque,
            onTap: widget.onOpenManualDirectConnect,
            child: Container(
              padding: const EdgeInsets.symmetric(horizontal: 11, vertical: 10),
              decoration: BoxDecoration(
                color: t.sidebar,
                borderRadius: BorderRadius.circular(MobileRadii.ctrl),
              ),
              child: Row(
                children: <Widget>[
                  VerdorIcon(
                    VerdorIconKind.laptop,
                    size: 16,
                    color: t.emphasis,
                  ),
                  const SizedBox(width: 9),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: <Widget>[
                        Text(
                          '手动添加局域网直连电脑',
                          style: TextStyle(
                            fontSize: 13,
                            fontWeight: FontWeight.w600,
                            color: t.foreground,
                          ),
                        ),
                        const SizedBox(height: 1),
                        Text(
                          '填写主机地址与 SHA-256 证书指纹建立加密直连',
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
    );
  }
}
