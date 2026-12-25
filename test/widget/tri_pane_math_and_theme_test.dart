/// 幽篁双配色四态语义令牌、WCAG AA 对比度、偏好向前兼容水合与三栏手势几何边界测试（`design/0083`、`design/0018`）。
library;

import 'dart:convert';
import 'dart:math' as math;
import 'dart:ui' show Brightness, Color;

import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:verdor_mobile/domain/workspace/mobile_domain_models.dart';
import 'package:verdor_mobile/features/state/preferences_state.dart';
import 'package:verdor_mobile/features/workspace_state.dart';
import 'package:verdor_mobile/ui/shell/tri_pane_gesture_shell.dart';
import 'package:verdor_mobile/ui/theme/paper_ink_tokens.dart';

import 'test_hub_daemon_harness.dart';

/// 按标准 sRGB 通道线性插值将带透明度的 [fgWithAlpha] 合成至不透明承载表面 [opaqueBg]。
Color blendOnSurface(Color fgWithAlpha, Color opaqueBg) {
  final a = fgWithAlpha.a;
  final fgArgb = fgWithAlpha.toARGB32();
  final bgArgb = opaqueBg.toARGB32();
  final fgR = (fgArgb >> 16) & 0xFF;
  final fgG = (fgArgb >> 8) & 0xFF;
  final fgB = fgArgb & 0xFF;
  final bgR = (bgArgb >> 16) & 0xFF;
  final bgG = (bgArgb >> 8) & 0xFF;
  final bgB = bgArgb & 0xFF;
  final r = (fgR * a + bgR * (1 - a)).round().clamp(0, 255);
  final g = (fgG * a + bgG * (1 - a)).round().clamp(0, 255);
  final b = (fgB * a + bgB * (1 - a)).round().clamp(0, 255);
  return Color.fromARGB(0xFF, r, g, b);
}

double _srgbChannelToLinear(int channel8Bit) {
  final c = channel8Bit / 255.0;
  return c <= 0.04045
      ? c / 12.92
      : math.pow((c + 0.055) / 1.055, 2.4).toDouble();
}

double _relativeLuminance(Color opaqueColor) {
  final argb = opaqueColor.toARGB32();
  final r = _srgbChannelToLinear((argb >> 16) & 0xFF);
  final g = _srgbChannelToLinear((argb >> 8) & 0xFF);
  final b = _srgbChannelToLinear(argb & 0xFF);
  return 0.2126 * r + 0.7152 * g + 0.0722 * b;
}

/// 按 WCAG 2.1 标准计算两个不透明 sRGB 颜色之间的对比度 `(L1 + 0.05) / (L2 + 0.05)`。
double wcagContrastRatio(Color first, Color second) {
  final lumA = _relativeLuminance(first);
  final lumB = _relativeLuminance(second);
  final l1 = math.max(lumA, lumB);
  final l2 = math.min(lumA, lumB);
  return (l1 + 0.05) / (l2 + 0.05);
}

void main() {
  group('VerdorThemeTokens 双配色四态、WCAG AA 对比度与偏好向前兼容契约（design/0083）', () {
    test('四态正交解析与主色 / 选中强调色 / 副强调色三分语义分流', () {
      final qinqiLight = VerdorThemeTokens.resolve(
        preference: ThemePreference.light,
        platformBrightness: Brightness.dark,
        palette: ColorPalette.qinqi,
      );
      expect(qinqiLight, same(VerdorThemeTokens.qinqiLight));
      expect(qinqiLight.background, const Color(0xFFF7F6F3));
      expect(qinqiLight.primary, const Color(0xFF23211E));
      expect(qinqiLight.emphasis, qinqiLight.primary);
      expect(qinqiLight.lapis, const Color(0xFFA43E28));

      final qinqiDark = VerdorThemeTokens.resolve(
        preference: ThemePreference.dark,
        platformBrightness: Brightness.light,
        palette: ColorPalette.qinqi,
      );
      expect(qinqiDark, same(VerdorThemeTokens.qinqiDark));
      expect(qinqiDark.background, const Color(0xFF141413));
      expect(qinqiDark.primary, const Color(0xFFD4CFC4));
      expect(qinqiDark.emphasis, const Color(0xFF86A6D6));
      expect(qinqiDark.emphasis, isNot(equals(qinqiDark.primary)));
      expect(qinqiDark.lapis, const Color(0xFFE58266));
      expect(qinqiDark.primaryActionBg, qinqiDark.primary);
      expect(qinqiDark.accent, qinqiDark.emphasis);

      final moonLight = VerdorThemeTokens.of(
        palette: ColorPalette.moon,
        brightness: Brightness.light,
      );
      expect(moonLight, same(VerdorThemeTokens.moonLight));
      expect(moonLight.background, const Color(0xFFF6F5F1));
      expect(moonLight.primary, const Color(0xFF2D4A6B));
      expect(moonLight.emphasis, moonLight.primary);
      expect(moonLight.lapis, const Color(0xFF7F5A20));

      final moonDark = VerdorThemeTokens.of(
        palette: ColorPalette.moon,
        brightness: Brightness.dark,
      );
      expect(moonDark, same(VerdorThemeTokens.moonDark));
      expect(moonDark.background, const Color(0xFF121419));
      expect(moonDark.primary, const Color(0xFFA3B8DA));
      expect(moonDark.emphasis, moonDark.primary);
      expect(moonDark.lapis, const Color(0xFFD4AF6E));

      final systemMoonDark = VerdorThemeTokens.resolve(
        preference: ThemePreference.system,
        platformBrightness: Brightness.dark,
        palette: ColorPalette.moon,
      );
      expect(systemMoonDark, same(VerdorThemeTokens.moonDark));
      expect(PaperInkTokens.light, same(VerdorThemeTokens.qinqiLight));
      expect(PaperInkTokens.dark, same(VerdorThemeTokens.qinqiDark));
    });

    test('全配色恒定固定完成绿与四态会话书脊颜色映射', () {
      expect(VerdorThemeTokens.qinqiLight.done, const Color(0xFF14652E));
      expect(VerdorThemeTokens.moonLight.done, VerdorThemeTokens.qinqiLight.done);
      expect(VerdorThemeTokens.qinqiDark.done, const Color(0xFF56C46B));
      expect(VerdorThemeTokens.moonDark.done, VerdorThemeTokens.qinqiDark.done);

      const allStates = <VerdorThemeTokens>[
        VerdorThemeTokens.qinqiLight,
        VerdorThemeTokens.qinqiDark,
        VerdorThemeTokens.moonLight,
        VerdorThemeTokens.moonDark,
      ];
      for (final t in allStates) {
        expect(t.diffAddFg, t.done);
        expect(t.spineColor(SessionSpineKind.newlyCompleted), t.done);
        expect(t.spineColor(SessionSpineKind.running), t.primary);
        expect(t.spineColor(SessionSpineKind.actionRequired), t.amber);
        expect(t.spineColor(SessionSpineKind.idle).a, 0);
      }
    });

    test('四态 × 四类承载表面线性 sRGB 合成满足 WCAG AA >= 4.5 与主按钮 >= 8.3', () {
      const states = <(String, VerdorThemeTokens)>[
        ('qinqiLight', VerdorThemeTokens.qinqiLight),
        ('qinqiDark', VerdorThemeTokens.qinqiDark),
        ('moonLight', VerdorThemeTokens.moonLight),
        ('moonDark', VerdorThemeTokens.moonDark),
      ];

      for (final (stateName, t) in states) {
        expect(
          wcagContrastRatio(t.primaryForeground, t.primary),
          greaterThanOrEqualTo(8.3),
          reason: '$stateName primaryForeground vs primary',
        );

        final surfaces = <(String, Color)>[
          ('background', t.background),
          ('sidebar', t.sidebar),
          ('card', t.card),
          ('popover', t.popover),
        ];
        final softPairs = <(String, Color, Color)>[
          ('emphasis', t.emphasis, t.emphasisSoft),
          ('lapis', t.lapis, t.lapisSoft),
          ('done', t.done, t.doneSoft),
          ('amber', t.amber, t.amberSoft),
          ('destructive', t.destructive, t.destructiveSoft),
          ('inlineCode', t.inlineCodeFg, t.inlineCodeBg),
        ];

        for (final (surfaceName, surface) in surfaces) {
          expect(
            wcagContrastRatio(t.foreground, surface),
            greaterThanOrEqualTo(4.5),
            reason: '$stateName foreground on $surfaceName',
          );
          expect(
            wcagContrastRatio(t.mutedForeground, surface),
            greaterThanOrEqualTo(4.5),
            reason: '$stateName mutedForeground on $surfaceName',
          );
          for (final (pairName, fg, softBg) in softPairs) {
            final blendedBg = blendOnSurface(softBg, surface);
            expect(
              wcagContrastRatio(fg, blendedBg),
              greaterThanOrEqualTo(4.5),
              reason: '$stateName $pairName on $surfaceName',
            );
          }
        }
      }
    });

    test('旧版 ui_prefs.v2 缺省 colorPalette 零损向前兼容水合、持久化写回与动效档位', () async {
      expect(
        VerdorThemeTokens.motionDuration(260, MotionPreference.standard)
            .inMilliseconds,
        260,
      );
      expect(
        VerdorThemeTokens.motionDuration(260, MotionPreference.reduced)
            .inMilliseconds,
        lessThanOrEqualTo(90),
      );

      const storageKey = 'verdor.mobile.ui_prefs.v2';
      const sampleReviewedKey = 'd1|/repo|main.dart|deadbeef';
      final services = createTestRuntimeServices(
        deepLinkStream: const Stream<String>.empty(),
        onOpenExternalUrl: (String _) async => true,
      );
      await services.storage.write(
        storageKey,
        jsonEncode(<String, dynamic>{
          'themePreference': 'dark',
          'motionPreference': 'reduced',
          'reviewedFileKeys': <String>[sampleReviewedKey],
        }),
      );

      final container = ProviderContainer(
        overrides: [mobileRuntimeServicesProvider.overrideWithValue(services)],
      );
      addTearDown(container.dispose);
      final sub = container.listen<MobilePreferencesState>(
        mobilePreferencesProvider,
        (previous, next) {},
      );
      addTearDown(sub.close);

      // 等待异步 _hydrate 从模拟安全存储完成读取与状态回填。
      await Future<void>.delayed(const Duration(milliseconds: 20));

      final hydrated = container.read(mobilePreferencesProvider);
      expect(hydrated.themePreference, ThemePreference.dark);
      expect(hydrated.motionPreference, MotionPreference.reduced);
      expect(hydrated.colorPalette, ColorPalette.qinqi);
      expect(hydrated.reviewedFileKeys, contains(sampleReviewedKey));

      await container
          .read(mobilePreferencesProvider.notifier)
          .setColorPalette(ColorPalette.moon);
      expect(
        container.read(mobilePreferencesProvider).colorPalette,
        ColorPalette.moon,
      );

      final persistedRaw = await services.storage.read(storageKey);
      expect(persistedRaw, isNotNull);
      final persistedMap = jsonDecode(persistedRaw!) as Map<String, dynamic>;
      expect(persistedMap['colorPalette'], 'moon');
      expect(persistedMap['themePreference'], 'dark');
      expect(persistedMap['motionPreference'], 'reduced');
      expect(persistedMap['reviewedFileKeys'], contains(sampleReviewedKey));
    });
  });

  group('TriPaneLayoutMath 手势吸附与右翼 100% 全屏铺满数学边界', () {
    test('右翼全屏推入时中屏严格零缩放、零圆角且满足 -0.28x 纯水平视差', () {
      const viewportWidth = 393.0;
      for (final p in <double>[0.0, 0.35, 0.72, 1.0]) {
        expect(TriPaneLayoutMath.computeCenterScale(p), 1.0);
        expect(TriPaneLayoutMath.computeCenterBorderRadius(p), 0.0);
      }
      expect(
        TriPaneLayoutMath.computeCenterTranslateX(
          progress: 1.0,
          viewportWidth: viewportWidth,
        ),
        closeTo(-viewportWidth * 0.28, 0.001),
      );
      expect(
        TriPaneLayoutMath.computeRightPaneTranslateX(
          progress: 1.0,
          viewportWidth: viewportWidth,
        ),
        0.0,
      );
      expect(
        TriPaneLayoutMath.computeRightPaneTranslateX(
          progress: 0.0,
          viewportWidth: viewportWidth,
        ),
        viewportWidth,
      );
    });

    test('左翼抽屉展开时中屏微缩 0.965 且右移 +24dp', () {
      expect(TriPaneLayoutMath.computeCenterScale(-1.0), closeTo(0.965, 0.001));
      expect(TriPaneLayoutMath.computeCenterBorderRadius(-1.0), 18.0);
      expect(
        TriPaneLayoutMath.computeCenterTranslateX(
          progress: -1.0,
          viewportWidth: 393,
        ),
        closeTo(24.0, 0.001),
      );
      expect(TriPaneLayoutMath.computeLeftDrawerTranslateX(-1.0), 0.0);
      expect(
        TriPaneLayoutMath.computeLeftDrawerTranslateX(0.0),
        -TriPaneLayoutMath.drawerWidth,
      );
    });

    test('水平拖拽与惯性速度正确吸附至左/中/右翼', () {
      expect(
        TriPaneLayoutMath.resolveSnapPosition(
          progress: 0.35,
          velocityPxPerSec: 0,
          startPosition: TriPanePosition.center,
        ),
        TriPanePosition.right,
      );
      expect(
        TriPaneLayoutMath.resolveSnapPosition(
          progress: -0.35,
          velocityPxPerSec: 0,
          startPosition: TriPanePosition.center,
        ),
        TriPanePosition.left,
      );
      // 右翼快速右滑退回中屏
      expect(
        TriPaneLayoutMath.resolveSnapPosition(
          progress: 0.85,
          velocityPxPerSec: 680,
          startPosition: TriPanePosition.right,
        ),
        TriPanePosition.center,
      );
      // 中屏快速左滑推入右翼全屏工作区
      expect(
        TriPaneLayoutMath.resolveSnapPosition(
          progress: 0.1,
          velocityPxPerSec: -680,
          startPosition: TriPanePosition.center,
        ),
        TriPanePosition.right,
      );
    });
  });
}
