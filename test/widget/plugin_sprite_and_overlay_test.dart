/// 通用序列帧渲染器、声明式扩展卡片与前景悬浮槽位 Widget 测试。
///
/// 依据 `design/0091`、`plan/0095` 与 `spec/0003`（单文件 <= 400 行，零 `.skip`）。
library;

import 'dart:async';
import 'dart:typed_data';
import 'dart:ui' as ui;

import 'package:flutter/widgets.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:verdor_mobile/domain/sdui/plugin_window_models.dart';
import 'package:verdor_mobile/domain/sdui/sdui_models.dart';
import 'package:verdor_mobile/ui/overlays/plugin_overlay_host.dart';
import 'package:verdor_mobile/ui/renderers/sdui_card_renderer.dart';
import 'package:verdor_mobile/ui/renderers/sdui_sprite_sheet_renderer.dart';
import 'package:verdor_mobile/ui/theme/paper_ink_tokens.dart';

SduiSpriteSheetSpec _buildSpriteSpec() {
  return SduiSpriteSheetSpec.fromJson(<String, dynamic>{
    'assetPath': 'sheet.png',
    'columns': 2,
    'rows': 3,
    'cellWidth': 16,
    'cellHeight': 16,
    'defaultTrack': 'idle',
    'tracks': <String, dynamic>{
      'idle': <String, dynamic>{
        'row': 0,
        'frameCount': 2,
        'durationsMs': <int>[40, 40],
      },
      'working': <String, dynamic>{
        'row': 1,
        'frameCount': 2,
        'durationsMs': <int>[30, 30],
        'maxCycles': 3,
        'fallbackTrack': 'idle',
        'durationScale': 6.0,
      },
      'running-left': <String, dynamic>{
        'row': 2,
        'frameCount': 2,
        'durationsMs': <int>[30, 30],
      },
      'running-right': <String, dynamic>{
        'row': 2,
        'frameCount': 2,
        'durationsMs': <int>[30, 30],
      },
    },
    'trackBinding': <String, dynamic>{
      'stateKey': r'$host.activityState',
      'defaultTrack': 'idle',
      'trackMap': <String, String>{'running': 'working', 'idle': 'idle'},
    },
    'dragOverrideTracks': <String, dynamic>{
      'left': 'running-left',
      'right': 'running-right',
      'thresholdDp': 4.0,
    },
  });
}

Future<ui.Image> _createSolidTestImage(int width, int height) {
  final completer = Completer<ui.Image>();
  final pixels = Uint8List(width * height * 4);
  for (var i = 0; i < pixels.length; i += 4) {
    pixels[i] = 0x23;
    pixels[i + 1] = 0x21;
    pixels[i + 2] = 0x1E;
    pixels[i + 3] = 0xFF;
  }
  ui.decodeImageFromPixels(
    pixels,
    width,
    height,
    ui.PixelFormat.rgba8888,
    completer.complete,
  );
  return completer.future;
}

void main() {
  testWidgets('SduiSpriteSheetRenderer 3 轮沉降、减动效首帧定格与后台零定时器停表', (
    tester,
  ) async {
    final spec = _buildSpriteSpec();
    final image = await tester.runAsync(() => _createSolidTestImage(32, 48));
    addTearDown(() => image?.dispose());

    final key = GlobalKey<SduiSpriteSheetRendererState>();
    Widget buildWidget({bool paused = false, bool reducedMotion = false}) {
      return Directionality(
        textDirection: TextDirection.ltr,
        child: Center(
          child: SduiSpriteSheetRenderer(
            key: key,
            spec: spec,
            image: image,
            tokens: VerdorThemeTokens.qinqiLight,
            hostActivity: const HostActivitySnapshot(
              activityState: HostActivityState.running,
            ),
            paused: paused,
            reducedMotion: reducedMotion,
          ),
        ),
      );
    }

    await tester.pumpWidget(buildWidget());
    expect(key.currentState!.resolvedTrack.trackName, 'working');
    expect(key.currentState!.hasActiveTimer, isTrue);

    // 推进 6 帧（3 轮 × 2 帧）自动沉降至慢速 idle ×6
    for (var i = 0; i < 6; i++) {
      await tester.pump(const Duration(milliseconds: 35));
    }
    expect(key.currentState!.resolvedTrack.settled, isTrue);
    expect(key.currentState!.resolvedTrack.trackName, 'idle');
    expect(key.currentState!.resolvedTrack.durationScale, 6.0);

    // 切入后台暂停：必须立即取消定时器（零唤醒）
    await tester.pumpWidget(buildWidget(paused: true));
    expect(key.currentState!.hasActiveTimer, isFalse);

    // 减动效模式：定格第 0 帧且零定时器
    await tester.pumpWidget(buildWidget(paused: false, reducedMotion: true));
    expect(key.currentState!.currentFrameIndex, 0);
    expect(key.currentState!.hasActiveTimer, isFalse);
  });

  testWidgets('SduiCardRenderer 兼容渲染 sprite_sheet 与 open_window 动作回调', (
    tester,
  ) async {
    SduiOpenWindowAction? opened;
    final card = SduiCardModel(
      id: 'c1',
      title: '扩展状态卡',
      progressPercent: 80,
      metrics: const <SduiMetric>[SduiMetric(label: '状态', value: '就绪')],
      nodes: <SduiViewNodeModel>[
        SduiViewNodeModel(
          id: 'sp1',
          kind: 'sprite_sheet',
          spriteSheet: _buildSpriteSpec(),
        ),
        const SduiViewNodeModel(
          id: 'btn-open',
          kind: 'button',
          label: '打开装扮台',
          actionKind: 'open_window',
          actionPayload: <String, dynamic>{
            'windowKey': 'wardrobe',
            'preset': 'panel',
          },
        ),
      ],
    );

    await tester.pumpWidget(
      Directionality(
        textDirection: TextDirection.ltr,
        child: SduiCardRenderer(
          tokens: VerdorThemeTokens.qinqiLight,
          card: card,
          paused: true,
          onOpenWindow: (a) => opened = a,
        ),
      ),
    );
    expect(find.byType(SduiSpriteSheetRenderer), findsOneWidget);
    await tester.tap(find.byKey(const ValueKey<String>('sdui_button_btn-open')));
    await tester.pump();
    expect(opened?.windowKey, 'wardrobe');
    expect(opened?.preset, PluginWindowPreset.panel);
  });

  testWidgets('PluginOverlayHost 拖拽切轨、安全区与软键盘避让、长按轮换与后台停帧', (
    tester,
  ) async {
    final hostKey = GlobalKey<PluginOverlayHostState>();
    final directions = <SpriteDragDirection>[];
    int? rotatedIndex;
    final entries = <PluginOverlayEntry>[
      PluginOverlayEntry(
        pluginId: 'demo-companion',
        windowKey: 'mascot',
        title: '幽篁灵',
        spriteSheet: _buildSpriteSpec(),
        summary: const PluginWindowSummaryModel(tone: 'primary', title: '运行中'),
      ),
      const PluginOverlayEntry(
        pluginId: 'demo-radar',
        windowKey: 'radar',
        title: '构建雷达',
        summary: PluginWindowSummaryModel(tone: 'done', title: '已通过'),
      ),
    ];

    Widget buildHost({double keyboardHeight = 0, bool paused = false}) {
      return WidgetsApp(
        color: VerdorThemeTokens.qinqiLight.primary,
        onGenerateRoute: (_) => PageRouteBuilder<void>(
          pageBuilder: (_, _, _) => MediaQuery(
            data: MediaQueryData(
              size: const Size(390, 844),
              padding: const EdgeInsets.only(top: 47, bottom: 34),
              viewInsets: EdgeInsets.only(bottom: keyboardHeight),
            ),
            child: PluginOverlayHost(
              key: hostKey,
              tokens: VerdorThemeTokens.qinqiLight,
              entries: entries,
              paused: paused,
              reducedMotion: true,
              bottomReservedHeight: 100,
              onDragDirectionChanged: directions.add,
              onSelectActiveIndex: (idx) => rotatedIndex = idx,
            ),
          ),
        ),
      );
    }

    await tester.pumpWidget(buildHost(keyboardHeight: 300));
    final slotFinder = find.byKey(
      const ValueKey<String>('plugin_overlay_host_slot'),
    );
    expect(slotFinder, findsOneWidget);
    // 验证软键盘 300 + DockedRimTray 100 避让：dy + 82 <= 844 - 300 - 100 = 444
    final posWithKeyboard = hostKey.currentState!.currentPosition!;
    expect(posWithKeyboard.dy + 82, lessThanOrEqualTo(444.5));

    // 向左拖动超过 4dp 触发左轨，松手后复位 none 并吸附左边
    final gesture = await tester.startGesture(tester.getCenter(slotFinder));
    await gesture.moveBy(const Offset(-24, 0));
    await tester.pump();
    await gesture.moveBy(const Offset(-216, 0));
    await tester.pump();
    expect(directions, contains(SpriteDragDirection.left));
    await gesture.up();
    await tester.pump();
    expect(hostKey.currentState!.dragDirection, SpriteDragDirection.none);
    expect(hostKey.currentState!.isDockedRight, isFalse);

    // 多插件开启时长按弹出无头浮层并切换至第二项
    await tester.longPress(slotFinder);
    await tester.pumpAndSettle();
    await tester.tap(find.text('构建雷达'));
    await tester.pumpAndSettle();
    expect(rotatedIndex, 1);

    // 后台停帧：内部序列帧渲染器定时器严格归零
    await tester.pumpWidget(buildHost(paused: true));
    final spriteState = tester.state<SduiSpriteSheetRendererState>(
      find.byType(SduiSpriteSheetRenderer),
    );
    expect(spriteState.hasActiveTimer, isFalse);
  });
}
