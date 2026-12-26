/// `[MOB-06]` 双配色四态主题偏好冷启异步水合防回滚竞态与无头浮层动态换肤回归测试（`<= 400` 行）。
library;

import 'dart:async';
import 'dart:convert';

import 'package:flutter/widgets.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:verdor_mobile/app/app.dart';
import 'package:verdor_mobile/domain/workspace/mobile_domain_models.dart';
import 'package:verdor_mobile/features/state/preferences_state.dart';
import 'package:verdor_mobile/features/workspace_state.dart';
import 'package:verdor_mobile/platform/platform_ports.dart';
import 'package:verdor_mobile/transport/transport_contracts.dart';
import 'package:verdor_mobile/ui/overlays/headless_popover.dart';
import 'package:verdor_mobile/ui/shell/adaptive_shell.dart';
import 'package:verdor_mobile/ui/theme/paper_ink_tokens.dart';

import 'test_hub_daemon_harness.dart';

void main() {
  test('MOB-06：冷启迟到异步 _hydrate 不回滚用户已触发的主题切换，且保留未修改历史字段', () async {
    final delayedStorage = _DelayedReadSecureStorage(
      initialValue: jsonEncode(<String, dynamic>{
        'themePreference': 'light',
        'colorPalette': 'moon',
        'reviewedFileKeys': <String>['d1|/repo|a.dart|111'],
      }),
    );
    final baseServices = createTestRuntimeServices(
      deepLinkStream: const Stream<String>.empty(),
      onOpenExternalUrl: (_) async => true,
    );
    final customServices = MobileRuntimeServices(
      storage: delayedStorage,
      biometric: baseServices.biometric,
      systemLink: baseServices.systemLink,
      oauthService: baseServices.oauthService,
      trustStore: TofuTrustStore(delayedStorage),
      connectionManager: baseServices.connectionManager,
    );
    final container = ProviderContainer(
      overrides: [
        mobileRuntimeServicesProvider.overrideWithValue(customServices),
      ],
    );
    addTearDown(container.dispose);

    // 触发 build() 启动异步 _hydrate()（此时首次存储读取挂起）
    expect(
      container.read(mobilePreferencesProvider).themePreference,
      ThemePreference.system,
    );

    // 用户在冷启水合完成前主动切到深色
    await container
        .read(mobilePreferencesProvider.notifier)
        .setThemePreference(ThemePreference.dark);
    expect(
      container.read(mobilePreferencesProvider).themePreference,
      ThemePreference.dark,
    );

    // 放行迟到的冷启读取：dirty 字段保持 dark，未触碰的 colorPalette 与 reviewedFileKeys 正常合并水合
    delayedStorage.releaseInitialRead();
    await Future<void>.delayed(const Duration(milliseconds: 30));

    final finalPrefs = container.read(mobilePreferencesProvider);
    expect(finalPrefs.themePreference, ThemePreference.dark);
    expect(finalPrefs.colorPalette, ColorPalette.moon);
    expect(finalPrefs.reviewedFileKeys, contains('d1|/repo|a.dart|111'));
  });

  testWidgets('MOB-06：无头浮层打开期间切换系统深浅色与配色时遮罩 scrim 与卡片实时同步换肤', (
    tester,
  ) async {
    tester.platformDispatcher.platformBrightnessTestValue = Brightness.light;
    addTearDown(tester.platformDispatcher.clearPlatformBrightnessTestValue);
    tester.view.physicalSize = const Size(390, 844);
    tester.view.devicePixelRatio = 1.0;
    addTearDown(tester.view.reset);

    final services = createTestRuntimeServices(
      deepLinkStream: const Stream<String>.empty(),
      onOpenExternalUrl: (_) async => true,
    );
    await tester.pumpWidget(
      ProviderScope(
        overrides: [mobileRuntimeServicesProvider.overrideWithValue(services)],
        child: const VerdorMobileApp(
          shellStyleOverride: AdaptiveShellStyle.harmonyNative,
        ),
      ),
    );
    await tester.pumpAndSettle();

    // 1. 打开扫码/直连无头浮层（showHeadlessPopover），验证系统亮暗切换时遮罩与卡片实时换肤
    await tester.tap(find.byKey(const ValueKey<String>('hub_scan_button')));
    await tester.pumpAndSettle();

    final headlessScrimFinder = find.descendant(
      of: find.byKey(const ValueKey<String>('headless_popover_scrim')),
      matching: find.byType(ColoredBox),
    );
    expect(
      tester.widget<ColoredBox>(headlessScrimFinder).color,
      VerdorThemeTokens.qinqiLight.scrim,
    );
    expect(
      tester
          .widget<HeadlessPopoverShell>(find.byType(HeadlessPopoverShell))
          .tokens,
      same(VerdorThemeTokens.qinqiLight),
    );

    tester.platformDispatcher.platformBrightnessTestValue = Brightness.dark;
    await tester.pumpAndSettle();

    expect(
      tester.widget<ColoredBox>(headlessScrimFinder).color,
      VerdorThemeTokens.qinqiDark.scrim,
    );
    expect(
      tester
          .widget<HeadlessPopoverShell>(find.byType(HeadlessPopoverShell))
          .tokens,
      same(VerdorThemeTokens.qinqiDark),
    );

    // 关闭普通浮层后长按打开外观快选浮层（showAppearanceQuickPopover），验证遮罩同样实时响应明暗切换
    await tester.tapAt(const Offset(10, 10));
    await tester.pumpAndSettle();

    tester.platformDispatcher.platformBrightnessTestValue = Brightness.light;
    await tester.pumpAndSettle();

    await tester.longPress(
      find.byKey(const ValueKey<String>('hub_theme_toggle')),
    );
    await tester.pumpAndSettle();

    final quickScrimFinder = find.descendant(
      of: find.byKey(const ValueKey<String>('appearance_quick_popover_scrim')),
      matching: find.byType(ColoredBox),
    );
    expect(
      tester.widget<ColoredBox>(quickScrimFinder).color,
      VerdorThemeTokens.qinqiLight.scrim,
    );

    await tester.tap(find.byKey(const ValueKey<String>('quick_theme_dark')));
    await tester.pumpAndSettle();
    expect(
      tester.widget<ColoredBox>(quickScrimFinder).color,
      VerdorThemeTokens.qinqiDark.scrim,
    );
  });
}

class _DelayedReadSecureStorage implements SecureStoragePort {
  _DelayedReadSecureStorage({required this.initialValue});

  final String initialValue;
  final Map<String, String> _map = <String, String>{};
  final Completer<void> _gate = Completer<void>();
  bool _firstReadPending = true;

  void releaseInitialRead() {
    if (!_gate.isCompleted) {
      _gate.complete();
    }
  }

  @override
  Future<String?> read(String key) async {
    if (key == 'verdor.mobile.ui_prefs.v2' && _firstReadPending) {
      _firstReadPending = false;
      await _gate.future;
      return initialValue;
    }
    return _map[key];
  }

  @override
  Future<void> write(String key, String value) async => _map[key] = value;

  @override
  Future<void> delete(String key) async => _map.remove(key);
}
