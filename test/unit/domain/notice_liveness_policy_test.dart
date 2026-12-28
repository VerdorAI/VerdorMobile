/// 纯 Dart 节点级通知保活看门狗、旧端自适应与 60 秒重连预算单测（零 Flutter 依赖，`spec/0003` <= 400 行）。
library;

import 'package:test/test.dart';
import 'package:verdor_mobile/domain/recovery/notice_liveness_policy.dart';

void main() {
  group('NoticeLivenessConfig 默认基线（design/0094）', () {
    test('默认常量严格对齐跨仓统一时间表', () {
      const cfg = NoticeLivenessConfig();
      expect(cfg.softTimeout, const Duration(seconds: 22));
      expect(cfg.legacySoftTimeout, const Duration(seconds: 32));
      expect(cfg.hardTimeout, const Duration(seconds: 35));
      expect(cfg.legacyHardTimeout, const Duration(seconds: 45));
      expect(cfg.legacyHeartbeatMinInterval, const Duration(seconds: 22));
      expect(cfg.legacyHeartbeatMaxInterval, const Duration(seconds: 35));
      expect(cfg.probeTimeout, const Duration(seconds: 5));
      expect(cfg.foregroundResumeProbeThreshold, const Duration(seconds: 15));
      expect(cfg.reconnectMaxWindow, const Duration(seconds: 60));
      expect(cfg.reconnectBackoffDelays, const <Duration>[
        Duration(milliseconds: 500),
        Duration(seconds: 1),
        Duration(seconds: 2),
        Duration(seconds: 4),
        Duration(seconds: 8),
      ]);
    });
  });

  group('NoticeLivenessPolicy 心跳分离与旧版 25s Daemon 自适应', () {
    test('22s 软探活成功与业务通知帧均不冲刷真实心跳间隔，第 2 帧 25s 心跳稳定升档至 32s/45s', () {
      final policy = NoticeLivenessPolicy();
      policy.reset(nowMs: 1000);

      expect(policy.currentSoftTimeout, const Duration(seconds: 22));
      expect(policy.currentHardTimeout, const Duration(seconds: 35));
      expect(policy.lastHeartbeatFrameAtMs, isNull);
      expect(policy.lastLivenessConfirmedAtMs, 1000);

      // t = 2_000ms：收到首帧真实 NoticeHeartbeat
      expect(
        policy.recordNoticeFrame(nowMs: 2000, isHeartbeat: true),
        isFalse,
      );
      expect(policy.lastHeartbeatFrameAtMs, 2000);
      expect(policy.lastLivenessConfirmedAtMs, 2000);

      // t = 12_000ms：中间收到非心跳业务通知帧，仅刷新 lastLivenessConfirmedAtMs
      expect(
        policy.recordNoticeFrame(nowMs: 12000, isHeartbeat: false),
        isFalse,
      );
      expect(policy.lastHeartbeatFrameAtMs, 2000);
      expect(policy.lastLivenessConfirmedAtMs, 12000);

      // t = 24_000ms：距首帧已 22s 触发软探活且 Handshake(5s) 成功，绝不覆盖 lastHeartbeatFrameAtMs
      policy.recordProbeSuccess(nowMs: 24050);
      expect(policy.lastHeartbeatFrameAtMs, 2000);
      expect(policy.lastLivenessConfirmedAtMs, 24050);
      expect(policy.isLegacyHeartbeatDetected, isFalse);
      expect(
        policy.nextSoftTimeoutDelay(nowMs: 24050),
        const Duration(seconds: 22),
      );

      // t = 27_000ms：旧版 25s Daemon 发送第 2 帧 NoticeHeartbeat（间隔 25_000ms ∈ [22s, 35s]）
      expect(
        policy.recordNoticeFrame(nowMs: 27000, isHeartbeat: true),
        isTrue,
      );
      expect(policy.lastObservedHeartbeatIntervalMs, 25000);
      expect(policy.isLegacyHeartbeatDetected, isTrue);
      expect(policy.currentSoftTimeout, const Duration(seconds: 32));
      expect(policy.currentHardTimeout, const Duration(seconds: 45));
      expect(
        policy.nextSoftTimeoutDelay(nowMs: 27000),
        const Duration(seconds: 32),
      );
      expect(
        policy.nextHardTimeoutDelay(nowMs: 27000),
        const Duration(seconds: 45),
      );
    });

    test('新版 15s 心跳、低于 22s 下界或高于 35s 上界间隔均不误升档；边界 22s/35s 精准命中', () {
      final newDaemon = NoticeLivenessPolicy()..reset(nowMs: 0);
      newDaemon.recordNoticeFrame(nowMs: 0, isHeartbeat: true);
      expect(
        newDaemon.recordNoticeFrame(nowMs: 15000, isHeartbeat: true),
        isFalse,
      );
      expect(
        newDaemon.recordNoticeFrame(nowMs: 36999, isHeartbeat: true),
        isFalse,
      ); // 21_999ms < 22s
      expect(
        newDaemon.recordNoticeFrame(nowMs: 72000, isHeartbeat: true),
        isFalse,
      ); // 35_001ms > 35s
      expect(newDaemon.isLegacyHeartbeatDetected, isFalse);

      final lowerBound = NoticeLivenessPolicy()..reset(nowMs: 0);
      lowerBound.recordNoticeFrame(nowMs: 0, isHeartbeat: true);
      expect(
        lowerBound.recordNoticeFrame(nowMs: 22000, isHeartbeat: true),
        isTrue,
      );

      final upperBound = NoticeLivenessPolicy()..reset(nowMs: 0);
      upperBound.recordNoticeFrame(nowMs: 0, isHeartbeat: true);
      expect(
        upperBound.recordNoticeFrame(nowMs: 35000, isHeartbeat: true),
        isTrue,
      );
    });

    test('clearHeartbeatIntervalBaseline 防止后台挂起 25s 被误判为旧端，同时保留确认时间戳与已升档标记', () {
      final policy = NoticeLivenessPolicy()..reset(nowMs: 0);
      policy.recordNoticeFrame(nowMs: 1000, isHeartbeat: true);
      policy.clearHeartbeatIntervalBaseline();

      expect(policy.lastHeartbeatFrameAtMs, isNull);
      expect(policy.lastLivenessConfirmedAtMs, 1000);
      // 恢复后 25s 收到首帧心跳，因基准已清空不误判为旧版 25s Daemon
      expect(
        policy.recordNoticeFrame(nowMs: 26000, isHeartbeat: true),
        isFalse,
      );
      expect(policy.isLegacyHeartbeatDetected, isFalse);

      // 一旦真实连续两帧确认旧端后，再清除基准仍保留已升档标记
      expect(
        policy.recordNoticeFrame(nowMs: 51000, isHeartbeat: true),
        isTrue,
      );
      policy.clearHeartbeatIntervalBaseline();
      expect(policy.isLegacyHeartbeatDetected, isTrue);
      expect(policy.currentSoftTimeout, const Duration(seconds: 32));
    });
  });

  group('NoticeLivenessPolicy 软硬超时与前台恢复 15s 门限', () {
    test('精准计算剩余软/硬超时及硬超时判定', () {
      final policy = NoticeLivenessPolicy()..reset(nowMs: 10000);
      expect(
        policy.nextSoftTimeoutDelay(nowMs: 15000),
        const Duration(seconds: 17),
      );
      expect(
        policy.nextHardTimeoutDelay(nowMs: 32000),
        const Duration(seconds: 13),
      );
      expect(policy.isHardTimeoutExceeded(nowMs: 44999), isFalse);
      expect(policy.isHardTimeoutExceeded(nowMs: 45000), isTrue);
      expect(policy.nextSoftTimeoutDelay(nowMs: 50000), Duration.zero);
    });

    test('前台恢复静默 >= 15s 必须探活，< 15s 免探活，无基线或时钟倒退保守探活', () {
      final uninitialized = NoticeLivenessPolicy();
      expect(uninitialized.shouldProbeOnForegroundResume(nowMs: 1000), isTrue);

      final policy = NoticeLivenessPolicy()..reset(nowMs: 10000);
      expect(policy.shouldProbeOnForegroundResume(nowMs: 10000), isFalse);
      expect(policy.shouldProbeOnForegroundResume(nowMs: 24999), isFalse);
      expect(policy.shouldProbeOnForegroundResume(nowMs: 25000), isTrue);
      expect(policy.shouldProbeOnForegroundResume(nowMs: 60000), isTrue);
      // 系统时钟回拨保守触发一次探活
      expect(policy.shouldProbeOnForegroundResume(nowMs: 9000), isTrue);
    });
  });

  group('NoticeLivenessPolicy 60s 有界重连预算窗与测试短序列覆写', () {
    test('默认 60s 预算窗按 [500ms, 1s, 2s, 4s, 8s] 末档循环直至满 60s 截断收敛', () {
      final policy = NoticeLivenessPolicy();
      final scheduled = <Duration>[];
      var elapsedMs = 0;
      var attempt = 1;
      while (true) {
        final delay = policy.nextReconnectDelay(
          attempt: attempt,
          elapsedMs: elapsedMs,
        );
        if (delay == null) {
          break;
        }
        scheduled.add(delay);
        elapsedMs += delay.inMilliseconds;
        attempt++;
      }

      expect(scheduled, const <Duration>[
        Duration(milliseconds: 500),
        Duration(seconds: 1),
        Duration(seconds: 2),
        Duration(seconds: 4),
        Duration(seconds: 8),
        Duration(seconds: 8),
        Duration(seconds: 8),
        Duration(seconds: 8),
        Duration(seconds: 8),
        Duration(seconds: 8),
        Duration(milliseconds: 4500),
      ]);
      expect(elapsedMs, 60000);
      expect(
        policy.nextReconnectDelay(attempt: attempt, elapsedMs: 60000),
        isNull,
      );
      expect(
        policy.nextReconnectDelay(attempt: 1, elapsedMs: 60001),
        isNull,
      );
    });

    test('支持测试显式注入固定短延迟序列快速收敛，不突破既有用例契约', () {
      const custom = <Duration>[
        Duration(milliseconds: 40),
        Duration(milliseconds: 80),
        Duration(milliseconds: 120),
      ];
      expect(
        NoticeLivenessPolicy.computeReconnectDelay(
          attempt: 1,
          elapsedMs: 0,
          fixedDelaysOverride: custom,
        ),
        const Duration(milliseconds: 40),
      );
      expect(
        NoticeLivenessPolicy.computeReconnectDelay(
          attempt: 3,
          elapsedMs: 120,
          fixedDelaysOverride: custom,
        ),
        const Duration(milliseconds: 120),
      );
      expect(
        NoticeLivenessPolicy.computeReconnectDelay(
          attempt: 4,
          elapsedMs: 240,
          fixedDelaysOverride: custom,
        ),
        isNull,
      );
    });
  });
}
