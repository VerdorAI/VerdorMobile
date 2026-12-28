/// BUG 0195 移动端前景异步等待态（`WAITING_ASYNC`）防回归单测（P0-1 防 switch 直落清零与全生命周期同步）。
library;

import 'package:fixnum/fixnum.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:verdor_mobile/core/gen/verdor/core/v1/common.pbenum.dart'
    as commonv1;
import 'package:verdor_mobile/core/gen/verdor/core/v1/session.pb.dart'
    as sessionv1;
import 'package:verdor_mobile/data/grpc_mobile_repositories.dart';
import 'package:verdor_mobile/data/mobile_repositories.dart';
import 'package:verdor_mobile/features/workspace_state.dart';

class _SeededWaitingNotifier extends MobileWorkspaceNotifier {
  @override
  Future<void> syncLiveActivity({bool enabled = true}) async {}

  @override
  MobileWorkspaceState build() {
    return const MobileWorkspaceState(
      isBootstrapping: false,
      activeDeviceId: 'dev-1',
      activeSessionId: 'sess-1',
      activeTurnRunning: true,
      sessions: <SessionSummary>[
        SessionSummary(
          sessionId: 'sess-1',
          projectName: 'VerdorDaemon',
          branchName: 'master',
          deviceId: 'dev-1',
          title: '异步任务会话',
          subtitle: '',
          timeLabel: '执行中',
          isRunning: true,
        ),
      ],
    );
  }
}

void main() {
  group('BUG 0195 · 移动端前景异步等待态映射与防直落回归', () {
    test('mapSessionSummary 准确映射 WAITING_ASYNC 为主对话静默已收束，不显示等待后台或执行中', () {
      final waiting = GrpcSessionRepository.mapSessionSummary(
        sessionv1.SessionSummary(
          sessionId: 'sess-w',
          title: '等待子代理',
          turnStatus: commonv1.TurnStatus.TURN_STATUS_RUNNING,
          foregroundPhase:
              commonv1.SessionForegroundPhase.SESSION_FOREGROUND_PHASE_WAITING_ASYNC,
        ),
        deviceId: 'dev-1',
      );
      expect(waiting.isRunning, isFalse);
      expect(waiting.isWaitingAsync, isTrue);
      expect(waiting.timeLabel, isNot('等待后台'));
      expect(waiting.timeLabel, isNot('执行中'));

      final settled = GrpcSessionRepository.mapSessionSummary(
        sessionv1.SessionSummary(
          sessionId: 'sess-done',
          title: '已结束',
          turnStatus: commonv1.TurnStatus.TURN_STATUS_COMPLETED,
          foregroundPhase:
              commonv1.SessionForegroundPhase.SESSION_FOREGROUND_PHASE_WAITING_ASYNC,
        ),
        deviceId: 'dev-1',
      );
      expect(settled.isRunning, isFalse);
      expect(settled.isWaitingAsync, isFalse);
    });

    test('P0-1: runtimeStateChanged 置 WAITING_ASYNC 后紧跟 heartbeat / subagentUpdated / thinkingDelta 绝不洗白', () {
      final container = ProviderContainer(
        overrides: [
          mobileWorkspaceProvider.overrideWith(_SeededWaitingNotifier.new),
        ],
      );
      addTearDown(container.dispose);
      final notifier = container.read(mobileWorkspaceProvider.notifier);

      // 1. 收到 runtimeStateChanged(WAITING_ASYNC)
      notifier.applySessionFrameForTesting(
        'sess-1',
        sessionv1.SessionServerFrame(
          sessionId: 'sess-1',
          seq: Int64(10),
          runtimeStateChanged: sessionv1.RuntimeStateChangedEvent(
            runtimeState: sessionv1.SessionRuntimeState(
              turnStatus: commonv1.TurnStatus.TURN_STATUS_RUNNING,
              foregroundPhase:
                  commonv1.SessionForegroundPhase.SESSION_FOREGROUND_PHASE_WAITING_ASYNC,
            ),
          ),
        ),
      );
      var cur = container.read(mobileWorkspaceProvider).sessions.first;
      expect(cur.isRunning, isFalse);
      expect(cur.isWaitingAsync, isTrue);
      expect(cur.timeLabel, isNot('等待后台'));
      expect(cur.timeLabel, isNot('执行中'));
      expect(container.read(mobileWorkspaceProvider).activeTurnRunning, isFalse);

      // 2. 紧随 heartbeat / subagentUpdated / thinkingDelta 不得直落覆写 isWaitingAsync
      notifier.applySessionFrameForTesting(
        'sess-1',
        sessionv1.SessionServerFrame(
          sessionId: 'sess-1',
          seq: Int64(0),
          heartbeat: sessionv1.SessionHeartbeatEvent(latestSeq: Int64(10)),
        ),
      );
      notifier.applySessionFrameForTesting(
        'sess-1',
        sessionv1.SessionServerFrame(
          sessionId: 'sess-1',
          seq: Int64(11),
          subagentUpdated: sessionv1.SubagentUpdatedEvent(),
        ),
      );
      notifier.applySessionFrameForTesting(
        'sess-1',
        sessionv1.SessionServerFrame(
          sessionId: 'sess-1',
          seq: Int64(12),
          thinkingDelta: sessionv1.ThinkingDeltaEvent(
            delta: 'child step',
            subagentId: 'agy-subagent:tc-1',
          ),
        ),
      );
      notifier.applySessionFrameForTesting(
        'sess-1',
        sessionv1.SessionServerFrame(
          sessionId: 'sess-1',
          seq: Int64(12),
          textDelta: sessionv1.TextDeltaEvent(
            delta: 'child text',
            subagentId: 'agy-subagent:tc-1',
          ),
        ),
      );
      cur = container.read(mobileWorkspaceProvider).sessions.first;
      expect(cur.isRunning, isFalse);
      expect(cur.isWaitingAsync, isTrue);
      expect(cur.timeLabel, isNot('等待后台'));
      expect(container.read(mobileWorkspaceProvider).activeTurnRunning, isFalse);

      // 2b. Q-17：主线（subagentId == ''）textDelta / thinkingDelta 必须同步唤醒 activeTurnRunning 与列表摘要
      notifier.applySessionFrameForTesting(
        'sess-1',
        sessionv1.SessionServerFrame(
          sessionId: 'sess-1',
          seq: Int64(13),
          thinkingDelta: sessionv1.ThinkingDeltaEvent(delta: 'main thinking'),
        ),
      );
      cur = container.read(mobileWorkspaceProvider).sessions.first;
      expect(cur.isRunning, isTrue);
      expect(cur.isWaitingAsync, isFalse);
      expect(container.read(mobileWorkspaceProvider).activeTurnRunning, isTrue);

      // 切回 WAITING_ASYNC 后再验证主线 textDelta 同样双向同步
      notifier.applySessionFrameForTesting(
        'sess-1',
        sessionv1.SessionServerFrame(
          sessionId: 'sess-1',
          seq: Int64(14),
          runtimeStateChanged: sessionv1.RuntimeStateChangedEvent(
            runtimeState: sessionv1.SessionRuntimeState(
              turnStatus: commonv1.TurnStatus.TURN_STATUS_RUNNING,
              foregroundPhase:
                  commonv1.SessionForegroundPhase.SESSION_FOREGROUND_PHASE_WAITING_ASYNC,
            ),
          ),
        ),
      );
      expect(container.read(mobileWorkspaceProvider).activeTurnRunning, isFalse);
      notifier.applySessionFrameForTesting(
        'sess-1',
        sessionv1.SessionServerFrame(
          sessionId: 'sess-1',
          seq: Int64(15),
          textDelta: sessionv1.TextDeltaEvent(delta: 'main wake reply'),
        ),
      );
      cur = container.read(mobileWorkspaceProvider).sessions.first;
      expect(cur.isRunning, isTrue);
      expect(cur.isWaitingAsync, isFalse);
      expect(container.read(mobileWorkspaceProvider).activeTurnRunning, isTrue);

      // 3. turnSettled 立即清零 isWaitingAsync；watchAttached 携带 WAITING_ASYNC 正确水合且主对话不标运行中
      notifier.applySessionFrameForTesting(
        'sess-1',
        sessionv1.SessionServerFrame(
          sessionId: 'sess-1',
          seq: Int64(16),
          turnSettled: sessionv1.TurnSettledEvent(
            status: commonv1.TurnStatus.TURN_STATUS_COMPLETED,
          ),
        ),
      );
      cur = container.read(mobileWorkspaceProvider).sessions.first;
      expect(cur.isRunning, isFalse);
      expect(cur.isWaitingAsync, isFalse);

      notifier.applySessionFrameForTesting(
        'sess-1',
        sessionv1.SessionServerFrame(
          sessionId: 'sess-1',
          seq: Int64(17),
          watchAttached: sessionv1.WatchAttachedEvent(
            turnStatus: commonv1.TurnStatus.TURN_STATUS_RUNNING,
            runtimeState: sessionv1.SessionRuntimeState(
              turnStatus: commonv1.TurnStatus.TURN_STATUS_RUNNING,
              foregroundPhase:
                  commonv1.SessionForegroundPhase.SESSION_FOREGROUND_PHASE_WAITING_ASYNC,
            ),
          ),
        ),
      );
      cur = container.read(mobileWorkspaceProvider).sessions.first;
      expect(cur.isRunning, isFalse);
      expect(cur.isWaitingAsync, isTrue);
      expect(cur.timeLabel, isNot('等待后台'));
      expect(container.read(mobileWorkspaceProvider).activeTurnRunning, isFalse);
    });
  });
}
