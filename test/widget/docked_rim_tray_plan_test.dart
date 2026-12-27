/// DockedRimTray 纯 widgets 执行计划五态渲染测试（`design/0075`，`spec/0003` <= 400 行）。
library;

import 'package:flutter/widgets.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:verdor_mobile/domain/timeline/plan_extractor.dart';
import 'package:verdor_mobile/ui/renderers/docked_rim_tray.dart';
import 'package:verdor_mobile/ui/theme/paper_ink_tokens.dart';

void main() {
  testWidgets('DockedRimTray 呈现 activeLabel、多步并行、explanation、blockedBy、全 skipped 与 failed', (
    tester,
  ) async {
    final tokens = VerdorThemeTokens.qinqiLight;

    const richPlan = SessionPlanModel(
      explanation: '按依赖顺序并行推进实现与验证',
      entries: <PlanStepModel>[
        PlanStepModel(id: 's1', title: '同步协议字段', status: PlanStepStatus.completed),
        PlanStepModel(
          id: 's2',
          title: '实现状态机归约',
          activeLabel: '正在实现状态机归约',
          status: PlanStepStatus.inProgress,
          blockedBy: <String>['s1'],
        ),
        PlanStepModel(
          id: 's3',
          title: '更新渲染组件',
          activeLabel: '正在更新渲染组件',
          status: PlanStepStatus.inProgress,
        ),
        PlanStepModel(
          id: 's4',
          title: '全仓门禁验收',
          status: PlanStepStatus.pending,
          blockedBy: <String>['s2'],
        ),
      ],
    );

    await tester.pumpWidget(
      Directionality(
        textDirection: TextDirection.ltr,
        child: DockedRimTray(tokens: tokens, activePlan: richPlan),
      ),
    );
    expect(find.text('正在实现状态机归约 · 等 2 项进行中'), findsOneWidget);
    expect(find.text('计划 1/4'), findsOneWidget);

    await tester.tap(find.byKey(const ValueKey<String>('rim_plan_header')));
    await tester.pump();
    expect(find.text('按依赖顺序并行推进实现与验证'), findsOneWidget);
    expect(find.text('实现状态机归约'), findsOneWidget);
    expect(find.text('等待前置步骤：同步协议字段'), findsNothing);
    expect(find.text('等待前置步骤：实现状态机归约'), findsOneWidget);

    // 全 skipped 退化态：不误报 0/0 或全部完成
    const allSkippedPlan = SessionPlanModel(
      entries: <PlanStepModel>[
        PlanStepModel(title: '跳过步骤一', status: PlanStepStatus.skipped),
        PlanStepModel(title: '跳过步骤二', status: PlanStepStatus.skipped),
      ],
    );
    await tester.pumpWidget(
      Directionality(
        textDirection: TextDirection.ltr,
        child: DockedRimTray(tokens: tokens, activePlan: allSkippedPlan),
      ),
    );
    await tester.pump();
    expect(find.textContaining('0/0'), findsNothing);
    expect(find.textContaining('全部完成'), findsNothing);
    expect(find.text('已跳过'), findsWidgets);

    // failed 警示态：不误报完成
    const failedPlan = SessionPlanModel(
      entries: <PlanStepModel>[
        PlanStepModel(title: '编译通过', status: PlanStepStatus.completed),
        PlanStepModel(title: '集成校验', status: PlanStepStatus.failed),
      ],
    );
    await tester.pumpWidget(
      Directionality(
        textDirection: TextDirection.ltr,
        child: DockedRimTray(tokens: tokens, activePlan: failedPlan),
      ),
    );
    await tester.pump();
    expect(find.textContaining('有失败项 1/2'), findsWidgets);
    expect(find.textContaining('全部完成'), findsNothing);
  });
}
