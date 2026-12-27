/// 纯 Dart 插件独立窗口、`$host` 活动态与通用序列帧轨道解析单测（零 Flutter 依赖）。
///
/// 依据 `design/0091`、`plan/0095` 与 `spec/0003`（单文件 <= 400 行，零 `.skip`）。
library;

import 'package:test/test.dart';
import 'package:verdor_mobile/domain/sdui/plugin_window_models.dart';

SduiSpriteSheetSpec _sampleCodexLikeSpec() {
  return SduiSpriteSheetSpec.fromJson(<String, dynamic>{
    'assetPath': 'spritesheet.webp',
    'columns': 8,
    'rows': 11,
    'cellWidth': 192,
    'cellHeight': 208,
    'defaultTrack': 'idle',
    'tracks': <String, dynamic>{
      'idle': <String, dynamic>{
        'row': 0,
        'frameCount': 4,
        'durationsMs': <int>[160, 160, 160, 160],
      },
      'working': <String, dynamic>{
        'row': 1,
        'frameCount': 4,
        'durationsMs': <int>[100, 120, 100, 120],
        'maxCycles': 3,
        'fallbackTrack': 'idle',
        'durationScale': 6.0,
      },
      'curious': <String, dynamic>{
        'row': 2,
        'frameCount': 4,
        'durationsMs': <int>[120],
        'maxCycles': 3,
        'fallbackTrack': 'idle',
        'durationScale': 6.0,
      },
      'sad': <String, dynamic>{
        'row': 3,
        'frameCount': 4,
        'durationsMs': <int>[150],
      },
      'celebrating': <String, dynamic>{
        'row': 4,
        'frameCount': 4,
        'durationsMs': <int>[90],
        'maxCycles': 3,
        'fallbackTrack': 'idle',
        'durationScale': 6.0,
      },
      'running-left': <String, dynamic>{
        'row': 5,
        'frameCount': 4,
        'durationsMs': <int>[80],
      },
      'running-right': <String, dynamic>{
        'row': 6,
        'frameCount': 4,
        'durationsMs': <int>[80],
      },
    },
    'trackBinding': <String, dynamic>{
      'stateKey': r'$host.activityState',
      'defaultTrack': 'idle',
      'trackMap': <String, String>{
        'waiting': 'curious',
        'failed': 'sad',
        'review': 'celebrating',
        'running': 'working',
        'idle': 'idle',
      },
    },
    'dragOverrideTracks': <String, dynamic>{
      'left': 'running-left',
      'right': 'running-right',
      'thresholdDp': 4.0,
    },
  });
}

void main() {
  group('HostActivitySnapshot', () {
    test('按 waiting > failed > review > running > idle 优先级归约并严格白名单求值', () {
      final waiting = HostActivitySnapshot.derive(
        pendingApprovalCount: 2,
        runningSessionCount: 3,
        hasFailedSession: true,
        hasUnreadCompletion: true,
        reducedMotion: true,
      );
      expect(waiting.activityState, HostActivityState.waiting);
      expect(waiting.resolveHostKey(r'$host.activityState'), 'waiting');
      expect(waiting.resolveHostKey(r'$host.pendingApprovalCount'), 2);
      expect(waiting.resolveHostKey(r'$host.runningSessionCount'), 3);
      expect(waiting.resolveHostKey(r'$host.reducedMotion'), isTrue);
      expect(waiting.resolveHostKey(r'$host.secretToken'), isNull);

      expect(
        HostActivitySnapshot.derive(
          runningSessionCount: 1,
          hasFailedSession: true,
          hasUnreadCompletion: true,
        ).activityState,
        HostActivityState.failed,
      );
      expect(
        HostActivitySnapshot.derive(
          runningSessionCount: 1,
          hasUnreadCompletion: true,
        ).activityState,
        HostActivityState.review,
      );
      expect(
        HostActivitySnapshot.derive(runningSessionCount: 1).activityState,
        HostActivityState.running,
      );
      expect(
        HostActivitySnapshot.derive().activityState,
        HostActivityState.idle,
      );
    });
  });

  group('resolveSpriteSheetTrack', () {
    test('依据 \$host.activityState 声明式切轨，无需后端代码', () {
      final spec = _sampleCodexLikeSpec();

      final waiting = resolveSpriteSheetTrack(
        spec: spec,
        host: const HostActivitySnapshot(
          activityState: HostActivityState.waiting,
        ),
      );
      expect(waiting.trackName, 'curious');
      expect(waiting.settled, isFalse);

      final failed = resolveSpriteSheetTrack(
        spec: spec,
        host: const HostActivitySnapshot(
          activityState: HostActivityState.failed,
        ),
      );
      expect(failed.trackName, 'sad');

      final review = resolveSpriteSheetTrack(
        spec: spec,
        host: const HostActivitySnapshot(
          activityState: HostActivityState.review,
        ),
      );
      expect(review.trackName, 'celebrating');

      final running = resolveSpriteSheetTrack(
        spec: spec,
        host: const HostActivitySnapshot(
          activityState: HostActivityState.running,
        ),
      );
      expect(running.trackName, 'working');
      expect(running.frameDurationMs(0), 100);
      expect(running.frameDurationMs(1), 120);
    });

    test('播放满 3 轮后自动沉降至 fallbackTrack 并按 durationScale 放大帧时长', () {
      final spec = _sampleCodexLikeSpec();
      const host = HostActivitySnapshot(
        activityState: HostActivityState.running,
      );

      final cycle2 = resolveSpriteSheetTrack(
        spec: spec,
        host: host,
        completedCycles: 2,
      );
      expect(cycle2.trackName, 'working');
      expect(cycle2.settled, isFalse);
      expect(cycle2.durationScale, 1.0);

      final cycle3 = resolveSpriteSheetTrack(
        spec: spec,
        host: host,
        completedCycles: 3,
      );
      expect(cycle3.baseTrackName, 'working');
      expect(cycle3.trackName, 'idle');
      expect(cycle3.settled, isTrue);
      expect(cycle3.durationScale, 6.0);
      expect(cycle3.frameDurationMs(0), 960);
    });

    test('横向拖拽实时覆写轨道，优先级高于状态绑定与 3 轮沉降', () {
      final spec = _sampleCodexLikeSpec();
      const host = HostActivitySnapshot(
        activityState: HostActivityState.running,
      );

      final left = resolveSpriteSheetTrack(
        spec: spec,
        host: host,
        completedCycles: 10,
        dragDirection: SpriteDragDirection.left,
      );
      expect(left.trackName, 'running-left');
      expect(left.isDragOverride, isTrue);
      expect(left.settled, isFalse);

      final right = resolveSpriteSheetTrack(
        spec: spec,
        host: host,
        completedCycles: 10,
        dragDirection: SpriteDragDirection.right,
      );
      expect(right.trackName, 'running-right');
      expect(right.isDragOverride, isTrue);
    });

    test('reducedMotion 开启时强制首帧定格标记', () {
      final spec = _sampleCodexLikeSpec();
      final viaHost = resolveSpriteSheetTrack(
        spec: spec,
        host: const HostActivitySnapshot(
          activityState: HostActivityState.running,
          reducedMotion: true,
        ),
      );
      expect(viaHost.freezeFirstFrame, isTrue);

      final viaOverride = resolveSpriteSheetTrack(
        spec: spec,
        reducedMotionOverride: true,
      );
      expect(viaOverride.freezeFirstFrame, isTrue);
    });
  });

  group('PluginWindowBlueprintModel & PluginWindowSummaryModel', () {
    test('移动端视图 ID 优先 mobileViewId 并正确识别隐藏策略与告警摘要', () {
      const bp = PluginWindowBlueprintModel(
        pluginId: 'demo-companion',
        pluginDisplayName: '伴生助手',
        windowKey: 'mascot',
        preset: PluginWindowPreset.overlay,
        uiMode: 'html',
        viewId: 'desktop-view',
        mobileViewId: 'mobile-sdui',
        mobileMode: PluginWindowPlatformMode.declarative,
        liveCapsuleSync: true,
      );
      expect(bp.effectiveMobileViewId, 'mobile-sdui');
      expect(bp.isMobileVisible, isTrue);

      const hidden = PluginWindowBlueprintModel(
        pluginId: 'desktop-only',
        pluginDisplayName: '桌面专属',
        windowKey: 'canvas',
        preset: PluginWindowPreset.panel,
        mobileMode: PluginWindowPlatformMode.hidden,
      );
      expect(hidden.isMobileVisible, isFalse);

      const summary = PluginWindowSummaryModel(
        tone: 'amber',
        title: '等待审批',
        subtitle: '需要确认执行构建脚本',
        badgeCount: 2,
      );
      expect(summary.isWarning, isTrue);
      expect(summary.effectiveBadgeLabel, '2 项待关注');
    });
  });
}
