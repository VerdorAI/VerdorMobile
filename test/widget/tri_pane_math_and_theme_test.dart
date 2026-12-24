import 'dart:ui' show Brightness;

import 'package:flutter_test/flutter_test.dart';
import 'package:verdor_mobile/domain/workspace/mobile_domain_models.dart';
import 'package:verdor_mobile/ui/shell/tri_pane_gesture_shell.dart';
import 'package:verdor_mobile/ui/theme/paper_ink_tokens.dart';

void main() {
  group('PaperInkTokens 双主题与动效档位契约', () {
    test('日和浅色与墨竹暗色严格命中纸墨轩设计色板', () {
      final light = PaperInkTokens.resolve(
        preference: ThemePreference.light,
        platformBrightness: Brightness.dark,
      );
      expect(light.background.toARGB32(), 0xFFFAF9F5);
      expect(light.primary.toARGB32(), 0xFF1E4D3B);

      final dark = PaperInkTokens.resolve(
        preference: ThemePreference.dark,
        platformBrightness: Brightness.light,
      );
      expect(dark.background.toARGB32(), 0xFF141518);
      expect(dark.primary.toARGB32(), 0xFF4A9976);
      expect(dark.lapis.toARGB32(), 0xFF5B84C4);

      final systemDark = PaperInkTokens.resolve(
        preference: ThemePreference.system,
        platformBrightness: Brightness.dark,
      );
      expect(systemDark.brightness, Brightness.dark);
    });

    test('精简动效档位压低过渡时长至 90ms 以内', () {
      expect(
        PaperInkTokens.motionDuration(260, MotionPreference.standard)
            .inMilliseconds,
        260,
      );
      expect(
        PaperInkTokens.motionDuration(260, MotionPreference.reduced)
            .inMilliseconds,
        lessThanOrEqualTo(90),
      );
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
