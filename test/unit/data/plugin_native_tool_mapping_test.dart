/// 开放插件时间线动作卡 Protobuf 映射、高低信号分流与右侧通配蓝图校验单测（`design/0097`，`spec/0003` <= 400 行）。
library;

import 'package:test/test.dart';
import 'package:verdor_mobile/core/gen/verdor/core/v1/native_tool.pb.dart'
    as ntpb;
import 'package:verdor_mobile/core/gen/verdor/core/v1/plugin.pb.dart'
    as pluginv1;
import 'package:verdor_mobile/core/gen/verdor/core/v1/session.pb.dart'
    as sessionv1;
import 'package:verdor_mobile/data/grpc_plugin_repository.dart';
import 'package:verdor_mobile/data/native_tool_mapper.dart';
import 'package:verdor_mobile/domain/sdui/plugin_window_models.dart';
import 'package:verdor_mobile/domain/timeline/timeline_models.dart';

typedef _Ph = ntpb.NativeToolPhase;
typedef _ActKind = ntpb.PluginToolActionKind;

ntpb.ToolInvocationMeta _pluginMeta({
  _Ph phase = _Ph.NATIVE_TOOL_PHASE_SUCCEEDED,
  String canonicalName = 'plugin__verdor-github__get_pr_checks',
  String serverId = 'verdor-github',
  String execId = 'nt_plugin_1',
  ntpb.PluginToolDetail? plugin,
}) => ntpb.ToolInvocationMeta(
  origin: ntpb.ToolOrigin.TOOL_ORIGIN_VERDOR_PLUGIN,
  canonicalName: canonicalName,
  serverId: serverId,
  nativeAction: 'get_pr_checks',
  nativeExecutionId: execId,
  phase: phase,
  plugin: plugin,
);

void main() {
  group('PluginNativeToolCard 映射、脱敏与限额裁剪', () {
    test('完整映射 1..15 字段、执行徽标/字段/动作上限裁剪与虚拟路径脱敏', () {
      final meta = _pluginMeta(
        plugin: ntpb.PluginToolDetail(
          pluginId: 'verdor-github',
          pluginDisplayName: 'GitHub',
          toolName: 'get_pr_checks',
          requiresApproval: true,
          title: '已检查 PR #251 流水线',
          subtitle: '来自 /Users/dev/.verdor/daemon/p/0123456789abcdef/repo',
          icon: 'git-pull-request',
          tone: 'done',
          badges: <ntpb.PluginToolBadge>[
            ntpb.PluginToolBadge(label: '10 通过', tone: 'done'),
            ntpb.PluginToolBadge(label: '2 失败', tone: 'destructive'),
            ntpb.PluginToolBadge(label: '待复核', tone: 'amber'),
            ntpb.PluginToolBadge(label: 'main', tone: 'muted'),
            ntpb.PluginToolBadge(label: '超限应丢弃', tone: 'default'),
          ],
          fields: <ntpb.PluginToolField>[
            for (var i = 1; i <= 7; i++)
              ntpb.PluginToolField(label: '字段$i', value: i == 1 ? '.verdor/daemon/p/abcdef0123456789/lib/app.dart' : '值$i', monospace: i == 1),
          ],
          actions: <ntpb.PluginToolAction>[
            ntpb.PluginToolAction(id: 'open_pr', label: '查看 PR 检查', icon: 'external-link', tone: 'primary', kind: _ActKind.PLUGIN_TOOL_ACTION_KIND_OPEN_VIEW, targetId: 'pr-VerdorAI/VerdorDaemon#251', payloadJson: '{"openSheet":true}'),
            ntpb.PluginToolAction(id: 'invalid_kind', label: '未知应丢弃', kind: _ActKind.PLUGIN_TOOL_ACTION_KIND_UNSPECIFIED),
            ntpb.PluginToolAction(id: 'rerun', label: '重跑检查', kind: _ActKind.PLUGIN_TOOL_ACTION_KIND_INVOKE_ACTION, targetId: 'rerun_checks', requiresConfirmation: true),
            ntpb.PluginToolAction(id: 'nav', label: '定位源码', kind: _ActKind.PLUGIN_TOOL_ACTION_KIND_NAVIGATE_TARGET, payloadJson: '{"module":"files","mountId":"m1","relativePath":"lib/app.dart"}'),
            ntpb.PluginToolAction(id: 'extra_4th', label: '第4动作应丢弃', kind: _ActKind.PLUGIN_TOOL_ACTION_KIND_OPEN_WINDOW, targetId: 'main'),
          ],
          compactSduiTitle: '失败检查明细',
          compactSduiJson: '[{"id":"n1","kind":"text","text":"lint failed"}]',
          hasLiveProgress: true,
          cardSchemaVersion: 1,
        ),
      );

      final card =
          NativeToolMapper.fromProto(meta, toolCallId: 'tc_gh_1')!
              as PluginNativeToolCard;
      expect(card.pluginId, 'verdor-github');
      expect(card.pluginDisplayName, 'GitHub');
      expect(card.toolName, 'get_pr_checks');
      expect(card.requiresApproval, isTrue);
      expect(card.title, '已检查 PR #251 流水线');
      expect(card.subtitle, isNot(contains('.verdor/daemon/p/')));
      expect(card.subtitle, contains('<workspace>'));
      expect(card.icon, 'git-pull-request');
      expect(card.tone, 'done');
      expect(card.badges, hasLength(4));
      expect(card.fields, hasLength(6));
      expect(card.fields.first.value, '<workspace>/lib/app.dart');
      expect(card.fields.first.monospace, isTrue);
      expect(card.actions, hasLength(3));
      expect(card.actions[0].kind, PluginToolActionKindModel.openView);
      expect(card.actions[1].kind, PluginToolActionKindModel.invokeAction);
      expect(card.actions[1].requiresConfirmation, isTrue);
      expect(card.actions[2].kind, PluginToolActionKindModel.navigateTarget);
      expect(card.compactSduiTitle, '失败检查明细');
      expect(card.hasLiveProgress, isTrue);
      expect(card.cardSchemaVersion, 1);
      expect(card.hasRichContent, isTrue);
    });

    test('高低信号分流：富卡片/实时进度/阻断错误升格独立微卡，旧版轻量成功调用保持折叠', () {
      // 1. 旧版轻量免审批成功插件调用 -> 不升格，进折叠过程轨
      final legacy = NativeToolMapper.fromProto(
        _pluginMeta(
          plugin: ntpb.PluginToolDetail(
            pluginId: 'verdor-github',
            pluginDisplayName: 'GitHub',
            toolName: 'list_issues',
            cardSchemaVersion: 0,
          ),
        ),
        toolCallId: 'tc_legacy',
      )! as PluginNativeToolCard;
      expect(legacy.hasRichContent, isFalse);
      expect(NativeToolMapper.shouldPromoteToNativeCard(legacy), isFalse);
      expect(
        NativeToolMapper.formatLowSignalTraceStep(legacy),
        '调用扩展「GitHub」· list_issues',
      );

      // 2. cardSchemaVersion > 0 但全空内容 -> hasRichContent 仍为 false
      const emptyV1 = PluginNativeToolCard(
        toolCallId: 'tc_empty',
        executionId: 'nt_empty',
        actionKey: 'ping',
        phase: NativeToolPhase.succeeded,
        pluginId: 'demo',
        cardSchemaVersion: 1,
      );
      expect(emptyV1.hasRichContent, isFalse);
      expect(NativeToolMapper.shouldPromoteToNativeCard(emptyV1), isFalse);

      // 3. 携带富卡片内容 -> 升格
      const richCard = PluginNativeToolCard(
        toolCallId: 'tc_rich',
        executionId: 'nt_rich',
        actionKey: 'get_pr_checks',
        phase: NativeToolPhase.succeeded,
        pluginId: 'verdor-github',
        title: '已检查 PR #251 流水线',
        cardSchemaVersion: 1,
      );
      expect(richCard.hasRichContent, isTrue);
      expect(NativeToolMapper.shouldPromoteToNativeCard(richCard), isTrue);

      // 4. 仅 hasLiveProgress == true -> 升格
      const liveCard = PluginNativeToolCard(
        toolCallId: 'tc_live',
        executionId: 'nt_live',
        actionKey: 'sync',
        phase: NativeToolPhase.succeeded,
        pluginId: 'demo',
        hasLiveProgress: true,
      );
      expect(NativeToolMapper.shouldPromoteToNativeCard(liveCard), isTrue);

      // 5. 失败 / 等待审批 / 等待人工 / 被拒 -> 升格
      for (final p in const <NativeToolPhase>[
        NativeToolPhase.waitingApproval,
        NativeToolPhase.waitingHuman,
        NativeToolPhase.failed,
        NativeToolPhase.denied,
      ]) {
        final blocked = PluginNativeToolCard(
          toolCallId: 'tc_${p.name}',
          executionId: 'nt_${p.name}',
          actionKey: 'act',
          phase: p,
          pluginId: 'demo',
        );
        expect(NativeToolMapper.shouldPromoteToNativeCard(blocked), isTrue);
      }
    });

    test('无 Detail 回退、流式字段级合并防覆写与审批文案自然中文转译', () {
      // 无 detail 字段时返回 PluginNativeToolCard 并剥离 plugin__<id>__ 前缀
      final fallbackCard =
          NativeToolMapper.fromProto(
                _pluginMeta(phase: _Ph.NATIVE_TOOL_PHASE_RUNNING),
                toolCallId: 'tc_merge',
              )!
              as PluginNativeToolCard;
      expect(fallbackCard.pluginId, 'verdor-github');
      expect(fallbackCard.toolName, 'get_pr_checks');

      // 终态富卡片与后续稀疏终态帧合并时保留富内容，且终态拒绝回退运行态
      const richDone = PluginNativeToolCard(
        toolCallId: 'tc_merge',
        executionId: 'nt_plugin_1',
        actionKey: 'get_pr_checks',
        phase: NativeToolPhase.succeeded,
        pluginId: 'verdor-github',
        pluginDisplayName: 'GitHub',
        toolName: 'get_pr_checks',
        title: '已检查 PR #251 流水线',
        tone: 'done',
        badges: <PluginToolBadgeModel>[
          PluginToolBadgeModel(label: '全部通过', tone: 'done'),
        ],
        cardSchemaVersion: 1,
      );
      final merged = fallbackCard.mergeWith(richDone) as PluginNativeToolCard;
      expect(merged.phase, NativeToolPhase.succeeded);
      expect(merged.title, '已检查 PR #251 流水线');
      expect(merged.badges, hasLength(1));

      final sparseLate = const PluginNativeToolCard(
        toolCallId: 'tc_merge',
        executionId: 'nt_plugin_1',
        actionKey: 'get_pr_checks',
        phase: NativeToolPhase.running,
        pluginId: 'verdor-github',
      );
      final monotonic = merged.mergeWith(sparseLate) as PluginNativeToolCard;
      expect(monotonic.phase, NativeToolPhase.succeeded);
      expect(monotonic.title, '已检查 PR #251 流水线');

      // 审批文案转译不含内部前缀
      final approvalCopy = NativeToolMapper.formatApprovalCopy(
        sessionv1.PendingApproval(
          approvalId: 'ap-1',
          sessionId: 's1',
          toolCallId: 'tc_ap',
          toolName: 'plugin__verdor-github__create_pull_request',
        ),
        meta: _pluginMeta(
          phase: _Ph.NATIVE_TOOL_PHASE_WAITING_APPROVAL,
          plugin: ntpb.PluginToolDetail(
            pluginId: 'verdor-github',
            pluginDisplayName: 'GitHub',
            toolName: 'create_pull_request',
            title: '创建 Pull Request',
            subtitle: 'feat/cards -> main',
            cardSchemaVersion: 1,
          ),
        ),
      );
      expect(approvalCopy.title, '确认执行「创建 Pull Request」');
      expect(approvalCopy.preview, contains('GitHub'));
      expect(approvalCopy.preview, isNot(contains('plugin__')));
    });
  });

  group('PluginDescriptorModel 映射、生命周期门禁与右侧通配蓝图校验', () {
    test('映射 requiresPermissionReview / state 并校验精确、通配、{{param}} 与限长门禁', () {
      final info = pluginv1.PluginInfo(
        pluginId: 'verdor-github',
        displayName: 'GitHub',
        enabled: true,
        trusted: true,
        state: pluginv1.PluginLifecycleState.PLUGIN_LIFECYCLE_STATE_READY,
        requiresPermissionReview: false,
        abilitiesProvides: <String>[
          'ai.tools@v1',
          'ui.right_side@v1',
          'ui.sdui@v1',
        ],
        grantedPermissions: <String>['ui:navigate', 'git:read'],
        rightSide: pluginv1.PluginRightSideInfo(
          register: true,
          title: 'GitHub 协同',
          registeredViews: <pluginv1.PluginRegisteredView>[
            pluginv1.PluginRegisteredView(viewId: 'main', slot: 'compact', title: '仓库概览'),
            pluginv1.PluginRegisteredView(viewId: 'pr-*', slot: 'sheet', title: 'PR 详情'),
            pluginv1.PluginRegisteredView(viewId: 'checks-*-log', slot: 'sheet', title: '日志详情'),
            pluginv1.PluginRegisteredView(viewId: 'issue-{owner}/{repo}#{num}', slot: 'sheet', title: 'Issue 详情'),
            pluginv1.PluginRegisteredView(viewId: 'review-{{owner}}/*-{num}', slot: 'sheet', title: '评审详情'),
            pluginv1.PluginRegisteredView(viewId: '*', slot: 'sheet'),
          ],
        ),
      );

      final desc = GrpcPluginRepository.mapPluginDescriptor(info);
      expect(desc.lifecycleState, PluginDescriptorLifecycleState.ready);
      expect(desc.requiresPermissionReview, isFalse);
      expect(desc.isActionable, isTrue);
      expect(desc.hasWindowAbility, isFalse);
      expect(desc.hasRightSideAbility, isTrue);
      expect(desc.hasSduiAbility, isTrue);
      expect(desc.hasPermission('ui:navigate'), isTrue);
      expect(desc.hasPermission('fs:write'), isFalse);

      expect(desc.matchRegisteredView('main')?.slot, 'compact');
      expect(desc.matchRegisteredView('pr-VerdorAI/VerdorDaemon#251')?.slot, 'sheet');
      expect(desc.matchRegisteredView('pr-'), isNull);
      expect(desc.matchRegisteredView('checks-251-log')?.title, '日志详情');
      expect(desc.matchRegisteredView('checks--log'), isNull);
      expect(desc.matchRegisteredView('issue-VerdorAI/VerdorMobile#42')?.title, 'Issue 详情');
      expect(desc.matchRegisteredView('review-VerdorAI/VerdorMobile-99')?.title, '评审详情');
      expect(desc.matchRegisteredView('unknown-view'), isNull);
      expect(desc.matchRegisteredView('pr-${'a' * 126}'), isNull);

      // 非空列表下 rightSideRegistered == false 必须 Fail-Closed 返回 null
      expect(
        matchPluginRegisteredView(registeredViews: desc.registeredViews, targetViewId: 'main', rightSideRegistered: false),
        isNull,
      );

      // 空 registeredViews 且 rightSideRegistered == true 仅放行 main
      const minimalRightSide = PluginDescriptorModel(
        pluginId: 'simple',
        displayName: '简洁扩展',
        enabled: true,
        trusted: true,
        abilitiesProvides: <String>['ui.right_side@v1'],
        rightSideRegistered: true,
        rightSideTitle: '简洁面板',
      );
      expect(minimalRightSide.matchRegisteredView('main')?.title, '简洁面板');
      expect(minimalRightSide.matchRegisteredView('other'), isNull);

      // requiresPermissionReview 与 error/disabled/untrusted 态统一判为不可交互
      for (final blocked in <pluginv1.PluginInfo>[
        pluginv1.PluginInfo(pluginId: 'p1', enabled: true, trusted: true, requiresPermissionReview: true, state: pluginv1.PluginLifecycleState.PLUGIN_LIFECYCLE_STATE_READY),
        pluginv1.PluginInfo(pluginId: 'p2', enabled: true, trusted: true, state: pluginv1.PluginLifecycleState.PLUGIN_LIFECYCLE_STATE_ERROR),
        pluginv1.PluginInfo(pluginId: 'p3', enabled: true, trusted: true, state: pluginv1.PluginLifecycleState.PLUGIN_LIFECYCLE_STATE_DISABLED),
        pluginv1.PluginInfo(pluginId: 'p4', enabled: true, trusted: true, state: pluginv1.PluginLifecycleState.PLUGIN_LIFECYCLE_STATE_UNTRUSTED),
      ]) {
        expect(GrpcPluginRepository.mapPluginDescriptor(blocked).isActionable, isFalse);
      }

      // findWindowBlueprint Fail-Closed 绝不回退至首项窗口
      const withWin = PluginDescriptorModel(
        pluginId: 'win-plug',
        displayName: '窗口扩展',
        enabled: true,
        trusted: true,
        abilitiesProvides: <String>['ui.window@v1'],
        windows: <PluginWindowBlueprintModel>[
          PluginWindowBlueprintModel(
            pluginId: 'win-plug',
            pluginDisplayName: '窗口扩展',
            windowKey: 'wardrobe',
            preset: PluginWindowPreset.panel,
          ),
        ],
      );
      expect(withWin.findWindowBlueprint('wardrobe')?.windowKey, 'wardrobe');
      expect(withWin.findWindowBlueprint('unknown_key'), isNull);
    });
  });
}
