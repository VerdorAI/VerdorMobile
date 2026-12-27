/// 服务端权威执行计划槽位归约、单调去重、平滑降级与 Protobuf 映射纯 Dart 单测（`design/0075`，`spec/0003` <= 400 行）。
library;

import 'package:fixnum/fixnum.dart';
import 'package:test/test.dart';
import 'package:verdor_mobile/core/gen/verdor/core/v1/session.pb.dart'
    as sessionv1;
import 'package:verdor_mobile/data/grpc_mobile_repositories.dart';
import 'package:verdor_mobile/domain/timeline/plan_extractor.dart';

SessionPlanModel _plan({
  String planId = 'default',
  String subagentId = '',
  bool isChecklist = true,
  String title = '',
  String explanation = '',
  int revision = 1,
  int updatedUnixMs = 1000,
  List<PlanStepModel> entries = const <PlanStepModel>[],
}) => SessionPlanModel(
  planId: planId,
  subagentId: subagentId,
  isChecklist: isChecklist,
  title: title,
  explanation: explanation,
  revision: revision,
  updatedUnixMs: updatedUnixMs,
  entries: entries,
);

void main() {
  group('PlanStepModel 扩展字段与 displayActiveLabel', () {
    test('保持向后兼容默认值并仅在进行中时优先返回 activeLabel', () {
      const legacy = PlanStepModel(title: '同步协议契约', status: PlanStepStatus.pending);
      expect(legacy.id, isEmpty);
      expect(legacy.activeLabel, isEmpty);
      expect(legacy.description, isEmpty);
      expect(legacy.priority, isEmpty);
      expect(legacy.blockedBy, isEmpty);
      expect(legacy.owner, isEmpty);
      expect(legacy.displayActiveLabel, '同步协议契约');

      const running = PlanStepModel(
        id: 'step-2',
        title: '落地状态机归约',
        status: PlanStepStatus.inProgress,
        activeLabel: '正在落地状态机归约',
        description: '接入 planUpdated 事件与能力协商',
        priority: 'high',
        blockedBy: <String>['step-1'],
        owner: 'stage-5b',
      );
      expect(running.displayActiveLabel, '正在落地状态机归约');

      const done = PlanStepModel(
        id: 'step-3',
        title: '验证红线门禁',
        status: PlanStepStatus.completed,
        activeLabel: '正在验证红线门禁',
      );
      expect(done.displayActiveLabel, '验证红线门禁');
    });
  });

  group('SessionPlanReducer 槽位归约、单调去重与隔离（design/0075）', () {
    test('按 (subagentId, planId) 维护槽位并基于 revision 单调去重与墓碑防复活', () {
      final highWater = <String, int>{};
      var plans = const <SessionPlanModel>[];

      plans = SessionPlanReducer.applyPlanUpdate(
        current: plans,
        plan: _plan(
          revision: 10,
          entries: const <PlanStepModel>[
            PlanStepModel(title: '步骤一', status: PlanStepStatus.inProgress),
          ],
        ),
        highWaterRevisions: highWater,
      );
      expect(plans, hasLength(1));
      expect(plans.single.revision, 10);

      // 更旧 revision 与相同 revision 的重复非移除帧均忽略且保持列表引用不变
      final afterStale = SessionPlanReducer.applyPlanUpdate(
        current: plans,
        plan: _plan(revision: 8, updatedUnixMs: 2000),
        highWaterRevisions: highWater,
      );
      expect(identical(afterStale, plans), isTrue);

      final afterDup = SessionPlanReducer.applyPlanUpdate(
        current: plans,
        plan: _plan(revision: 10, updatedUnixMs: 1500),
        highWaterRevisions: highWater,
      );
      expect(identical(afterDup, plans), isTrue);

      // 新增独立子代理槽位不影响主会话
      plans = SessionPlanReducer.applyPlanUpdate(
        current: plans,
        plan: _plan(
          subagentId: 'sub-worker-1',
          revision: 11,
          updatedUnixMs: 1200,
          entries: const <PlanStepModel>[
            PlanStepModel(title: '子代理任务', status: PlanStepStatus.inProgress),
          ],
        ),
        highWaterRevisions: highWater,
      );
      expect(plans, hasLength(2));

      // 更旧 revision 的 removed 帧不得误删当前槽位
      expect(
        SessionPlanReducer.applyPlanUpdate(
          current: plans,
          plan: _plan(revision: 9),
          removed: true,
          highWaterRevisions: highWater,
        ),
        hasLength(2),
      );

      // 更新 revision 的 removed 帧精准删除主会话槽位并保留子代理槽位
      plans = SessionPlanReducer.applyPlanUpdate(
        current: plans,
        plan: _plan(revision: 15),
        removed: true,
        highWaterRevisions: highWater,
      );
      expect(plans, hasLength(1));
      expect(plans.single.subagentId, 'sub-worker-1');

      // 删除后迟到的旧帧（revision 12 < 墓碑 15）绝不复活槽位
      final afterZombie = SessionPlanReducer.applyPlanUpdate(
        current: plans,
        plan: _plan(
          revision: 12,
          entries: const <PlanStepModel>[
            PlanStepModel(title: '迟到旧帧', status: PlanStepStatus.pending),
          ],
        ),
        highWaterRevisions: highWater,
      );
      expect(afterZombie, hasLength(1));

      // 更高 revision (18) 的新计划正常重建槽位
      plans = SessionPlanReducer.applyPlanUpdate(
        current: plans,
        plan: _plan(
          revision: 18,
          updatedUnixMs: 3000,
          entries: const <PlanStepModel>[
            PlanStepModel(title: '新一轮计划', status: PlanStepStatus.inProgress),
          ],
        ),
        highWaterRevisions: highWater,
      );
      expect(
        SessionPlanReducer.selectPrimaryChecklist(plans)?.entries.single.title,
        '新一轮计划',
      );
    });

    test('严格隔离外部子代理与 markdown 提案，并按 updatedUnixMs DESC, revision DESC 选取主清单', () {
      final normalized = SessionPlanReducer.normalizeSnapshots(<SessionPlanModel>[
        _plan(
          planId: 'plan-old',
          revision: 30,
          updatedUnixMs: 1000,
          entries: const <PlanStepModel>[
            PlanStepModel(title: '旧时间戳高版本', status: PlanStepStatus.pending),
          ],
        ),
        _plan(
          planId: 'plan-tie-low-rev',
          revision: 12,
          updatedUnixMs: 2500,
          entries: const <PlanStepModel>[
            PlanStepModel(title: '同时间戳低修订', status: PlanStepStatus.pending),
          ],
        ),
        _plan(
          planId: 'plan-tie-high-rev',
          revision: 22,
          updatedUnixMs: 2500,
          entries: const <PlanStepModel>[
            PlanStepModel(title: '同时间戳高修订胜出', status: PlanStepStatus.inProgress),
          ],
        ),
        _plan(
          planId: 'proposed:item-1',
          isChecklist: false,
          revision: 99,
          updatedUnixMs: 9999,
          entries: const <PlanStepModel>[
            PlanStepModel(title: 'Markdown 方案不得污染', status: PlanStepStatus.pending),
          ],
        ),
        _plan(
          subagentId: 'sub-9',
          revision: 99,
          updatedUnixMs: 9999,
          entries: const <PlanStepModel>[
            PlanStepModel(title: '子代理计划不得抢占', status: PlanStepStatus.inProgress),
          ],
        ),
      ]);

      final primary = SessionPlanReducer.selectPrimaryChecklist(normalized);
      expect(primary?.planId, 'plan-tie-high-rev');
      expect(primary?.entries.single.title, '同时间戳高修订胜出');

      final isolatedOnly = SessionPlanReducer.selectPrimaryChecklist(
        normalized.where((p) => p.subagentId.isNotEmpty || !p.isChecklist),
      );
      expect(isolatedOnly, isNull);
    });
  });

  group('权威判据（新版空态不回退 vs 旧版兜底）与 Protobuf 映射', () {
    const legacyToolEvents = <PlanToolEvent>[
      PlanToolEvent(
        toolName: 'TodoWrite',
        inputJson:
            '{"todos":[{"id":"t1","content":"实现协议适配","activeForm":"正在实现协议适配",'
            '"description":"兼容旧版节点 JSON 载荷","status":"inProgress","priority":"high",'
            '"blockedBy":["t0"],"owner":"main"}]}',
      ),
    ];

    test('新版空态绝不回退旧工具消息，旧版 Daemon 平滑降级并解析扩展元数据', () {
      expect(
        SessionPlanReducer.resolveActivePlan(
          serverPlans: const <SessionPlanModel>[],
          daemonSupportsServerPlans: true,
          hasServerPlans: false,
          fallbackToolEvents: legacyToolEvents,
        ),
        isNull,
      );
      expect(
        SessionPlanReducer.resolveActivePlan(
          serverPlans: const <SessionPlanModel>[],
          daemonSupportsServerPlans: false,
          hasServerPlans: true,
          fallbackToolEvents: legacyToolEvents,
        ),
        isNull,
      );

      final fallback = SessionPlanReducer.resolveActivePlan(
        serverPlans: const <SessionPlanModel>[],
        daemonSupportsServerPlans: false,
        hasServerPlans: false,
        fallbackToolEvents: legacyToolEvents,
      );
      final step = fallback!.entries.single;
      expect(step.id, 't1');
      expect(step.title, '实现协议适配');
      expect(step.activeLabel, '正在实现协议适配');
      expect(step.description, '兼容旧版节点 JSON 载荷');
      expect(step.status, PlanStepStatus.inProgress);
      expect(step.priority, 'high');
      expect(step.blockedBy, <String>['t0']);
      expect(step.owner, 'main');
    });

    test('mapSessionPlanSnapshot 完整映射 5 态与元数据并校验 session_plans.v1 能力位', () {
      expect(
        GrpcNodeRepository.supportsServerPlans(const <String>['session_plans.v1']),
        isTrue,
      );
      expect(
        GrpcNodeRepository.supportsServerPlans(const <String>['stream_gap.v1']),
        isFalse,
      );

      final mapped = GrpcSessionRepository.mapSessionPlanSnapshot(
        sessionv1.SessionPlanSnapshot(
          planId: '',
          kind: sessionv1.PlanKind.PLAN_KIND_CHECKLIST,
          title: '核心发版清单',
          explanation: '先对齐契约，再跑全仓测试',
          revision: Int64(42),
          updatedUnixMs: Int64(1735200000000),
          entries: <sessionv1.SessionPlanEntry>[
            sessionv1.SessionPlanEntry(
              id: 's1',
              content: '完成协议同步',
              status: sessionv1.PlanEntryStatus.PLAN_ENTRY_STATUS_COMPLETED,
            ),
            sessionv1.SessionPlanEntry(
              id: 's2',
              content: '升级状态机',
              activeLabel: '正在升级移动端状态机',
              description: '处理 planUpdated 与回退重做',
              status: sessionv1.PlanEntryStatus.PLAN_ENTRY_STATUS_IN_PROGRESS,
              priority: 'high',
              blockedBy: <String>['s1'],
              owner: 'mobile',
            ),
            sessionv1.SessionPlanEntry(
              id: 's3',
              content: '旧版兼容检查',
              status: sessionv1.PlanEntryStatus.PLAN_ENTRY_STATUS_SKIPPED,
            ),
            sessionv1.SessionPlanEntry(
              id: 's4',
              content: '失败兜底告警',
              status: sessionv1.PlanEntryStatus.PLAN_ENTRY_STATUS_FAILED,
            ),
            sessionv1.SessionPlanEntry(
              id: 's5',
              content: '最终归档',
              status: sessionv1.PlanEntryStatus.PLAN_ENTRY_STATUS_PENDING,
              blockedBy: <String>['s2'],
            ),
          ],
        ),
      );
      expect(mapped.planId, 'default');
      expect(mapped.isChecklist, isTrue);
      expect(mapped.title, '核心发版清单');
      expect(mapped.explanation, '先对齐契约，再跑全仓测试');
      expect(mapped.revision, 42);
      expect(mapped.entries.map((e) => e.status), <PlanStepStatus>[
        PlanStepStatus.completed,
        PlanStepStatus.inProgress,
        PlanStepStatus.skipped,
        PlanStepStatus.failed,
        PlanStepStatus.pending,
      ]);
      expect(mapped.entries[1].activeLabel, '正在升级移动端状态机');
      expect(mapped.entries[1].blockedBy, <String>['s1']);
      expect(mapped.entries[1].owner, 'mobile');

      final mappedMd = GrpcSessionRepository.mapSessionPlanSnapshot(
        sessionv1.SessionPlanSnapshot(
          planId: 'proposed:p1',
          kind: sessionv1.PlanKind.PLAN_KIND_MARKDOWN,
          markdownContent: '# 提案正文',
        ),
      );
      expect(mappedMd.isChecklist, isFalse);
    });
  });
}
