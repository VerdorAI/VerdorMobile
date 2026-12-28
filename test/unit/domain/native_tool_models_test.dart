/// 纯 Dart 原生工具领域模型、终态单调锁与 `TimelineReducer` 保序单测（`design/0093`，`spec/0003` <= 400 行）。
library;

import 'package:test/test.dart';
import 'package:verdor_mobile/domain/timeline/timeline_models.dart';

void main() {
  group('NativeToolPhase 终态单调守卫', () {
    test('isTerminal 精确区分终态与活跃态', () {
      expect(NativeToolPhase.preparing.isTerminal, isFalse);
      expect(NativeToolPhase.running.isTerminal, isFalse);
      expect(NativeToolPhase.waitingApproval.isTerminal, isFalse);
      expect(NativeToolPhase.waitingHuman.isTerminal, isFalse);

      expect(NativeToolPhase.succeeded.isTerminal, isTrue);
      expect(NativeToolPhase.failed.isTerminal, isTrue);
      expect(NativeToolPhase.denied.isTerminal, isTrue);
      expect(NativeToolPhase.cancelled.isTerminal, isTrue);
    });

    test('已进入终态后拒收任意非终态倒退并锁定先落定的权威终态', () {
      for (final terminal in const <NativeToolPhase>[
        NativeToolPhase.succeeded,
        NativeToolPhase.failed,
        NativeToolPhase.denied,
        NativeToolPhase.cancelled,
      ]) {
        for (final nonTerminal in const <NativeToolPhase>[
          NativeToolPhase.preparing,
          NativeToolPhase.running,
          NativeToolPhase.waitingApproval,
          NativeToolPhase.waitingHuman,
        ]) {
          expect(
            NativeToolPhase.mergePhase(terminal, nonTerminal),
            terminal,
          );
        }
      }

      // 已落定 denied 时，迟到的外部 failed 不得覆写权威拒绝结果
      expect(
        NativeToolPhase.mergePhase(
          NativeToolPhase.denied,
          NativeToolPhase.failed,
        ),
        NativeToolPhase.denied,
      );
    });

    test('活跃态允许合法跃迁但拒绝迟到 preparing 倒退', () {
      expect(
        NativeToolPhase.mergePhase(
          NativeToolPhase.preparing,
          NativeToolPhase.running,
        ),
        NativeToolPhase.running,
      );
      expect(
        NativeToolPhase.mergePhase(
          NativeToolPhase.running,
          NativeToolPhase.preparing,
        ),
        NativeToolPhase.running,
      );
      expect(
        NativeToolPhase.mergePhase(
          NativeToolPhase.running,
          NativeToolPhase.waitingHuman,
        ),
        NativeToolPhase.waitingHuman,
      );
      expect(
        NativeToolPhase.mergePhase(
          NativeToolPhase.waitingHuman,
          NativeToolPhase.running,
        ),
        NativeToolPhase.running,
      );
      expect(
        NativeToolPhase.mergePhase(
          NativeToolPhase.running,
          NativeToolPhase.succeeded,
        ),
        NativeToolPhase.succeeded,
      );
    });
  });

  group('NativeToolCardItem 与 TimelineReducer', () {
    test('稳定 ID 优先取 toolCallId，为空时回退 executionId', () {
      const withCallId = ArtifactNativeToolCard(
        toolCallId: 'tc_art_1',
        executionId: 'nt_exec_1',
        actionKey: 'create',
        phase: NativeToolPhase.preparing,
        action: NativeToolArtifactAction.create,
        title: '设计文档',
      );
      final itemA = NativeToolCardItem(seq: 10, card: withCallId);
      expect(itemA.id, 'native-tool-tc_art_1');

      const execOnly = ArtifactNativeToolCard(
        toolCallId: '',
        executionId: 'nt_exec_only',
        actionKey: 'create',
        phase: NativeToolPhase.running,
        action: NativeToolArtifactAction.create,
        title: '设计文档',
      );
      final itemB = NativeToolCardItem(seq: 10, card: execOnly);
      expect(itemB.id, 'native-tool-nt_exec_only');
    });

    test('同 seq 下 subOrder 严格保序：User(0) < Trace/NativeCard(1) < Assistant(2)，绝不伪造 seq+1', () {
      const user = UserMessageItem(seq: 10, id: 'm-10', text: '生成设计产物');
      const reply = AssistantMarkdownItem(
        seq: 11,
        id: 'm-11',
        markdown: '已生成架构文档，请查阅。',
      );
      const trace = ProcessTraceGroupItem(
        seq: 11,
        id: 'm-11-trace',
        summary: '过程步骤 · 1 项',
        steps: <String>['读取技能说明 · 「flutter-doc」'],
      );
      final nativeCard = NativeToolCardItem(
        seq: 11,
        card: const ArtifactNativeToolCard(
          toolCallId: 'tc_1',
          executionId: 'nt_1',
          actionKey: 'create',
          phase: NativeToolPhase.succeeded,
          action: NativeToolArtifactAction.create,
          artifactId: 'art_1',
          title: '架构文档',
          version: 1,
        ),
      );
      const nextUser = UserMessageItem(seq: 12, id: 'm-12', text: '继续完善');

      // 故意乱序输入，验证 NativeToolCardItem 与 ProcessTraceGroupItem 同处 subOrder=1 且排在正文之前
      final merged = TimelineReducer.merge(
        const <TimelineItem>[],
        <TimelineItem>[nextUser, reply, nativeCard, user, trace],
      );

      expect(merged, hasLength(5));
      expect(merged[0].id, 'm-10');
      expect(merged[1], isA<NativeToolCardItem>());
      expect(merged[1].seq, 11);
      expect(merged[2], isA<ProcessTraceGroupItem>());
      expect(merged[2].seq, 11);
      expect(merged[3], isA<AssistantMarkdownItem>());
      expect(merged[3].seq, 11);
      expect(merged[4].id, 'm-12');
      expect(merged[4].seq, 12);
    });

    test('upsertNativeToolCard 支持 executionId 升级归并、增量富化与终态防倒灌', () {
      // 1. 仅凭 executionId 创建准备态产物卡
      var timeline = TimelineReducer.upsertNativeToolCard(
        const <TimelineItem>[],
        seq: 20,
        card: const ArtifactNativeToolCard(
          toolCallId: '',
          executionId: 'nt_art_99',
          actionKey: 'create',
          phase: NativeToolPhase.preparing,
          action: NativeToolArtifactAction.create,
          title: '架构方案',
          typeName: 'document',
        ),
      );
      expect(timeline, hasLength(1));
      expect(timeline.single.id, 'native-tool-nt_art_99');

      // 2. 补齐 toolCallId 与 artifactId 并推进至终态 succeeded（原位收敛零双影）
      timeline = TimelineReducer.upsertNativeToolCard(
        timeline,
        seq: 22,
        card: const ArtifactNativeToolCard(
          toolCallId: 'tc_art_99',
          executionId: 'nt_art_99',
          actionKey: 'create',
          phase: NativeToolPhase.succeeded,
          action: NativeToolArtifactAction.create,
          artifactId: 'art_007',
          version: 1,
          fileCount: 3,
        ),
      );
      expect(timeline, hasLength(1));
      expect(timeline.single.id, 'native-tool-tc_art_99');
      expect(timeline.single.seq, 22);
      final settled = (timeline.single as NativeToolCardItem).card
          as ArtifactNativeToolCard;
      expect(settled.phase, NativeToolPhase.succeeded);
      expect(settled.artifactId, 'art_007');
      expect(settled.title, '架构方案');
      expect(settled.typeName, 'document');
      expect(settled.version, 1);
      expect(settled.fileCount, 3);
      expect(settled.isInteractiveReady, isTrue);

      // 3. 迟到非终态 running 帧企图倒退阶段与清空字段 -> 被终态单调锁完全拦截
      timeline = TimelineReducer.upsertNativeToolCard(
        timeline,
        seq: 23,
        card: const ArtifactNativeToolCard(
          toolCallId: 'tc_art_99',
          executionId: 'nt_art_99',
          actionKey: 'create',
          phase: NativeToolPhase.running,
          action: NativeToolArtifactAction.create,
          artifactId: '',
          title: '',
        ),
      );
      expect(timeline, hasLength(1));
      final guarded = (timeline.single as NativeToolCardItem).card
          as ArtifactNativeToolCard;
      expect(guarded.phase, NativeToolPhase.succeeded);
      expect(guarded.artifactId, 'art_007');
      expect(guarded.title, '架构方案');
    });

    test('merge 合并重复 NativeToolCardItem 时同样施加终态单调守卫', () {
      final settled = NativeToolCardItem(
        seq: 30,
        card: const BrowserNativeToolCard(
          toolCallId: 'tc_br_1',
          executionId: 'nt_br_1',
          actionKey: 'temporary_release',
          phase: NativeToolPhase.succeeded,
          action: NativeToolBrowserAction.temporaryRelease,
          displayHost: 'accounts.example.com',
          releaseReason: '请完成扫码登录',
        ),
      );
      final stale = NativeToolCardItem(
        seq: 29,
        card: const BrowserNativeToolCard(
          toolCallId: 'tc_br_1',
          executionId: 'nt_br_1',
          actionKey: 'temporary_release',
          phase: NativeToolPhase.waitingHuman,
          action: NativeToolBrowserAction.temporaryRelease,
          displayHost: 'accounts.example.com',
        ),
      );

      final merged = TimelineReducer.merge(
        <TimelineItem>[settled],
        <TimelineItem>[stale],
      );
      expect(merged, hasLength(1));
      final card = (merged.single as NativeToolCardItem).card
          as BrowserNativeToolCard;
      expect(card.phase, NativeToolPhase.succeeded);
      expect(card.releaseReason, '请完成扫码登录');
      expect(merged.single.seq, 30);
    });
  });
}
