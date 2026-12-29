/// 开放插件时间线多工作区隔离、待审/异常降级只读、一次性 `initialState` 种子与安全确认回归测试（`spec/0003` <= 400 行）。
library;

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
import 'package:verdor_mobile/features/subpages/plugin_window_page.dart';
import 'package:verdor_mobile/features/workspace_state.dart';
import 'package:verdor_mobile/platform/platform_ports.dart';
import 'package:verdor_mobile/transport/device_connection_manager.dart';
import 'package:verdor_mobile/transport/hub_oauth_service.dart';
import 'package:verdor_mobile/transport/transport_contracts.dart';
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

class _WorkspaceAwarePluginRepo implements PluginRepository {
  _WorkspaceAwarePluginRepo(this.pluginsByWorkspace);
  final Map<String, List<PluginDescriptorModel>> pluginsByWorkspace;
  final List<String> listedWorkspaces = <String>[];

  @override
  Future<List<PluginDescriptorModel>> listPlugins({required String workspaceRoot, bool includeDisabled = false}) async {
    listedWorkspaces.add(workspaceRoot);
    return pluginsByWorkspace[workspaceRoot] ?? const <PluginDescriptorModel>[];
  }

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
    title: 'PR 面板',
    state: const <String, Object?>{'detail_tab': 'overview'},
    root: const SduiViewNodeModel(
      id: 'root',
      kind: 'stack',
      children: <SduiViewNodeModel>[
        SduiViewNodeModel(id: 'tab_in', kind: 'input', label: '当前标签', stateKey: 'detail_tab'),
        SduiViewNodeModel(id: 'switch_tab', kind: 'button', label: '切至变更', actionId: 'switch_tab', actionKind: 'call_plugin_action'),
      ],
    ),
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
  }) async => PluginActionResultModel(
    ok: true,
    updatedDocument: SduiViewDocumentModel(
      pluginId: pluginId,
      viewId: viewId,
      title: 'PR 面板',
      state: const <String, Object?>{'detail_tab': 'files'},
      root: const SduiViewNodeModel(id: 'done_text', kind: 'text', text: '已切页'),
    ),
  );

  @override
  Future<PluginAssetReadResult> readPluginAssetChunk({required String pluginId, required String workspaceRoot, required String assetPath, String ifNoneMatch = ''}) async =>
      PluginAssetReadResult(notModified: false, contentType: 'image/png', etag: 'e1', fileSha256: 'abc', bytes: Uint8List(0));

  @override
  Future<bool> reportPluginWindowState({required String clientId, required String pluginId, required String workspaceRoot, required List<PluginOpenWindowReport> windows}) async => true;

  @override
  Future<List<PendingPluginApproval>> listPendingPluginApprovals({String projectId = '', String pluginId = ''}) async => const <PendingPluginApproval>[];

  @override
  Future<PendingPluginApproval> resolvePluginApproval({required String approvalId, required bool approve, String reason = ''}) async =>
      PendingPluginApproval(approvalId: approvalId, pluginId: 'verdor-github', pluginDisplayName: 'GitHub', actionKind: 'git_write', targetSummary: '', lifecycle: approve ? PluginApprovalLifecycle.approved : PluginApprovalLifecycle.denied);
}

class _MutableWorkspaceNotifier extends MobileWorkspaceNotifier {
  _MutableWorkspaceNotifier(this._initial);
  final MobileWorkspaceState _initial;
  @override
  MobileWorkspaceState build() => _initial;
  void setWorkspaceRoot(String root) => state = state.copyWith(activeWorkspaceRoot: root);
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

Widget _stageHost(ProviderContainer container, {required VoidCallback onOpenWorkspace, required ValueChanged<String> onOpenWorkspaceFile}) => UncontrolledProviderScope(
  container: container,
  child: WidgetsApp(
    color: VerdorThemeTokens.qinqiLight.primary,
    pageRouteBuilder: <T>(s, b) => PageRouteBuilder<T>(settings: s, pageBuilder: (c, _, _) => b(c)),
    home: ConversationStageView(
      tokens: VerdorThemeTokens.qinqiLight,
      sessionId: 's1',
      onOpenSidebar: () {},
      onOpenWorkspace: onOpenWorkspace,
      onOpenWorkspaceFile: onOpenWorkspaceFile,
      onStartWelcome: () {},
    ),
  ),
);

NativeToolCardItem _pluginItem(int seq, String id, String pluginId, String name, String title, List<PluginToolActionModel> actions) => NativeToolCardItem(
  seq: seq,
  card: PluginNativeToolCard(
    toolCallId: 'tc_$id',
    executionId: 'nt_$id',
    actionKey: 'act',
    phase: NativeToolPhase.succeeded,
    pluginId: pluginId,
    pluginDisplayName: name,
    title: title,
    actions: actions,
    cardSchemaVersion: 1,
  ),
);

const PluginDescriptorModel _ghFull = PluginDescriptorModel(
  pluginId: 'verdor-github',
  displayName: 'GitHub',
  enabled: true,
  trusted: true,
  lifecycleState: PluginDescriptorLifecycleState.ready,
  abilitiesProvides: <String>['ui.right_side@v1', 'ui.window@v1', 'ui.sdui@v1'],
  grantedPermissions: <String>['ui:navigate'],
  rightSideRegistered: true,
  registeredViews: <PluginRegisteredViewModel>[PluginRegisteredViewModel(viewId: 'pr-*', slot: 'sheet', title: 'PR 检查')],
  windows: <PluginWindowBlueprintModel>[
    PluginWindowBlueprintModel(pluginId: 'verdor-github', pluginDisplayName: 'GitHub', windowKey: 'board', preset: PluginWindowPreset.panel, title: '看板'),
  ],
);

void main() {
  testWidgets('P1-1 同设备切换工作区自动刷新 pluginsByDevice 且拦截跨工作区串桶', (tester) async {
    const ghNoNav = PluginDescriptorModel(
      pluginId: 'verdor-github',
      displayName: 'GitHub',
      enabled: true,
      trusted: true,
      lifecycleState: PluginDescriptorLifecycleState.ready,
      abilitiesProvides: <String>['ui.right_side@v1', 'ui.sdui@v1'],
    );
    final repo = _WorkspaceAwarePluginRepo(<String, List<PluginDescriptorModel>>{
      '/ws-a': const <PluginDescriptorModel>[_ghFull],
      '/ws-b': const <PluginDescriptorModel>[ghNoNav],
    });
    final item = _pluginItem(1, 'ws', 'verdor-github', 'GitHub', '跨工作区跳转测试', const <PluginToolActionModel>[
      PluginToolActionModel(id: 'nav_a', label: '跳转源码', kind: PluginToolActionKindModel.navigateTarget, payloadJson: '{"module":"files","mountId":"m1","relativePath":"a.dart"}'),
    ]);
    late _MutableWorkspaceNotifier wsNotifier;
    final openedFiles = <String>[];
    final container = ProviderContainer(
      overrides: [
        mobileRuntimeServicesProvider.overrideWithValue(_makeServices()),
        pluginRepositoryFactoryProvider.overrideWithValue((_) => repo),
        mobileWorkspaceProvider.overrideWith(() {
          wsNotifier = _MutableWorkspaceNotifier(
            MobileWorkspaceState(activeDeviceId: 'd1', activeSessionId: 's1', activeWorkspaceRoot: '/ws-a', connectionStatus: DeviceConnectionStatus.connected, timeline: <TimelineItem>[item]),
          );
          return wsNotifier;
        }),
      ],
    );
    addTearDown(container.dispose);

    await tester.pumpWidget(_stageHost(container, onOpenWorkspace: () {}, onOpenWorkspaceFile: openedFiles.add));
    await tester.pumpAndSettle();

    // 首次同步 /ws-a 后允许跳转
    await tester.tap(find.text('跳转源码'));
    await tester.pumpAndSettle();
    expect(openedFiles, <String>['a.dart']);
    expect(container.read(pluginWindowsProvider).syncedWorkspaceRootByDevice['d1'], '/ws-a');

    // 同设备切至 /ws-b：ref.listen 自动同步，且 /ws-b 缺少 ui:navigate 必须阻断跳转
    wsNotifier.setWorkspaceRoot('/ws-b');
    await tester.pumpAndSettle();
    expect(repo.listedWorkspaces, containsAll(<String>['/ws-a', '/ws-b']));
    expect(container.read(pluginWindowsProvider).syncedWorkspaceRootByDevice['d1'], '/ws-b');

    await tester.tap(find.text('跳转源码'));
    await tester.pumpAndSettle();
    expect(openedFiles, <String>['a.dart']);
    expect(find.text('未获工作区跳转权限'), findsOneWidget);
  });

  testWidgets('P1-2 待审敏感权限或异常态插件降级为只读 + P2 前置确认与 navigateTarget 校验', (tester) async {
    const reviewPending = PluginDescriptorModel(
      pluginId: 'plug-review',
      displayName: '待审扩展',
      enabled: true,
      trusted: true,
      requiresPermissionReview: true,
      lifecycleState: PluginDescriptorLifecycleState.ready,
      abilitiesProvides: <String>['ui.sdui@v1'],
      grantedPermissions: <String>['ui:navigate'],
    );
    const errorPlug = PluginDescriptorModel(
      pluginId: 'plug-err',
      displayName: '异常扩展',
      enabled: true,
      trusted: true,
      lifecycleState: PluginDescriptorLifecycleState.error,
      abilitiesProvides: <String>['ui.sdui@v1'],
      grantedPermissions: <String>['ui:navigate'],
    );
    final repo = _WorkspaceAwarePluginRepo(<String, List<PluginDescriptorModel>>{
      '/ws': const <PluginDescriptorModel>[_ghFull, reviewPending, errorPlug],
    });
    final timeline = <TimelineItem>[
      _pluginItem(1, 'rev', 'plug-review', '待审扩展', '待审卡片', const <PluginToolActionModel>[
        PluginToolActionModel(id: 'a1', label: '待审只读按钮', kind: PluginToolActionKindModel.navigateTarget, payloadJson: '{"module":"files","mountId":"m1","relativePath":"x.dart"}'),
      ]),
      _pluginItem(2, 'err', 'plug-err', '异常扩展', '异常卡片', const <PluginToolActionModel>[
        PluginToolActionModel(id: 'a2', label: '异常只读按钮', kind: PluginToolActionKindModel.navigateTarget, payloadJson: '{"module":"files","mountId":"m1","relativePath":"y.dart"}'),
      ]),
      _pluginItem(3, 'p2', 'verdor-github', 'GitHub', '确认与跳转加固', const <PluginToolActionModel>[
        PluginToolActionModel(id: 'open_confirm', label: '确认开视图', kind: PluginToolActionKindModel.openView, targetId: 'pr-1', requiresConfirmation: true),
        PluginToolActionModel(id: 'nav_bad_mod', label: '空模块拒跳', kind: PluginToolActionKindModel.navigateTarget, payloadJson: '{"module":"","mountId":"m1","relativePath":"a.dart"}'),
        PluginToolActionModel(id: 'nav_drive', label: '盘符拒跳', kind: PluginToolActionKindModel.navigateTarget, payloadJson: '{"module":"files","mountId":"m1","relativePath":"C:foo.dart"}'),
      ]),
      _pluginItem(4, 'p2_mod', 'verdor-github', 'GitHub', '模块级工作区回退', const <PluginToolActionModel>[
        PluginToolActionModel(id: 'nav_mod_only', label: '打开变更面板', kind: PluginToolActionKindModel.navigateTarget, payloadJson: '{"module":"git","mountId":"m1"}'),
      ]),
    ];

    final openedFiles = <String>[];
    var openedWorkspaceCount = 0;
    final container = ProviderContainer(
      overrides: [
        mobileRuntimeServicesProvider.overrideWithValue(_makeServices()),
        pluginRepositoryFactoryProvider.overrideWithValue((_) => repo),
        mobileWorkspaceProvider.overrideWith(
          () => _MutableWorkspaceNotifier(
            MobileWorkspaceState(activeDeviceId: 'd1', activeSessionId: 's1', activeWorkspaceRoot: '/ws', connectionStatus: DeviceConnectionStatus.connected, timeline: timeline),
          ),
        ),
      ],
    );
    addTearDown(container.dispose);
    await container.read(pluginWindowsProvider.notifier).syncPluginsForDevice(daemonId: 'd1', workspaceRoot: '/ws');

    await tester.pumpWidget(_stageHost(container, onOpenWorkspace: () => openedWorkspaceCount += 1, onOpenWorkspaceFile: openedFiles.add));
    await tester.pumpAndSettle();

    // P1-2: 待审与异常态插件卡片点击无响应（已降级只读）
    await tester.tap(find.text('待审只读按钮'));
    await tester.tap(find.text('异常只读按钮'));
    await tester.pumpAndSettle();
    expect(openedFiles, isEmpty);

    // P2: OPEN_VIEW 的 requiresConfirmation 前置拦截：取消不开窗，确认后开窗
    await tester.tap(find.text('确认开视图'));
    await tester.pumpAndSettle();
    await tester.tap(find.byKey(const ValueKey<String>('plugin_action_confirm_cancel')));
    await tester.pumpAndSettle();
    expect(container.read(pluginWindowsProvider).openPanels, isEmpty);

    await tester.tap(find.text('确认开视图'));
    await tester.pumpAndSettle();
    await tester.tap(find.byKey(const ValueKey<String>('plugin_action_confirm_accept')));
    await tester.pumpAndSettle();
    expect(container.read(pluginWindowsProvider).topPanel?.viewId, 'pr-1');

    // P2: 空 module 与盘符路径 C:foo.dart 均被拦截；模块级无 relativePath 安全回退 onOpenWorkspace
    await tester.tap(find.text('空模块拒跳'));
    await tester.pumpAndSettle();
    expect(openedFiles, isEmpty);
    await tester.tapAt(const Offset(5, 5));
    await tester.pumpAndSettle();

    await tester.tap(find.text('盘符拒跳'));
    await tester.pumpAndSettle();
    expect(openedFiles, isEmpty);
    await tester.tapAt(const Offset(5, 5));
    await tester.pumpAndSettle();

    await tester.tap(find.text('打开变更面板'));
    await tester.pumpAndSettle();
    expect(openedWorkspaceCount, 1);
  });

  testWidgets('P1-3 initialState 一次性种子消费、切 Tab 不锁死且二次 openPanel 覆写空种子', (tester) async {
    final repo = _WorkspaceAwarePluginRepo(<String, List<PluginDescriptorModel>>{
      '/ws': const <PluginDescriptorModel>[_ghFull],
    });
    final container = ProviderContainer(
      overrides: [
        mobileRuntimeServicesProvider.overrideWithValue(_makeServices()),
        pluginRepositoryFactoryProvider.overrideWithValue((_) => repo),
      ],
    );
    addTearDown(container.dispose);

    final ctrl = container.read(pluginWindowsProvider.notifier);
    await ctrl.syncPluginsForDevice(daemonId: 'd1', workspaceRoot: '/ws');

    final opened = await ctrl.openPluginViewPanel(
      daemonId: 'd1',
      pluginId: 'verdor-github',
      viewId: 'pr-251',
      workspaceRoot: '/ws',
      initialState: const <String, Object?>{'detail_tab': 'checks'},
    );
    expect(opened?.document?.state['detail_tab'], 'checks');
    expect(opened?.initialState, isEmpty);

    await tester.pumpWidget(
      UncontrolledProviderScope(
        container: container,
        child: MediaQuery(
          data: const MediaQueryData(size: Size(390, 844)),
          child: Directionality(
            textDirection: TextDirection.ltr,
            child: PluginWindowPage(tokens: VerdorThemeTokens.qinqiLight, panel: opened!, onClose: () {}),
          ),
        ),
      ),
    );
    await tester.pump();

    // 触发动作返回 updatedDocument(detail_tab: files) 后状态不再被旧 initialState 锁死
    await ctrl.invokePanelAction(panel: opened, actionId: 'switch_tab');
    await tester.pump();
    final afterAction = container.read(pluginWindowsProvider).topPanel!;
    expect(afterAction.document?.state['detail_tab'], 'files');
    expect(afterAction.initialState, isEmpty);

    // 再次以空 initialState 重开已打开面板，覆写旧种子并保留服务端默认状态
    final reopened = await ctrl.openPluginViewPanel(
      daemonId: 'd1',
      pluginId: 'verdor-github',
      viewId: 'pr-251',
      workspaceRoot: '/ws',
      initialState: const <String, Object?>{},
    );
    expect(reopened?.document?.state['detail_tab'], 'overview');
    expect(reopened?.initialState, isEmpty);
  });
}
