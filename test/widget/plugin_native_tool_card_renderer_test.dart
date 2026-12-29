/// 开放插件时间线微卡、23 键图标、只读紧凑 SDUI、通配视图与安全动作接线 Widget 测试（`design/0097`，`spec/0003` <= 400 行）。
library;

import 'dart:convert';
import 'dart:typed_data';

import 'package:flutter/widgets.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:verdor_mobile/data/grpc_plugin_repository.dart';
import 'package:verdor_mobile/domain/approval/plugin_approval_models.dart';
import 'package:verdor_mobile/domain/sdui/plugin_window_models.dart';
import 'package:verdor_mobile/domain/timeline/timeline_models.dart';
import 'package:verdor_mobile/features/chat/conversation_stage_view.dart';
import 'package:verdor_mobile/features/state/plugin_windows_state.dart';
import 'package:verdor_mobile/features/workspace_state.dart';
import 'package:verdor_mobile/platform/platform_ports.dart';
import 'package:verdor_mobile/transport/device_connection_manager.dart';
import 'package:verdor_mobile/transport/hub_oauth_service.dart';
import 'package:verdor_mobile/transport/transport_contracts.dart';
import 'package:verdor_mobile/ui/icons/verdor_icons.dart';
import 'package:verdor_mobile/ui/renderers/native_tool_card_renderer.dart';
import 'package:verdor_mobile/ui/renderers/sdui_card_renderer.dart';
import 'package:verdor_mobile/ui/theme/paper_ink_tokens.dart';

class _NoopLive implements LiveActivityPort {
  @override
  Future<bool> startOrUpdate(LiveActivitySummary summary) async => false;
  @override
  Future<void> end(String taskId) async {}
  @override
  Stream<String> get onTapAction => const Stream<String>.empty();
}

class _NoopLink implements SystemLinkPort {
  @override
  Future<String?> getInitialDeepLink() async => null;
  @override
  Stream<String> get onDeepLink => const Stream<String>.empty();
  @override
  Future<bool> openExternalUrl(String url) async => true;
}

class _FakePluginRepo implements PluginRepository {
  _FakePluginRepo(this.plugins);

  final List<PluginDescriptorModel> plugins;
  final List<({String viewId, String actionId})> invoked = <({String viewId, String actionId})>[];
  int windowReports = 0;

  @override
  Future<List<PluginDescriptorModel>> listPlugins({required String workspaceRoot, bool includeDisabled = false}) async => plugins;

  @override
  Future<SduiViewDocumentModel?> getPluginView({
    required String pluginId,
    required String workspaceRoot,
    String sessionId = '',
    required String viewId,
    String knownLayoutHash = '',
    int knownDataRev = 0,
    String slot = '',
  }) async => SduiViewDocumentModel(
    pluginId: pluginId,
    viewId: viewId,
    title: 'PR 详情',
    root: const SduiViewNodeModel(id: 'r', kind: 'text', text: '检查通过'),
  );

  @override
  Future<PluginActionResultModel> invokePluginAction({
    required String pluginId,
    required String workspaceRoot,
    String sessionId = '',
    required String viewId,
    required String actionId,
    String payloadJson = '{}',
    String stateJson = '{}',
  }) async {
    invoked.add((viewId: viewId, actionId: actionId));
    return const PluginActionResultModel(ok: true);
  }

  @override
  Future<PluginAssetReadResult> readPluginAssetChunk({required String pluginId, required String workspaceRoot, required String assetPath, String ifNoneMatch = ''}) async =>
      PluginAssetReadResult(notModified: false, contentType: 'image/png', etag: 'e1', fileSha256: 'abc', bytes: Uint8List(0));

  @override
  Future<bool> reportPluginWindowState({required String clientId, required String pluginId, required String workspaceRoot, required List<PluginOpenWindowReport> windows}) async {
    windowReports += 1;
    return true;
  }

  @override
  Future<List<PendingPluginApproval>> listPendingPluginApprovals({String projectId = '', String pluginId = ''}) async => const <PendingPluginApproval>[];

  @override
  Future<PendingPluginApproval> resolvePluginApproval({required String approvalId, required bool approve, String reason = ''}) async =>
      PendingPluginApproval(approvalId: approvalId, pluginId: 'verdor-github', pluginDisplayName: 'GitHub', actionKind: 'git_write', targetSummary: '', lifecycle: approve ? PluginApprovalLifecycle.approved : PluginApprovalLifecycle.denied);
}

class _FixedWorkspaceNotifier extends MobileWorkspaceNotifier {
  _FixedWorkspaceNotifier(this._initial);
  final MobileWorkspaceState _initial;
  @override
  MobileWorkspaceState build() => _initial;
  @override
  Future<void> markSessionRead(String sessionId, {int? latestSeq}) async {}
}

MobileRuntimeServices _makeServices() {
  final storage = InMemorySecureStorage();
  final oauth = HubOAuthService();
  final trust = TofuTrustStore(storage);
  return MobileRuntimeServices(
    storage: storage,
    biometric: const StubBiometricPort(),
    systemLink: _NoopLink(),
    liveActivity: _NoopLive(),
    oauthService: oauth,
    trustStore: trust,
    connectionManager: DeviceConnectionManager(trustStore: trust, credentialStore: DirectCredentialStore(storage), oauthService: oauth),
  );
}

Widget _wrapHost(Widget child) => Directionality(
  textDirection: TextDirection.ltr,
  child: MediaQuery(
    data: const MediaQueryData(size: Size(390, 844)),
    child: Align(alignment: Alignment.topLeft, child: SizedBox(width: 358, child: child)),
  ),
);

void main() {
  const fourThemes = <VerdorThemeTokens>[
    VerdorThemeTokens.qinqiLight,
    VerdorThemeTokens.qinqiDark,
    VerdorThemeTokens.moonLight,
    VerdorThemeTokens.moonDark,
  ];

  test('23 键白名单图标映射与紧凑 SDUI 解析器（10 原语/深度<=3/节点<=24/剥离交互）', () {
    expect(pluginTimelineIconAllowlist, hasLength(23));
    expect(resolvePluginTimelineIcon('git-pull-request'), VerdorIconKind.gitPullRequest);
    expect(resolvePluginTimelineIcon('git-commit-horizontal'), VerdorIconKind.gitCommit);
    expect(resolvePluginTimelineIcon('shield-check'), VerdorIconKind.shield);
    expect(resolvePluginTimelineIcon('unknown-icon'), VerdorIconKind.puzzle);
    expect(resolvePluginTimelineIcon(''), VerdorIconKind.puzzle);

    final parsed = parseCompactTimelineSduiNodes(jsonEncode(<Map<String, Object?>>[
      <String, Object?>{'id': 'b_drop', 'kind': 'button', 'label': '非法按钮', 'action_id': 'x'},
      <String, Object?>{'id': 'i_drop', 'kind': 'input', 'label': '非法输入'},
      <String, Object?>{
        'id': 'kv_alias',
        'kind': 'kv_list',
        'props': <String, Object?>{'data_key': 'secret', 'mermaidField': 'm', 'items': <Map<String, String>>[<String, String>{'key': '分支', 'value': 'main'}]},
      },
      <String, Object?>{
        'id': 'd1',
        'kind': 'stack',
        'props': <String, Object?>{'direction': 'horizontal'},
        'children': <Map<String, Object?>>[
          <String, Object?>{'id': 'd2', 'kind': 'stack', 'children': <Map<String, Object?>>[
            <String, Object?>{'id': 'd3', 'kind': 'stack', 'children': <Map<String, Object?>>[<String, Object?>{'id': 'd4_drop', 'kind': 'text', 'text': '超深裁剪'}]},
          ]},
        ],
      },
    ]));
    expect(parsed.map((n) => n.id), <String>['kv_alias', 'd1']);
    expect(parsed.first.kind, 'kv');
    expect(parsed.first.props.containsKey('data_key'), isFalse);
    expect(parsed.first.props.containsKey('mermaidField'), isFalse);
    expect(parsed[1].props['direction'], 'row');
    expect(parsed[1].children.single.children.single.children, isEmpty);

    final thirty = List<Map<String, String>>.generate(30, (i) => <String, String>{'id': 'n$i', 'kind': 'text', 'text': '项$i'});
    expect(parseCompactTimelineSduiNodes(jsonEncode(thirty)), hasLength(24));
  });

  testWidgets('PluginNativeToolCard 四态渲染、默认折叠 SDUI 展开与只读/交互按钮', (tester) async {
    final compactJson = jsonEncode(<Map<String, Object?>>[
      <String, Object?>{
        'id': 'row_bar',
        'kind': 'stack',
        'props': <String, Object?>{'direction': 'horizontal'},
        'children': <Map<String, Object?>>[
          <String, Object?>{'id': 'b1', 'kind': 'badge', 'text': 'CI', 'tone': 'done'},
          <String, Object?>{'id': 't1', 'kind': 'text', 'text': '构建详情'},
        ],
      },
      <String, Object?>{
        'id': 'kv1',
        'kind': 'kv_list',
        'props': <String, Object?>{'items': <Map<String, String>>[<String, String>{'key': '提交', 'value': 'a1b2c3d'}]},
      },
      <String, Object?>{'id': 'p1', 'kind': 'progress', 'label': '通过率', 'tone': 'done', 'props': <String, Object?>{'value': 80, 'max': 100}},
      <String, Object?>{'id': 'p2', 'kind': 'progress', 'label': '覆盖率', 'tone': 'primary', 'props': <String, Object?>{'percent': 65}},
      <String, Object?>{
        'id': 'l1',
        'kind': 'list',
        'label': '失败项',
        'props': <String, Object?>{'items': <Map<String, String>>[<String, String>{'title': 'android-build', 'status': '失败', 'tone': 'destructive'}]},
      },
      <String, Object?>{
        'id': 'tb1',
        'kind': 'table',
        'props': <String, Object?>{
          'columns': <Map<String, String>>[<String, String>{'key': 'job', 'label': '任务'}, <String, String>{'key': 'dur', 'label': '耗时'}],
          'rows': <Object>[<String, String>{'job': 'unit-test', 'dur': '18s'}, <Object?>['matrix-lint', null]],
        },
      },
    ]);

    final item = NativeToolCardItem(
      seq: 40,
      card: PluginNativeToolCard(
        toolCallId: 'tc_plug_1',
        executionId: 'nt_plug_1',
        actionKey: 'get_pr_checks',
        phase: NativeToolPhase.succeeded,
        pluginId: 'verdor-github',
        pluginDisplayName: 'GitHub',
        toolName: 'get_pr_checks',
        title: '已检查 PR #251 流水线',
        subtitle: 'feat/plugin-cards -> main',
        icon: 'git-pull-request',
        tone: 'done',
        badges: const <PluginToolBadgeModel>[PluginToolBadgeModel(label: '10 通过', tone: 'done')],
        fields: const <PluginToolFieldModel>[PluginToolFieldModel(label: '分支', value: 'feat/plugin-cards', monospace: true)],
        compactSduiTitle: '失败检查详情',
        compactSduiJson: compactJson,
        actions: const <PluginToolActionModel>[
          PluginToolActionModel(id: 'open_pr', label: '打开检查页', icon: 'external-link', tone: 'primary', kind: PluginToolActionKindModel.openView, targetId: 'pr-VerdorAI/VerdorDaemon#251'),
        ],
        cardSchemaVersion: 1,
      ),
    );

    PluginToolActionModel? tapped;
    for (final tokens in fourThemes) {
      await tester.pumpWidget(_wrapHost(NativeToolCardRenderer(tokens: tokens, item: item, onTapPluginAction: (_, a) => tapped = a)));
      expect(find.text('已检查 PR #251 流水线'), findsOneWidget);
      expect(find.text('10 通过'), findsOneWidget);
      expect(find.text('android-build'), findsNothing);
    }

    await tester.tap(find.byKey(const ValueKey<String>('plugin_card_sdui_toggle_native-tool-tc_plug_1')));
    await tester.pump();
    expect(find.text('a1b2c3d'), findsOneWidget);
    expect(find.text('80%'), findsOneWidget);
    expect(find.text('65%'), findsOneWidget);
    expect(find.text('android-build'), findsOneWidget);
    expect(find.text('unit-test'), findsOneWidget);
    expect(find.text('matrix-lint'), findsOneWidget);
    expect(find.text('null'), findsNothing);
    expect(find.byType(EditableText), findsNothing);

    await tester.tap(find.byKey(const ValueKey<String>('plugin_card_action_native-tool-tc_plug_1_open_pr')));
    await tester.pump();
    expect(tapped?.id, 'open_pr');

    // 只读态（未传 onTapPluginAction，如 SubagentInspectorRenderer）不响应点击
    tapped = null;
    await tester.pumpWidget(_wrapHost(NativeToolCardRenderer(tokens: VerdorThemeTokens.qinqiLight, item: item)));
    await tester.tap(find.text('打开检查页'));
    await tester.pump();
    expect(tapped, isNull);
  });

  testWidgets('PluginWindowsController 缓存非窗口插件、通配 OPEN_VIEW 零窗口上报及安全动作分发', (tester) async {
    const gh = PluginDescriptorModel(
      pluginId: 'verdor-github',
      displayName: 'GitHub',
      enabled: true,
      trusted: true,
      abilitiesProvides: <String>['ai.tools@v1', 'ui.right_side@v1', 'ui.sdui@v1'],
      grantedPermissions: <String>['ui:navigate'],
      rightSideRegistered: true,
      registeredViews: <PluginRegisteredViewModel>[PluginRegisteredViewModel(viewId: 'pr-*', slot: 'sheet', title: 'PR 检查')],
    );
    const noNav = PluginDescriptorModel(pluginId: 'no-nav', displayName: '受限扩展', enabled: true, trusted: true, abilitiesProvides: <String>['ui.sdui@v1']);
    final repo = _FakePluginRepo(const <PluginDescriptorModel>[gh, noNav]);
    const card = PluginNativeToolCard(
      toolCallId: 'tc_stage_1',
      executionId: 'nt_stage_1',
      actionKey: 'get_pr_checks',
      phase: NativeToolPhase.succeeded,
      pluginId: 'verdor-github',
      pluginDisplayName: 'GitHub',
      title: 'PR #251 流水线',
      actions: <PluginToolActionModel>[
        PluginToolActionModel(id: 'open_pr', label: '打开 PR', kind: PluginToolActionKindModel.openView, targetId: 'pr-VerdorAI/VerdorDaemon#251', payloadJson: '{"openSheet":true,"initialState":{"detail_tab":"checks"}}'),
        PluginToolActionModel(id: 'rerun', label: '重跑流水线', kind: PluginToolActionKindModel.invokeAction, targetId: 'rerun_checks', requiresConfirmation: true),
        PluginToolActionModel(id: 'nav_file', label: '打开源码', kind: PluginToolActionKindModel.navigateTarget, payloadJson: '{"module":"files","mountId":"m1","relativePath":"lib/app.dart"}'),
      ],
      cardSchemaVersion: 1,
    );
    const deniedCard = PluginNativeToolCard(
      toolCallId: 'tc_stage_2',
      executionId: 'nt_stage_2',
      actionKey: 'run',
      phase: NativeToolPhase.succeeded,
      pluginId: 'no-nav',
      pluginDisplayName: '受限扩展',
      title: '受限卡片',
      actions: <PluginToolActionModel>[
        PluginToolActionModel(id: 'nav_deny', label: '越权跳转', kind: PluginToolActionKindModel.navigateTarget, payloadJson: '{"module":"files","mountId":"m1","relativePath":"lib/x.dart"}'),
      ],
      cardSchemaVersion: 1,
    );

    final openedFiles = <String>[];
    final container = ProviderContainer(
      overrides: [
        mobileRuntimeServicesProvider.overrideWithValue(_makeServices()),
        pluginRepositoryFactoryProvider.overrideWithValue((_) => repo),
        mobileWorkspaceProvider.overrideWith(() => _FixedWorkspaceNotifier(MobileWorkspaceState(
          activeDeviceId: 'd1',
          activeSessionId: 's1',
          activeWorkspaceRoot: '/ws',
          connectionStatus: DeviceConnectionStatus.connected,
          timeline: <TimelineItem>[NativeToolCardItem(seq: 1, card: card), NativeToolCardItem(seq: 2, card: deniedCard)],
        ))),
      ],
    );
    addTearDown(container.dispose);

    final ctrl = container.read(pluginWindowsProvider.notifier);
    await ctrl.syncPluginsForDevice(daemonId: 'd1', workspaceRoot: '/ws');
    expect(ctrl.findPlugin(daemonId: 'd1', pluginId: 'verdor-github'), isNotNull);
    expect(await ctrl.openPluginViewPanel(daemonId: 'd1', pluginId: 'verdor-github', viewId: 'bad'), isNull);
    expect(await ctrl.openRegisteredWindow(daemonId: 'd1', pluginId: 'verdor-github', windowKey: 'missing'), isNull);

    await tester.pumpWidget(
      UncontrolledProviderScope(
        container: container,
        child: WidgetsApp(
          color: VerdorThemeTokens.qinqiLight.primary,
          pageRouteBuilder: <T>(s, b) => PageRouteBuilder<T>(settings: s, pageBuilder: (c, _, _) => b(c)),
          home: ConversationStageView(tokens: VerdorThemeTokens.qinqiLight, sessionId: 's1', onOpenSidebar: () {}, onOpenWorkspace: () {}, onOpenWorkspaceFile: openedFiles.add, onStartWelcome: () {}),
        ),
      ),
    );
    await tester.pumpAndSettle();

    // OPEN_VIEW 命中 pr-*、透传 sheet、一次性消费 initialState 且零 reportPluginWindowState
    await tester.tap(find.text('打开 PR'));
    await tester.pumpAndSettle();
    final top = container.read(pluginWindowsProvider).topPanel;
    expect(top?.viewId, 'pr-VerdorAI/VerdorDaemon#251');
    expect(top?.slot, 'sheet');
    expect(top?.document?.state['detail_tab'], 'checks');
    expect(top?.initialState, isEmpty);
    expect(repo.windowReports, 0);
    await ctrl.closePanel(daemonId: 'd1', pluginId: 'verdor-github', windowKey: top!.windowKey);
    expect(repo.windowReports, 0);

    // NAVIGATE_TARGET 校验 ui:navigate 并跳转 onOpenWorkspaceFile
    await tester.tap(find.text('打开源码'));
    await tester.pumpAndSettle();
    expect(openedFiles, <String>['lib/app.dart']);

    // INVOKE_ACTION requiresConfirmation：取消不发 RPC，确认后发空 viewId RPC
    await tester.tap(find.text('重跑流水线'));
    await tester.pumpAndSettle();
    await tester.tap(find.byKey(const ValueKey<String>('plugin_action_confirm_cancel')));
    await tester.pumpAndSettle();
    expect(repo.invoked, isEmpty);
    await tester.tap(find.text('重跑流水线'));
    await tester.pumpAndSettle();
    await tester.tap(find.byKey(const ValueKey<String>('plugin_action_confirm_accept')));
    await tester.pumpAndSettle();
    expect(repo.invoked, hasLength(1));
    expect(repo.invoked.single.viewId, isEmpty);
    expect(repo.invoked.single.actionId, 'rerun_checks');

    // 缺失 ui:navigate 权限时 Fail-Closed 阻断跳转
    await tester.tap(find.text('越权跳转'));
    await tester.pumpAndSettle();
    expect(openedFiles, <String>['lib/app.dart']);
    expect(find.text('未获工作区跳转权限'), findsOneWidget);
  });
}
