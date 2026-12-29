/// `PluginWindowsController` 实况胶囊桥接、`InAppLiveCapsule` 回落与 `PluginWindowPage` 自适应形态测试。
///
/// 依据 `design/0091`、`plan/0095` 与 `spec/0003`（单文件 <= 400 行，零 `.skip`）。
library;

import 'dart:typed_data';

import 'package:flutter/widgets.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:verdor_mobile/data/grpc_plugin_repository.dart';
import 'package:verdor_mobile/domain/approval/plugin_approval_models.dart';
import 'package:verdor_mobile/domain/sdui/plugin_window_models.dart';
import 'package:verdor_mobile/features/state/plugin_windows_state.dart';
import 'package:verdor_mobile/features/subpages/plugin_window_page.dart';
import 'package:verdor_mobile/features/workspace_state.dart';
import 'package:verdor_mobile/platform/platform_ports.dart';
import 'package:verdor_mobile/transport/device_connection_manager.dart';
import 'package:verdor_mobile/transport/hub_oauth_service.dart';
import 'package:verdor_mobile/transport/transport_contracts.dart';
import 'package:verdor_mobile/ui/theme/paper_ink_tokens.dart';

class _RecordingLiveActivityPort implements LiveActivityPort {
  _RecordingLiveActivityPort({required this.supported});

  final bool supported;
  final List<LiveActivitySummary> started = <LiveActivitySummary>[];
  final List<String> ended = <String>[];

  @override
  Future<bool> startOrUpdate(LiveActivitySummary summary) async {
    started.add(summary);
    return supported;
  }

  @override
  Future<void> end(String taskId) async {
    ended.add(taskId);
  }

  @override
  Stream<String> get onTapAction => const Stream<String>.empty();
}

class _NoopSystemLinkPort implements SystemLinkPort {
  @override
  Future<String?> getInitialDeepLink() async => null;

  @override
  Stream<String> get onDeepLink => const Stream<String>.empty();

  @override
  Future<bool> openExternalUrl(String url) async => true;
}

class _FakePluginRepository implements PluginRepository {
  _FakePluginRepository({this.plugins = const <PluginDescriptorModel>[]});

  final List<PluginDescriptorModel> plugins;
  final List<List<PluginOpenWindowReport>> reportedSnapshots =
      <List<PluginOpenWindowReport>>[];
  String? lastSubmittedStateJson;

  @override
  Future<List<PluginDescriptorModel>> listPlugins({
    required String workspaceRoot,
    bool includeDisabled = false,
  }) async => plugins;

  @override
  Future<SduiViewDocumentModel?> getPluginView({
    required String pluginId,
    required String workspaceRoot,
    String sessionId = '',
    required String viewId,
    String knownLayoutHash = '',
    int knownDataRev = 0,
    String slot = '',
  }) async {
    return SduiViewDocumentModel(
      pluginId: pluginId,
      viewId: viewId,
      title: '装扮控制台',
      root: const SduiViewNodeModel(
        id: 'root',
        kind: 'stack',
        children: <SduiViewNodeModel>[
          SduiViewNodeModel(
            id: 'nickname',
            kind: 'input',
            label: '显示名称',
            stateKey: 'nickname',
          ),
          SduiViewNodeModel(
            id: 'save',
            kind: 'button',
            label: '应用设置',
            tone: 'primary',
            actionId: 'save_prefs',
            actionKind: 'call_plugin_action',
          ),
        ],
      ),
      windowSummary: const PluginWindowSummaryModel(
        tone: 'amber',
        title: '有待确认任务',
        subtitle: '请审阅构建脚本变更',
        badgeCount: 1,
        targetSessionId: 'sess-9',
      ),
    );
  }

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
    lastSubmittedStateJson = stateJson;
    return const PluginActionResultModel(ok: true);
  }

  @override
  Future<PluginAssetReadResult> readPluginAssetChunk({
    required String pluginId,
    required String workspaceRoot,
    required String assetPath,
    String ifNoneMatch = '',
  }) async => PluginAssetReadResult(
    notModified: false,
    contentType: 'image/png',
    etag: 'etag-1',
    fileSha256: 'abc',
    bytes: Uint8List(0),
  );

  @override
  Future<bool> reportPluginWindowState({
    required String clientId,
    required String pluginId,
    required String workspaceRoot,
    required List<PluginOpenWindowReport> windows,
  }) async {
    reportedSnapshots.add(windows);
    return true;
  }

  @override
  Future<List<PendingPluginApproval>> listPendingPluginApprovals({
    String projectId = '',
    String pluginId = '',
  }) async => const <PendingPluginApproval>[];

  @override
  Future<PendingPluginApproval> resolvePluginApproval({
    required String approvalId,
    required bool approve,
    String reason = '',
  }) async => PendingPluginApproval(
    approvalId: approvalId,
    pluginId: 'companion',
    pluginDisplayName: '伴侣扩展',
    actionKind: 'workspace_edit',
    targetSummary: '',
    lifecycle: approve
        ? PluginApprovalLifecycle.approved
        : PluginApprovalLifecycle.denied,
  );
}

MobileRuntimeServices _makeServices(LiveActivityPort livePort) {
  final storage = InMemorySecureStorage();
  final oauth = HubOAuthService();
  final trust = TofuTrustStore(storage);
  final creds = DirectCredentialStore(storage);
  return MobileRuntimeServices(
    storage: storage,
    biometric: const StubBiometricPort(),
    systemLink: _NoopSystemLinkPort(),
    liveActivity: livePort,
    oauthService: oauth,
    trustStore: trust,
    connectionManager: DeviceConnectionManager(
      trustStore: trust,
      credentialStore: creds,
      oauthService: oauth,
    ),
  );
}

const List<PluginDescriptorModel> _samplePlugins = <PluginDescriptorModel>[
  PluginDescriptorModel(
    pluginId: 'companion',
    displayName: '伴生扩展',
    enabled: true,
    trusted: true,
    abilitiesProvides: <String>['ui.window@v1', 'ui.sdui@v1'],
    windows: <PluginWindowBlueprintModel>[
      PluginWindowBlueprintModel(
        pluginId: 'companion',
        pluginDisplayName: '伴生扩展',
        windowKey: 'mascot',
        preset: PluginWindowPreset.overlay,
        autoOpenOnEnable: true,
        liveCapsuleSync: true,
      ),
      PluginWindowBlueprintModel(
        pluginId: 'companion',
        pluginDisplayName: '伴生扩展',
        windowKey: 'wardrobe',
        preset: PluginWindowPreset.panel,
        title: '装扮控制台',
      ),
    ],
  ),
];

void main() {
  test('退后台将 PluginWindowSummary 桥接至 LiveActivityPort 并在返回 false 时回落 InAppLiveCapsule', () async {
    final repo = _FakePluginRepository(plugins: _samplePlugins);

    // 1. LiveActivityPort 返回 false -> 回落应用内实况胶囊
    final unsupportedLive = _RecordingLiveActivityPort(supported: false);
    final containerFallback = ProviderContainer(
      overrides: [
        mobileRuntimeServicesProvider.overrideWithValue(
          _makeServices(unsupportedLive),
        ),
        pluginRepositoryFactoryProvider.overrideWithValue((_) => repo),
      ],
    );
    addTearDown(containerFallback.dispose);

    final ctrl = containerFallback.read(pluginWindowsProvider.notifier);
    await ctrl.syncPluginsForDevice(daemonId: 'd1', workspaceRoot: '/ws');
    await ctrl.handleWindowCommand(
      daemonId: 'd1',
      command: const PluginWindowCommandModel(
        pluginId: 'companion',
        workspaceRoot: '/ws',
        op: PluginWindowCommandOp.update,
        windowKey: 'mascot',
        preset: PluginWindowPreset.overlay,
        summary: PluginWindowSummaryModel(
          tone: 'amber',
          title: '等待审批',
          subtitle: '有 1 项脚本等待确认',
          badgeCount: 1,
          targetSessionId: 'sess-1',
        ),
      ),
    );
    await ctrl.setAppLifecycleBackgrounded(true);
    expect(unsupportedLive.started, hasLength(1));
    expect(unsupportedLive.started.single.daemonId, 'd1');
    expect(unsupportedLive.started.single.sessionId, 'sess-1');
    expect(unsupportedLive.started.single.isWarning, isTrue);

    final stFallback = containerFallback.read(pluginWindowsProvider);
    expect(stFallback.isBackgrounded, isTrue);
    expect(stFallback.pluginLiveActivityActive, isFalse);
    expect(stFallback.fallbackLiveCapsuleSummary?.title, '等待审批');

    // 回到前台自动清空后台暂停与回落胶囊
    await ctrl.setAppLifecycleBackgrounded(false);
    expect(containerFallback.read(pluginWindowsProvider).isBackgrounded, isFalse);
    expect(
      containerFallback.read(pluginWindowsProvider).fallbackLiveCapsuleSummary,
      isNull,
    );

    // 2. LiveActivityPort 返回 true -> 原生实况胶囊接管成功
    final supportedLive = _RecordingLiveActivityPort(supported: true);
    final containerNative = ProviderContainer(
      overrides: [
        mobileRuntimeServicesProvider.overrideWithValue(
          _makeServices(supportedLive),
        ),
        pluginRepositoryFactoryProvider.overrideWithValue((_) => repo),
      ],
    );
    addTearDown(containerNative.dispose);

    final ctrlNative = containerNative.read(pluginWindowsProvider.notifier);
    await ctrlNative.syncPluginsForDevice(daemonId: 'd1', workspaceRoot: '/ws');
    await ctrlNative.setAppLifecycleBackgrounded(true);
    expect(supportedLive.started, hasLength(1));
    expect(
      containerNative.read(pluginWindowsProvider).pluginLiveActivityActive,
      isTrue,
    );
    expect(
      containerNative.read(pluginWindowsProvider).fallbackLiveCapsuleSummary,
      isNull,
    );
  });

  testWidgets('PluginWindowPage 竖屏全屏二级页支持表单输入与提交，>= 840dp 切换并行浮动副面板', (
    tester,
  ) async {
    final repo = _FakePluginRepository(plugins: _samplePlugins);
    final container = ProviderContainer(
      overrides: [
        mobileRuntimeServicesProvider.overrideWithValue(
          _makeServices(_RecordingLiveActivityPort(supported: false)),
        ),
        pluginRepositoryFactoryProvider.overrideWithValue((_) => repo),
      ],
    );
    addTearDown(container.dispose);

    final ctrl = container.read(pluginWindowsProvider.notifier);
    await ctrl.syncPluginsForDevice(daemonId: 'd1', workspaceRoot: '/ws');
    final opened = await ctrl.openPanel(
      daemonId: 'd1',
      pluginId: 'companion',
      windowKey: 'wardrobe',
      workspaceRoot: '/ws',
    );
    expect(opened, isNotNull);
    expect(repo.reportedSnapshots, isNotEmpty);

    // 1. 手机竖屏（< 840dp）：独立全屏二级页 + 表单输入与动作提交
    await tester.pumpWidget(
      UncontrolledProviderScope(
        container: container,
        child: MediaQuery(
          data: const MediaQueryData(size: Size(390, 844)),
          child: Directionality(
            textDirection: TextDirection.ltr,
            child: PluginWindowPage(
              tokens: VerdorThemeTokens.qinqiLight,
              panel: opened!,
              onClose: () {},
            ),
          ),
        ),
      ),
    );
    await tester.pump();
    expect(
      find.byKey(const ValueKey<String>('plugin_window_fullscreen_page')),
      findsOneWidget,
    );
    expect(find.text('来自「伴生扩展」扩展'), findsOneWidget);

    await tester.tap(find.byKey(const ValueKey<String>('sdui_input_nickname')));
    await tester.pump();
    await tester.enterText(find.byType(EditableText), '墨竹');
    await tester.pump();
    await tester.tap(find.byKey(const ValueKey<String>('sdui_button_save')));
    await tester.pump();
    expect(repo.lastSubmittedStateJson, contains('墨竹'));

    // 2. 平板/折叠屏/鸿蒙自由多窗（>= 840dp）：并行浮动副面板形态
    await tester.pumpWidget(
      UncontrolledProviderScope(
        container: container,
        child: MediaQuery(
          data: const MediaQueryData(size: Size(960, 720)),
          child: Directionality(
            textDirection: TextDirection.ltr,
            child: PluginWindowPage(
              tokens: VerdorThemeTokens.qinqiLight,
              panel: opened,
              onClose: () {},
            ),
          ),
        ),
      ),
    );
    await tester.pump();
    expect(
      find.byKey(const ValueKey<String>('plugin_window_floating_side_panel')),
      findsOneWidget,
    );
  });
}
