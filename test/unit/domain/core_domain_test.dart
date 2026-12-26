/// 纯 Dart 领域状态机与 TOFU 信任校验单测（零 Flutter 依赖，毫秒级运行）。
library;

import 'package:test/test.dart';
import 'package:verdor_mobile/core/errors/verdor_error.dart';
import 'package:verdor_mobile/core/utils/fingerprint_format.dart';
import 'package:verdor_mobile/domain/approval/approval_models.dart';
import 'package:verdor_mobile/domain/recovery/session_recovery.dart';
import 'package:verdor_mobile/domain/timeline/timeline_models.dart';
import 'package:verdor_mobile/platform/platform_ports.dart';
import 'package:verdor_mobile/transport/transport_contracts.dart';

void main() {
  group('TimelineReducer', () {
    test('按 seq 单调排序并对重复 seq 幂等去重', () {
      const first = UserMessageItem(seq: 3, id: 'u3', text: '旧版本');
      const second = UserMessageItem(seq: 1, id: 'u1', text: '首条消息');
      const updated = UserMessageItem(seq: 3, id: 'u3', text: '更新版本');

      final merged = TimelineReducer.merge(
        const <TimelineItem>[first],
        const <TimelineItem>[second, updated],
      );

      expect(merged.map((e) => e.seq).toList(), <int>[1, 3]);
      expect((merged.last as UserMessageItem).text, '更新版本');
      expect(TimelineReducer.latestSeq(merged), 3);
    });

    test('同 seq 拆分的过程轨与助手正文按 subOrder 稳定排序且绝不吞掉相邻 seq 消息', () {
      const user1 = UserMessageItem(seq: 10, id: 'm-user-10', text: '修复并发锁');
      const trace2 = ProcessTraceGroupItem(
        seq: 11,
        id: 'm-asst-11-trace',
        summary: '过程步骤 · 2 项',
        steps: <String>['调用 read_file', '调用 edit_file'],
      );
      const reply2 = AssistantMarkdownItem(
        seq: 11,
        id: 'm-asst-11',
        markdown: '已完成互斥锁修复并通过回归验证。',
      );
      const toolNext = ProcessTraceGroupItem(
        seq: 12,
        id: 'm-tool-12-trace',
        summary: '过程步骤 · 1 项',
        steps: <String>['返回 go_test'],
      );

      // 故意乱序输入同 seq 的正文与过程轨，验证 ProcessTraceGroupItem 恒排在 AssistantMarkdownItem 之前且不占用 seq=12
      final merged = TimelineReducer.merge(
        const <TimelineItem>[],
        const <TimelineItem>[toolNext, reply2, user1, trace2],
      );

      expect(merged, hasLength(4));
      expect(merged[0].id, 'm-user-10');
      expect(merged[1], isA<ProcessTraceGroupItem>());
      expect(merged[1].id, 'm-asst-11-trace');
      expect(merged[1].seq, 11);
      expect(merged[2], isA<AssistantMarkdownItem>());
      expect(
        (merged[2] as AssistantMarkdownItem).markdown,
        '已完成互斥锁修复并通过回归验证。',
      );
      expect(merged[2].seq, 11);
      expect(merged[3].id, 'm-tool-12-trace');
      expect(merged[3].seq, 12);
    });
  });

  group('ApprovalCoordinator (First-Decision-Wins)', () {
    test('本机裁决与他端抢先裁决遵循先到先得不可覆盖', () {
      const initial = <PendingApproval>[
        PendingApproval(
          approvalId: 'a1',
          sessionId: 's1',
          deviceName: 'MacBook Pro',
          projectName: '幽篁后端',
          title: '运行单测',
          commandPreview: 'go test ./...',
        ),
      ];

      final afterRemote = ApprovalCoordinator.applyRemoteResolution(
        initial,
        approvalId: 'a1',
        resolvedByDevice: 'MacBook Pro',
      );
      expect(ApprovalCoordinator.countPending(afterRemote), 0);
      expect(afterRemote.first.state, ApprovalDecisionState.resolvedElsewhere);

      // 已在他端裁决后，本机迟到点击不得覆写状态
      final afterLateLocal = ApprovalCoordinator.applyLocalDecision(
        afterRemote,
        approvalId: 'a1',
        allow: false,
      );
      expect(
        afterLateLocal.first.state,
        ApprovalDecisionState.resolvedElsewhere,
      );
    });
  });

  group('SessionRecoveryCoordinator', () {
    test('窗口内切回前台走 after_seq 增量补流，超窗或 StreamGap 降级全量快照', () {
      final resume = SessionRecoveryCoordinator.plan(
        localLatestSeq: 120,
        transportAlive: false,
        streamGapReported: false,
        remoteHeadSeq: 160,
      );
      expect(resume.kind, RecoveryActionKind.resumeFromSeq);
      expect(resume.afterSeq, 120);
      expect(resume.mustReconnectTransport, isTrue);

      final gap = SessionRecoveryCoordinator.plan(
        localLatestSeq: 120,
        transportAlive: true,
        streamGapReported: true,
      );
      expect(gap.kind, RecoveryActionKind.fetchFullSnapshot);

      final overflow = SessionRecoveryCoordinator.plan(
        localLatestSeq: 10,
        transportAlive: true,
        streamGapReported: false,
        remoteHeadSeq: 3000,
      );
      expect(overflow.kind, RecoveryActionKind.fetchFullSnapshot);
    });
  });

  group('TofuTrustStore', () {
    test('首次连接钉扎，指纹一致放行，指纹篡改抛出高危阻断异常', () async {
      final store = TofuTrustStore(InMemorySecureStorage());
      const fpA = <int>[0xa4, 0xf9, 0x02, 0xc8];
      const fpB = <int>[0xff, 0x00, 0x11, 0x22];

      expect(formatFingerprint(fpA), 'a4f9-02c8');
      expect(
        await store.verifyOrPin(daemonId: 'd1', observedSha256: fpA),
        isTrue,
      );
      expect(
        await store.verifyOrPin(daemonId: 'd1', observedSha256: fpA),
        isFalse,
      );

      await expectLater(
        () => store.verifyOrPin(daemonId: 'd1', observedSha256: fpB),
        throwsA(
          isA<VerdorError>().having(
            (e) => e.kind,
            'kind',
            VerdorErrorKind.trustPinMismatch,
          ),
        ),
      );
    });
  });
}
