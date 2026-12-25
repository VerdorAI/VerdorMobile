/// 移动端双配色四态切换、底栏单层无头快选浮层与五维语义渲染器 Widget 测试。
///
/// 依据 `design/0083`、`design/0018`、`spec/0007` 与 `spec/0003`（单文件 <= 350 行，零 `.skip`）：
/// - 验证设置页三档界面主题图卡与双配色图卡联动及漆夜三分语义色（主动作象牙 `primary` / 选中黛色 `emphasis`）；
/// - 验证首页与左翼侧栏底栏「点按一键快切明暗 + 长按单层 [HeadlessPopoverShell] 实时热换肤」闭环；
/// - 验证漆夜与素笺下 [MarkdownRenderer]、[ElicitationCardRenderer] 与常驻暗底 [InAppLiveCapsule] 色彩语义。
library;

import 'dart:async';

import 'package:flutter/widgets.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:verdor_mobile/app/app.dart';
import 'package:verdor_mobile/domain/workspace/mobile_domain_models.dart';
import 'package:verdor_mobile/features/sidebar/machine_sidebar_drawer.dart';
import 'package:verdor_mobile/features/state/preferences_state.dart';
import 'package:verdor_mobile/features/workspace_state.dart';
import 'package:verdor_mobile/ui/icons/verdor_icons.dart';
import 'package:verdor_mobile/ui/overlays/headless_popover.dart';
import 'package:verdor_mobile/ui/overlays/in_app_live_capsule.dart';
import 'package:verdor_mobile/ui/renderers/elicitation_renderer.dart';
import 'package:verdor_mobile/ui/renderers/markdown_renderer.dart';
import 'package:verdor_mobile/ui/shell/adaptive_shell.dart';
import 'package:verdor_mobile/ui/theme/paper_ink_tokens.dart';

import 'test_hub_daemon_harness.dart';

void main() {
  testWidgets('设置页双排选择器联动与漆夜三分语义色彩（黛色选中描边 × 象牙勾选圆底）', (tester) async {
    final services = _prepareViewportAndServices(tester);

    await tester.pumpWidget(
      ProviderScope(
        overrides: [mobileRuntimeServicesProvider.overrideWithValue(services)],
        child: const VerdorMobileApp(
          shellStyleOverride: AdaptiveShellStyle.harmonyNative,
        ),
      ),
    );
    await tester.pumpAndSettle();

    await tester.tap(find.text('设置'));
    await tester.pumpAndSettle();

    final moonCard = find.byKey(const ValueKey<String>('palette_card_moon'));
    final darkCard = find.byKey(const ValueKey<String>('theme_card_dark'));
    await tester.ensureVisible(moonCard);
    await tester.pumpAndSettle();
    await tester.tap(moonCard);
    await tester.pumpAndSettle();

    await tester.ensureVisible(darkCard);
    await tester.pumpAndSettle();
    await tester.tap(darkCard);
    await tester.pumpAndSettle();

    final container = ProviderScope.containerOf(
      tester.element(find.byType(VerdorMobileApp)),
    );
    final moonDarkPrefs = container.read(mobilePreferencesProvider);
    expect(moonDarkPrefs.colorPalette, ColorPalette.moon);
    expect(moonDarkPrefs.themePreference, ThemePreference.dark);

    // 切回「琴漆朱批」，在漆夜态下验证选中卡片黛色描边与右上角象牙勾选圆底三分分流
    final qinqiCard = find.byKey(const ValueKey<String>('palette_card_qinqi'));
    await tester.ensureVisible(qinqiCard);
    await tester.pumpAndSettle();
    await tester.tap(qinqiCard);
    await tester.pumpAndSettle();
    expect(
      container.read(mobilePreferencesProvider).colorPalette,
      ColorPalette.qinqi,
    );

    final cardContainer = tester.widget<Container>(
      find.descendant(of: qinqiCard, matching: find.byType(Container)).first,
    );
    final cardBorder =
        (cardContainer.decoration! as BoxDecoration).border! as Border;
    expect(cardBorder.top.color, VerdorThemeTokens.qinqiDark.emphasis);
    expect(cardBorder.top.color.toARGB32(), 0xFF86A6D6);

    final checkIcon = find.descendant(
      of: qinqiCard,
      matching: find.byType(VerdorIcon),
    );
    expect(checkIcon, findsOneWidget);
    final checkBadge = tester.widget<Container>(
      find.ancestor(of: checkIcon, matching: find.byType(Container)).first,
    );
    final checkBadgeDecoration = checkBadge.decoration! as BoxDecoration;
    expect(checkBadgeDecoration.shape, BoxShape.circle);
    expect(checkBadgeDecoration.color, VerdorThemeTokens.qinqiDark.primary);
    expect(checkBadgeDecoration.color?.toARGB32(), 0xFFD4CFC4);
  });

  testWidgets('首页与侧栏底栏：点按一键快切明暗 + 长按单层无头浮层实时热换肤闭环', (tester) async {
    final services = _prepareViewportAndServices(tester);
    tester.platformDispatcher.platformBrightnessTestValue = Brightness.light;
    addTearDown(tester.platformDispatcher.clearPlatformBrightnessTestValue);

    final container = ProviderContainer(
      overrides: [mobileRuntimeServicesProvider.overrideWithValue(services)],
    );
    addTearDown(container.dispose);

    await tester.pumpWidget(
      UncontrolledProviderScope(
        container: container,
        child: const VerdorMobileApp(
          shellStyleOverride: AdaptiveShellStyle.harmonyNative,
        ),
      ),
    );
    await tester.pumpAndSettle();

    final hubToggle = find.byKey(const ValueKey<String>('hub_theme_toggle'));
    expect(hubToggle, findsOneWidget);
    expect(find.textContaining('日和'), findsNothing);
    expect(find.textContaining('墨竹'), findsNothing);

    // 1. 点按 hub_theme_toggle：零浮层直接翻转明暗（浅色 -> dark -> light）
    await tester.tap(hubToggle);
    await tester.pumpAndSettle();
    expect(find.byType(HeadlessPopoverShell), findsNothing);
    expect(
      container.read(mobilePreferencesProvider).themePreference,
      ThemePreference.dark,
    );
    expect(find.textContaining('日和'), findsNothing);
    expect(find.textContaining('墨竹'), findsNothing);

    await tester.tap(hubToggle);
    await tester.pumpAndSettle();
    expect(find.byType(HeadlessPopoverShell), findsNothing);
    expect(
      container.read(mobilePreferencesProvider).themePreference,
      ThemePreference.light,
    );

    // 2. 长按 hub_theme_toggle：单层 HeadlessPopoverShell 无套娃且未关闭状态下实时热换肤
    await tester.longPress(hubToggle);
    await tester.pumpAndSettle();
    expect(find.byType(HeadlessPopoverShell), findsOneWidget);

    await tester.tap(find.byKey(const ValueKey<String>('quick_theme_dark')));
    await tester.pumpAndSettle();
    expect(find.byType(HeadlessPopoverShell), findsOneWidget);

    await tester.tap(find.byKey(const ValueKey<String>('palette_card_moon')));
    await tester.pumpAndSettle();
    expect(find.byType(HeadlessPopoverShell), findsOneWidget);

    await tester.tap(find.byKey(const ValueKey<String>('quick_theme_system')));
    await tester.pumpAndSettle();
    expect(find.byType(HeadlessPopoverShell), findsOneWidget);

    final liveShell = tester.widget<HeadlessPopoverShell>(
      find.byType(HeadlessPopoverShell),
    );
    expect(liveShell.tokens.palette, ColorPalette.moon);
    final updatedPrefs = container.read(mobilePreferencesProvider);
    expect(updatedPrefs.themePreference, ThemePreference.system);
    expect(updatedPrefs.colorPalette, ColorPalette.moon);

    // 关闭首页浮层后切换挂载左翼侧栏，验证 sidebar_theme_toggle 点按翻转与长按单层浮层
    await tester.tapAt(const Offset(10, 10));
    await tester.pumpAndSettle();
    await tester.pumpWidget(const SizedBox.shrink());
    await tester.pumpAndSettle();

    await tester.pumpWidget(
      UncontrolledProviderScope(
        container: container,
        child: WidgetsApp(
          color: VerdorThemeTokens.moonLight.primary,
          onGenerateRoute: (_) => PageRouteBuilder<void>(
            pageBuilder: (ctx, _, _) => Consumer(
              builder: (ctx, ref, _) {
                final p = ref.watch(mobilePreferencesProvider);
                final t = VerdorThemeTokens.resolve(
                  preference: p.themePreference,
                  platformBrightness: MediaQuery.platformBrightnessOf(ctx),
                  palette: p.colorPalette,
                );
                return MachineSidebarDrawer(
                  tokens: t,
                  deviceId: 'dev-1',
                  onBackToHub: () {},
                  onSwitchDevice: (_) {},
                  onSelectSession: (_) {},
                  onStartWelcome: () {},
                  onOpenSubpage: (_) {},
                );
              },
            ),
          ),
        ),
      ),
    );
    await tester.pumpAndSettle();

    final sidebarToggle = find.byKey(const ValueKey<String>('sidebar_theme_toggle'));
    await tester.tap(sidebarToggle);
    await tester.pumpAndSettle();
    expect(find.byType(HeadlessPopoverShell), findsNothing);
    expect(container.read(mobilePreferencesProvider).themePreference, ThemePreference.dark);
    expect(container.read(mobilePreferencesProvider).colorPalette, ColorPalette.moon);

    await tester.longPress(sidebarToggle);
    await tester.pumpAndSettle();
    expect(find.byType(HeadlessPopoverShell), findsOneWidget);
    final sidebarPopover = tester.widget<HeadlessPopoverShell>(find.byType(HeadlessPopoverShell));
    expect(sidebarPopover.tokens.palette, ColorPalette.moon);
  });

  testWidgets('漆夜与素笺下五维渲染器语义分流与常驻暗底实况胶囊色彩契约', (tester) async {
    // 1. MarkdownRenderer：反引号行内代码取 inlineCodeFg，@file 文件芯片取朱批 lapis
    String? tappedFile;
    await tester.pumpWidget(
      _wrapRendererHost(
        MarkdownRenderer(
          tokens: VerdorThemeTokens.qinqiDark,
          markdown: '请检查 `inline_symbol` 与 @lib/main.dart',
          onTapFileChip: (path) => tappedFile = path,
        ),
      ),
    );
    await tester.pump();

    final inlineCodeText = tester.widget<Text>(find.text('inline_symbol'));
    expect(inlineCodeText.style?.color, VerdorThemeTokens.qinqiDark.inlineCodeFg);
    expect(inlineCodeText.style?.color?.toARGB32(), 0xFFA9C1E6);

    final fileChipText = tester.widget<Text>(find.text('@lib/main.dart'));
    expect(fileChipText.style?.color, VerdorThemeTokens.qinqiDark.lapis);
    expect(fileChipText.style?.color?.toARGB32(), 0xFFE58266);
    await tester.tap(find.text('@lib/main.dart'));
    await tester.pump();
    expect(tappedFile, 'lib/main.dart');

    // 2. ElicitationCardRenderer：点选选项消费黛色 emphasis，杜绝 0xFFFFFFFF 白字碰撞
    await tester.pumpWidget(
      _wrapRendererHost(
        const ElicitationCardRenderer(
          tokens: VerdorThemeTokens.qinqiDark,
          question: '请选择数据库迁移策略',
          options: <String>['增量迁移', '影子表切换'],
        ),
      ),
    );
    await tester.pump();

    await tester.tap(find.text('增量迁移'));
    await tester.pump();
    final selectedText = tester.widget<Text>(find.text('✓ 增量迁移'));
    expect(selectedText.style?.color, VerdorThemeTokens.qinqiDark.emphasis);
    expect(selectedText.style?.color?.toARGB32(), 0xFF86A6D6);
    for (final textWidget in tester.widgetList<Text>(find.byType(Text))) {
      expect(textWidget.style?.color?.toARGB32(), isNot(0xFFFFFFFF));
    }

    // 3. InAppLiveCapsule：传入浅色 qinqiLight 仍常驻暗底，展开文字为暗底前景色且按钮底色为象牙色
    var jumped = false;
    await tester.pumpWidget(
      _wrapRendererHost(
        InAppLiveCapsule(
          tokens: VerdorThemeTokens.qinqiLight,
          title: 'MacBook Pro · 幽篁后端',
          detail: '智能体正在远端电脑持续执行任务',
          badgeLabel: '运行中',
          isWarning: false,
          onJump: () => jumped = true,
        ),
      ),
    );
    await tester.pump();

    await tester.tap(find.byKey(const ValueKey<String>('in_app_live_capsule_collapsed')));
    await tester.pump();
    expect(find.byKey(const ValueKey<String>('in_app_live_capsule_expanded')), findsOneWidget);

    final capsuleTitle = tester.widget<Text>(find.text('MacBook Pro · 幽篁后端'));
    expect(capsuleTitle.style?.color, VerdorThemeTokens.qinqiDark.foreground);
    expect(capsuleTitle.style?.color?.toARGB32(), 0xFFEAE8E3);
    expect(capsuleTitle.style?.color, isNot(VerdorThemeTokens.qinqiLight.foreground));

    final jumpButtonContainer = tester.widget<Container>(
      find
          .ancestor(of: find.text('直达处理'), matching: find.byType(Container))
          .first,
    );
    final jumpDecoration = jumpButtonContainer.decoration! as BoxDecoration;
    expect(jumpDecoration.color, VerdorThemeTokens.qinqiDark.primary);
    expect(jumpDecoration.color?.toARGB32(), 0xFFD4CFC4);
    expect(jumpDecoration.color?.toARGB32(), isNot(0xFF1E4D3B));
    expect(jumpDecoration.color?.toARGB32(), isNot(0xFF4A9976));

    await tester.tap(find.text('直达处理'));
    await tester.pump();
    expect(jumped, isTrue);
  });
}

// ==============================
// 私有测试视口与轻量渲染宿主辅助函数
// ==============================

MobileRuntimeServices _prepareViewportAndServices(WidgetTester tester) {
  final deepLinks = StreamController<String>.broadcast();
  addTearDown(deepLinks.close);
  tester.view.physicalSize = const Size(390, 844);
  tester.view.devicePixelRatio = 1.0;
  addTearDown(tester.view.reset);
  return createTestRuntimeServices(
    deepLinkStream: deepLinks.stream,
    onOpenExternalUrl: (_) async => true,
  );
}

Widget _wrapRendererHost(Widget child) {
  return Directionality(
    textDirection: TextDirection.ltr,
    child: MediaQuery(
      data: const MediaQueryData(size: Size(390, 844)),
      child: Align(alignment: Alignment.topLeft, child: child),
    ),
  );
}
