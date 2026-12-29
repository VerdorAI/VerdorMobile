/// 移动端插件独立窗口、右侧注册视图与前景悬浮表面 Riverpod 状态控制器。
///
/// 依据 `design/0091`、`design/0097`、`spec/0005` 与 `spec/0019`：
/// - 保留多设备全部已启用且受信任插件缓存（供时间线微卡同源、权限与停用态 Fail-Closed 校验），
///   同时管理 `ui.window@v1` 独立窗口、`ui.right_side@v1` `OPEN_VIEW` 二级 SDUI 面板与前景 `overlay`；
/// - 消费来自 `NoticeService` 的 `PluginWindowCommandNotice` 指令并严格按 `(daemonId, pluginId, windowKey)` 隔离；
/// - 仅对 `ui.window@v1` 独立窗口按打开/更新/关闭生命周期调用 `PluginRepository.reportPluginWindowState`
///   向归属 Daemon 定向回执（非 `hasWindowAbility` 插件与 `OPEN_VIEW` 视图面板绝不触发上报）；
/// - 切换后台时令 `PluginOverlayHost` 立即停帧（`isBackgrounded = true`），并将紧凑脱敏摘要
///   [PluginWindowSummaryModel] 组装为 [LiveActivitySummary] 调用 `LiveActivityPort.startOrUpdate(...)`，
///   当系统级实况胶囊不可用返回 `false` 时自动激活 `InAppLiveCapsule` 降级回落。
library;

import 'dart:async';
import 'dart:convert';
import 'dart:ui' as ui;

import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:verdor_mobile/data/grpc_plugin_repository.dart';
import 'package:verdor_mobile/domain/sdui/plugin_window_models.dart';
import 'package:verdor_mobile/features/workspace_state.dart';
import 'package:verdor_mobile/platform/platform_ports.dart';

/// 单个已打开的插件独立面板（`panel` 或 `OPEN_VIEW` 二级视图）运行时状态快照。
class OpenPluginPanelState {
  /// 构造已打开插件面板状态。
  const OpenPluginPanelState({
    required this.daemonId,
    required this.pluginId,
    required this.pluginDisplayName,
    required this.windowKey,
    required this.title,
    required this.viewId,
    this.workspaceRoot = '',
    this.sessionId = '',
    this.slot = 'panel',
    this.reportsWindowState = true,
    this.initialState = const <String, Object?>{},
    this.document,
    this.loading = false,
    this.errorMessage,
    this.formValues = const <String, String>{},
  });

  /// 归属远端设备 ID。
  final String daemonId;

  /// 所属插件 ID。
  final String pluginId;

  /// 宿主侧不可伪造的插件展示名。
  final String pluginDisplayName;

  /// 窗口实例键（`OPEN_VIEW` 二级视图使用 `view:<viewId>` 命名空间）。
  final String windowKey;

  /// 面板标题。
  final String title;

  /// 目标声明式 SDUI 视图 ID。
  final String viewId;

  /// 关联工作区根路径。
  final String workspaceRoot;

  /// 关联对话会话 ID（供右侧视图与动作接口感知会话上下文）。
  final String sessionId;

  /// 请求 `GetPluginView` 时透传的渲染槽位（如 `panel`、`compact`、`sheet`）。
  final String slot;

  /// 打开与关闭该面板时是否应向 Daemon 上报 `ReportPluginWindowState`（`OPEN_VIEW` 恒为 `false`）。
  final bool reportsWindowState;

  /// 从时间线动作 `payloadJson.initialState` 预注入的一次性初始视图状态种子。
  ///
  /// 在 `_loadPanelView` / `invokePanelAction` 收到服务端文档后合并落定并立即清空。
  final Map<String, Object?> initialState;

  /// 已水合的声明式视图文档。
  final SduiViewDocumentModel? document;

  /// 是否正在拉取或提交动作。
  final bool loading;

  /// 可选可读中文错误说明。
  final String? errorMessage;

  /// 用户在表单输入框中录入的本地草稿值。
  final Map<String, String> formValues;

  /// 返回全局唯一复合实例键 `(daemonId::pluginId::windowKey)`。
  String get instanceKey => '$daemonId::$pluginId::$windowKey';

  /// 生成局部更新后的面板快照。
  OpenPluginPanelState copyWith({
    String? title,
    String? viewId,
    String? sessionId,
    String? slot,
    bool? reportsWindowState,
    Map<String, Object?>? initialState,
    SduiViewDocumentModel? document,
    bool? loading,
    String? errorMessage,
    bool clearError = false,
    Map<String, String>? formValues,
  }) {
    return OpenPluginPanelState(
      daemonId: daemonId,
      pluginId: pluginId,
      pluginDisplayName: pluginDisplayName,
      windowKey: windowKey,
      title: title ?? this.title,
      viewId: viewId ?? this.viewId,
      workspaceRoot: workspaceRoot,
      sessionId: sessionId ?? this.sessionId,
      slot: slot ?? this.slot,
      reportsWindowState: reportsWindowState ?? this.reportsWindowState,
      initialState: initialState ?? this.initialState,
      document: document ?? this.document,
      loading: loading ?? this.loading,
      errorMessage: clearError ? null : (errorMessage ?? this.errorMessage),
      formValues: formValues ?? this.formValues,
    );
  }
}

/// 移动端插件独立窗口与悬浮表面全局不可变状态。
class PluginWindowsState {
  /// 构造插件窗口状态快照。
  const PluginWindowsState({
    this.pluginsByDevice = const <String, List<PluginDescriptorModel>>{},
    this.syncedWorkspaceRootByDevice = const <String, String>{},
    this.activeOverlayIndices = const <String, int>{},
    this.hiddenOverlayKeys = const <String>{},
    this.openPanels = const <OpenPluginPanelState>[],
    this.overlayDocuments = const <String, SduiViewDocumentModel>{},
    this.summariesByKey = const <String, PluginWindowSummaryModel>{},
    this.decodedImages = const <String, ui.Image>{},
    this.isBackgrounded = false,
    this.pluginLiveActivityActive = false,
    this.activePluginLiveTaskId,
    this.fallbackLiveCapsuleSummary,
    this.fallbackLiveCapsuleDaemonId = '',
    this.fallbackLiveCapsuleTitle = '',
  });

  /// 按 `daemonId` 隔离的已同步插件及其 `ui.window@v1` 蓝图目录。
  final Map<String, List<PluginDescriptorModel>> pluginsByDevice;

  /// 按 `daemonId` 记录最近一次完成 `listPlugins` 同步对应的归一化 `workspaceRoot`（防同设备切工作区串桶）。
  final Map<String, String> syncedWorkspaceRootByDevice;

  /// 按 `daemonId` 记录当前前景激活的 `overlay` 索引。
  final Map<String, int> activeOverlayIndices;

  /// 已被显式隐藏/关闭的悬浮挂件实例键集合（`daemonId::pluginId::windowKey`）。
  final Set<String> hiddenOverlayKeys;

  /// 已打开的独立 `panel` 面板栈（栈顶位于末尾）。
  final List<OpenPluginPanelState> openPanels;

  /// 按 `daemonId::pluginId::windowKey` 缓存的悬浮挂件声明式文档。
  final Map<String, SduiViewDocumentModel> overlayDocuments;

  /// 按 `daemonId::pluginId::windowKey` 缓存的最新紧凑脱敏摘要。
  final Map<String, PluginWindowSummaryModel> summariesByKey;

  /// 按 `pluginId::assetPath` 缓存的已解码图集位图。
  final Map<String, ui.Image> decodedImages;

  /// 应用当前是否处于后台态（为 `true` 时冻结 `PluginOverlayHost` 帧时钟）。
  final bool isBackgrounded;

  /// 插件摘要是否已由系统级实况胶囊（灵动岛/鸿蒙实况窗/Live Updates）接管。
  final bool pluginLiveActivityActive;

  /// 当前已注册至 [LiveActivityPort] 的插件实况任务 ID。
  final String? activePluginLiveTaskId;

  /// 当系统级实况胶囊返回 `false` 时回落交由 `InAppLiveCapsule` 呈现的插件摘要。
  final PluginWindowSummaryModel? fallbackLiveCapsuleSummary;

  /// 回落胶囊归属的远端设备 ID。
  final String fallbackLiveCapsuleDaemonId;

  /// 回落胶囊归属的插件/窗口标题。
  final String fallbackLiveCapsuleTitle;

  /// 获取当前栈顶待呈现的独立面板（无打开面板时返回 `null`）。
  OpenPluginPanelState? get topPanel =>
      openPanels.isEmpty ? null : openPanels.last;

  /// 列举指定设备 [daemonId] 下所有已启用、移动端可见且未隐藏的 `overlay` 蓝图。
  List<PluginWindowBlueprintModel> activeOverlaysForDevice(String daemonId) {
    final plugins =
        pluginsByDevice[daemonId] ?? const <PluginDescriptorModel>[];
    final out = <PluginWindowBlueprintModel>[];
    for (final plugin in plugins) {
      if (!plugin.isActionable) {
        continue;
      }
      for (final bp in plugin.windows) {
        if (bp.preset != PluginWindowPreset.overlay || !bp.isMobileVisible) {
          continue;
        }
        final key = '$daemonId::${bp.pluginId}::${bp.windowKey}';
        if (!hiddenOverlayKeys.contains(key)) {
          out.add(bp);
        }
      }
    }
    return List<PluginWindowBlueprintModel>.unmodifiable(out);
  }

  /// 获取指定设备当前选中的悬浮挂件索引。
  int activeOverlayIndexForDevice(String daemonId) {
    final list = activeOverlaysForDevice(daemonId);
    if (list.isEmpty) {
      return 0;
    }
    return (activeOverlayIndices[daemonId] ?? 0).clamp(0, list.length - 1);
  }

  /// 生成局部更新后的状态快照。
  PluginWindowsState copyWith({
    Map<String, List<PluginDescriptorModel>>? pluginsByDevice,
    Map<String, String>? syncedWorkspaceRootByDevice,
    Map<String, int>? activeOverlayIndices,
    Set<String>? hiddenOverlayKeys,
    List<OpenPluginPanelState>? openPanels,
    Map<String, SduiViewDocumentModel>? overlayDocuments,
    Map<String, PluginWindowSummaryModel>? summariesByKey,
    Map<String, ui.Image>? decodedImages,
    bool? isBackgrounded,
    bool? pluginLiveActivityActive,
    String? activePluginLiveTaskId,
    bool clearActiveLiveTaskId = false,
    PluginWindowSummaryModel? fallbackLiveCapsuleSummary,
    bool clearFallbackLiveCapsule = false,
    String? fallbackLiveCapsuleDaemonId,
    String? fallbackLiveCapsuleTitle,
  }) {
    return PluginWindowsState(
      pluginsByDevice: pluginsByDevice ?? this.pluginsByDevice,
      syncedWorkspaceRootByDevice:
          syncedWorkspaceRootByDevice ?? this.syncedWorkspaceRootByDevice,
      activeOverlayIndices: activeOverlayIndices ?? this.activeOverlayIndices,
      hiddenOverlayKeys: hiddenOverlayKeys ?? this.hiddenOverlayKeys,
      openPanels: openPanels ?? this.openPanels,
      overlayDocuments: overlayDocuments ?? this.overlayDocuments,
      summariesByKey: summariesByKey ?? this.summariesByKey,
      decodedImages: decodedImages ?? this.decodedImages,
      isBackgrounded: isBackgrounded ?? this.isBackgrounded,
      pluginLiveActivityActive:
          pluginLiveActivityActive ?? this.pluginLiveActivityActive,
      activePluginLiveTaskId: clearActiveLiveTaskId
          ? null
          : (activePluginLiveTaskId ?? this.activePluginLiveTaskId),
      fallbackLiveCapsuleSummary: clearFallbackLiveCapsule
          ? null
          : (fallbackLiveCapsuleSummary ?? this.fallbackLiveCapsuleSummary),
      fallbackLiveCapsuleDaemonId: clearFallbackLiveCapsule
          ? ''
          : (fallbackLiveCapsuleDaemonId ?? this.fallbackLiveCapsuleDaemonId),
      fallbackLiveCapsuleTitle: clearFallbackLiveCapsule
          ? ''
          : (fallbackLiveCapsuleTitle ?? this.fallbackLiveCapsuleTitle),
    );
  }
}

/// 移动端插件独立窗口与悬浮表面主控制器（Riverpod `Notifier`）。
///
/// 订阅 [MobileWorkspaceNotifier.pluginWindowCommands] 广播流并监听活跃设备连接状态，
/// 负责按 `(daemonId, pluginId, windowKey)` 隔离多设备插件窗口、强制执行单插件与全局
/// 窗口数量上限、后台切换停帧并驱动系统实况/应用内胶囊降级；在 `ref.onDispose` 中自动
/// 取消指令流订阅。
class PluginWindowsController extends Notifier<PluginWindowsState> {
  /// 单插件并发独立窗口硬上限（对齐 `design/0091`）。
  static const int maxWindowsPerPlugin = 3;

  /// 全局独立面板软上限（对齐 `design/0091`）。
  static const int maxGlobalPanels = 5;

  /// 客户端上报标识前缀。
  static const String mobileClientId = 'verdor-mobile';

  final Map<String, int> _syncSeqByDevice = <String, int>{};

  @override
  PluginWindowsState build() {
    final cmdSub = ref
        .read(mobileWorkspaceProvider.notifier)
        .pluginWindowCommands
        .listen((event) {
          unawaited(
            handleWindowCommand(
              daemonId: event.daemonId,
              command: event.command,
            ),
          );
        });
    ref.onDispose(() {
      unawaited(cmdSub.cancel());
    });
    ref.listen<(String, DeviceConnectionStatus, String)>(
      mobileWorkspaceProvider.select(
        (s) => (s.activeDeviceId, s.connectionStatus, s.activeWorkspaceRoot),
      ),
      (prev, next) {
        final (daemonId, status, root) = next;
        final normalizedRoot = root.trim();
        final prevRoot = prev?.$3.trim();
        if (daemonId.isNotEmpty &&
            status == DeviceConnectionStatus.connected &&
            (prev == null ||
                prev.$1 != daemonId ||
                prev.$2 != DeviceConnectionStatus.connected ||
                prevRoot != normalizedRoot)) {
          unawaited(
            syncPluginsForDevice(
              daemonId: daemonId,
              workspaceRoot: normalizedRoot,
            ),
          );
        } else if (prev != null &&
            prev.$1.isNotEmpty &&
            (status == DeviceConnectionStatus.disconnected ||
                daemonId.isEmpty)) {
          clearDeviceWindows(prev.$1);
        }
      },
    );
    return const PluginWindowsState();
  }

  // ==============================
  // 公开多设备插件同步、指令消费与生命周期方法
  // ==============================

  /// 拉取指定设备全部已启用、受信任且可交互插件并初始化默认可见悬浮挂件。
  ///
  /// 依据 `design/0097`：完整保留非 `ui.window@v1` 插件（如 `verdor-github`）的描述、
  /// 右侧注册视图蓝图与已授权限缓存，并记录归一化 `workspaceRoot` 防止同设备切工作区串桶。
  Future<void> syncPluginsForDevice({
    required String daemonId,
    required String workspaceRoot,
  }) async {
    final repo = _resolveRepo();
    if (repo == null || daemonId.isEmpty) {
      return;
    }
    final normalizedRoot = workspaceRoot.trim();
    final seq = (_syncSeqByDevice[daemonId] ?? 0) + 1;
    _syncSeqByDevice[daemonId] = seq;
    try {
      final list = await repo.listPlugins(
        workspaceRoot: normalizedRoot,
        includeDisabled: false,
      );
      if (!ref.mounted || _syncSeqByDevice[daemonId] != seq) {
        return;
      }
      final activePlugins = list
          .where((p) => p.isActionable)
          .toList(growable: false);

      final nextByDevice = Map<String, List<PluginDescriptorModel>>.from(
        state.pluginsByDevice,
      )..[daemonId] = activePlugins;
      final nextSyncedRoots = Map<String, String>.from(
        state.syncedWorkspaceRootByDevice,
      )..[daemonId] = normalizedRoot;

      final nextHidden = Set<String>.from(state.hiddenOverlayKeys);
      for (final plugin in activePlugins) {
        for (final bp in plugin.windows) {
          if (bp.preset == PluginWindowPreset.overlay && !bp.autoOpenOnEnable) {
            nextHidden.add('$daemonId::${bp.pluginId}::${bp.windowKey}');
          }
        }
      }

      state = state.copyWith(
        pluginsByDevice: Map<String, List<PluginDescriptorModel>>.unmodifiable(
          nextByDevice,
        ),
        syncedWorkspaceRootByDevice: Map<String, String>.unmodifiable(
          nextSyncedRoots,
        ),
        hiddenOverlayKeys: Set<String>.unmodifiable(nextHidden),
      );

      for (final bp in state.activeOverlaysForDevice(daemonId)) {
        await _hydrateOverlayView(
          repo: repo,
          daemonId: daemonId,
          workspaceRoot: normalizedRoot,
          blueprint: bp,
          preserveExistingSummary: true,
        );
        unawaited(
          reportPluginWindows(
            daemonId: daemonId,
            pluginId: bp.pluginId,
            workspaceRoot: normalizedRoot,
          ),
        );
      }
    } catch (_) {}
  }

  /// 查找指定设备上已启用、受信任且可交互的插件描述模型（未命中返回 `null`）。
  PluginDescriptorModel? findPlugin({
    required String daemonId,
    required String pluginId,
  }) {
    final target = pluginId.trim();
    if (daemonId.isEmpty || target.isEmpty) {
      return null;
    }
    for (final plugin in pluginsForDevice(daemonId)) {
      if (plugin.pluginId == target && plugin.isActionable) {
        return plugin;
      }
    }
    return null;
  }

  /// 打开开放插件在右侧面板注册的声明式视图（`OPEN_VIEW` 专用二级 SDUI 面板，`design/0097`）。
  ///
  /// 严格执行 Fail-Closed 同源与能力校验：
  /// - 目标插件须在当前设备已启用、受信任且提供 `ui.right_side@v1` 能力；
  /// - [viewId] 须命中 [PluginDescriptorModel.matchRegisteredView]（支持精确、`*` 通配前缀与 `{param}` 模板）；
  /// - 面板标记为 `reportsWindowState: false`，打开或关闭均不触发 `reportPluginWindows`。
  Future<OpenPluginPanelState?> openPluginViewPanel({
    required String daemonId,
    required String pluginId,
    required String viewId,
    String workspaceRoot = '',
    String sessionId = '',
    String? title,
    String? slot,
    Map<String, Object?> initialState = const <String, Object?>{},
  }) async {
    final trimmedViewId = viewId.trim();
    if (daemonId.isEmpty || pluginId.trim().isEmpty || trimmedViewId.isEmpty) {
      return null;
    }
    final plugin = findPlugin(daemonId: daemonId, pluginId: pluginId);
    if (plugin == null || !plugin.hasRightSideAbility) {
      return null;
    }
    final matched = plugin.matchRegisteredView(trimmedViewId);
    if (matched == null) {
      return null;
    }
    final resolvedSlot = (slot != null && slot.trim().isNotEmpty)
        ? slot.trim()
        : (matched.slot.isNotEmpty ? matched.slot : 'compact');
    final resolvedTitle = (title != null && title.trim().isNotEmpty)
        ? title.trim()
        : (matched.title.isNotEmpty
              ? matched.title
              : (plugin.rightSideTitle.isNotEmpty
                    ? plugin.rightSideTitle
                    : plugin.displayName));
    return openPanel(
      daemonId: daemonId,
      pluginId: plugin.pluginId,
      windowKey: 'view:$trimmedViewId',
      workspaceRoot: workspaceRoot,
      sessionId: sessionId,
      title: resolvedTitle,
      viewId: trimmedViewId,
      slot: resolvedSlot,
      reportsWindowState: false,
      initialState: Map<String, Object?>.unmodifiable(initialState),
    );
  }

  /// 按精确 `windowKey` 打开已声明的 `ui.window@v1` 独立窗口面板（Fail-Closed，绝不回落至首项蓝图）。
  Future<OpenPluginPanelState?> openRegisteredWindow({
    required String daemonId,
    required String pluginId,
    required String windowKey,
    String workspaceRoot = '',
    String sessionId = '',
    String? title,
  }) async {
    final trimmedKey = windowKey.trim();
    if (daemonId.isEmpty || pluginId.trim().isEmpty || trimmedKey.isEmpty) {
      return null;
    }
    final plugin = findPlugin(daemonId: daemonId, pluginId: pluginId);
    if (plugin == null || !plugin.hasWindowAbility) {
      return null;
    }
    final bp = plugin.findWindowBlueprint(trimmedKey);
    if (bp == null || !bp.isMobileVisible) {
      return null;
    }
    return openPanel(
      daemonId: daemonId,
      pluginId: plugin.pluginId,
      windowKey: bp.windowKey,
      workspaceRoot: workspaceRoot,
      sessionId: sessionId,
      title: (title != null && title.trim().isNotEmpty)
          ? title.trim()
          : bp.displayTitle,
      viewId: bp.effectiveMobileViewId,
      slot: 'panel',
      reportsWindowState: true,
    );
  }

  /// 从时间线动作卡安全调用开放插件 `ui.sdui@v1` 受治理动作（空 `viewId`，不污染主视图缓存）。
  Future<PluginActionResultModel?> invokeTimelinePluginAction({
    required String daemonId,
    required String pluginId,
    required String workspaceRoot,
    required String sessionId,
    required String actionId,
    String payloadJson = '{}',
  }) async {
    final trimmedAction = actionId.trim();
    if (daemonId.isEmpty ||
        pluginId.trim().isEmpty ||
        trimmedAction.isEmpty) {
      return null;
    }
    final plugin = findPlugin(daemonId: daemonId, pluginId: pluginId);
    if (plugin == null || !plugin.hasSduiAbility) {
      return null;
    }
    final repo = _resolveRepo();
    if (repo == null) {
      return null;
    }
    return repo.invokePluginAction(
      pluginId: plugin.pluginId,
      workspaceRoot: workspaceRoot,
      sessionId: sessionId,
      viewId: '',
      actionId: trimmedAction,
      payloadJson: payloadJson.trim().isNotEmpty ? payloadJson.trim() : '{}',
      stateJson: '{}',
    );
  }

  /// 消费 `NoticeFrame_Payload.pluginWindowCommand` 指令并更新面板栈或悬浮挂件状态。
  Future<void> handleWindowCommand({
    required String daemonId,
    required PluginWindowCommandModel command,
  }) async {
    if (daemonId.isEmpty ||
        command.pluginId.isEmpty ||
        command.windowKey.isEmpty) {
      return;
    }
    final compositeKey = '$daemonId::${command.pluginId}::${command.windowKey}';
    final blueprint = _findBlueprint(
      daemonId: daemonId,
      pluginId: command.pluginId,
      windowKey: command.blueprintKey.isNotEmpty
          ? command.blueprintKey
          : command.windowKey,
    );

    if (command.summary != null) {
      final nextSummaries = Map<String, PluginWindowSummaryModel>.from(
        state.summariesByKey,
      )..[compositeKey] = command.summary!;
      state = state.copyWith(
        summariesByKey: Map<String, PluginWindowSummaryModel>.unmodifiable(
          nextSummaries,
        ),
      );
    }

    switch (command.op) {
      case PluginWindowCommandOp.open:
        if (command.preset == PluginWindowPreset.overlay) {
          final nextHidden = Set<String>.from(state.hiddenOverlayKeys)
            ..remove(compositeKey);
          state = state.copyWith(
            hiddenOverlayKeys: Set<String>.unmodifiable(nextHidden),
          );
          final repo = _resolveRepo();
          if (repo != null && blueprint != null) {
            await _hydrateOverlayView(
              repo: repo,
              daemonId: daemonId,
              workspaceRoot: command.workspaceRoot,
              blueprint: blueprint,
              overrideViewId: command.viewId,
            );
          }
          await reportPluginWindows(
            daemonId: daemonId,
            pluginId: command.pluginId,
            workspaceRoot: command.workspaceRoot,
          );
          if (state.isBackgrounded) {
            await _syncBackgroundLiveActivity(enabled: true);
          }
          return;
        }
        await openPanel(
          daemonId: daemonId,
          pluginId: command.pluginId,
          windowKey: command.windowKey,
          workspaceRoot: command.workspaceRoot,
          title: command.title.isNotEmpty
              ? command.title
              : (blueprint?.displayTitle ?? command.pluginId),
          viewId: command.viewId.isNotEmpty
              ? command.viewId
              : (blueprint?.effectiveMobileViewId ?? 'main'),
        );

      case PluginWindowCommandOp.update:
        if (command.visible == false &&
            command.preset == PluginWindowPreset.overlay) {
          final nextHidden = Set<String>.from(state.hiddenOverlayKeys)
            ..add(compositeKey);
          state = state.copyWith(
            hiddenOverlayKeys: Set<String>.unmodifiable(nextHidden),
          );
        } else if (command.visible == true &&
            command.preset == PluginWindowPreset.overlay) {
          final nextHidden = Set<String>.from(state.hiddenOverlayKeys)
            ..remove(compositeKey);
          state = state.copyWith(
            hiddenOverlayKeys: Set<String>.unmodifiable(nextHidden),
          );
        }
        if (command.title.isNotEmpty) {
          final nextPanels = state.openPanels
              .map(
                (p) => p.instanceKey == compositeKey
                    ? p.copyWith(title: command.title)
                    : p,
              )
              .toList(growable: false);
          state = state.copyWith(openPanels: nextPanels);
        }
        if (command.refreshView) {
          final matching = state.openPanels
              .where((p) => p.instanceKey == compositeKey)
              .firstOrNull;
          if (matching != null) {
            await _loadPanelView(matching);
          }
        }
        if (state.isBackgrounded) {
          await _syncBackgroundLiveActivity(enabled: true);
        }
        await reportPluginWindows(
          daemonId: daemonId,
          pluginId: command.pluginId,
          workspaceRoot: command.workspaceRoot,
        );

      case PluginWindowCommandOp.close:
        if (command.preset == PluginWindowPreset.overlay) {
          final nextHidden = Set<String>.from(state.hiddenOverlayKeys)
            ..add(compositeKey);
          state = state.copyWith(
            hiddenOverlayKeys: Set<String>.unmodifiable(nextHidden),
          );
          await reportPluginWindows(
            daemonId: daemonId,
            pluginId: command.pluginId,
            workspaceRoot: command.workspaceRoot,
          );
          return;
        }
        await closePanel(
          daemonId: daemonId,
          pluginId: command.pluginId,
          windowKey: command.windowKey,
          workspaceRoot: command.workspaceRoot,
        );
    }
  }

  /// 打开或激活一个独立插件面板（受单插件 `<= 3` 与全局面板 `<= 5` 配额保护）。
  Future<OpenPluginPanelState?> openPanel({
    required String daemonId,
    required String pluginId,
    required String windowKey,
    String workspaceRoot = '',
    String sessionId = '',
    String? title,
    String? viewId,
    String slot = 'panel',
    bool reportsWindowState = true,
    Map<String, Object?> initialState = const <String, Object?>{},
  }) async {
    final instanceKey = '$daemonId::$pluginId::$windowKey';
    final existingIndex = state.openPanels.indexWhere(
      (p) => p.instanceKey == instanceKey,
    );
    final bp = reportsWindowState
        ? _findBlueprint(
            daemonId: daemonId,
            pluginId: pluginId,
            windowKey: windowKey,
          )
        : null;
    final pluginName =
        bp?.pluginDisplayName ??
        _findPluginDisplayName(daemonId: daemonId, pluginId: pluginId);
    final resolvedTitle = (title != null && title.trim().isNotEmpty)
        ? title.trim()
        : (bp?.displayTitle ?? pluginName);
    final resolvedViewId = (viewId != null && viewId.trim().isNotEmpty)
        ? viewId.trim()
        : (bp?.effectiveMobileViewId ?? 'main');
    final shouldReport =
        reportsWindowState &&
        (findPlugin(daemonId: daemonId, pluginId: pluginId)?.hasWindowAbility ??
            true);

    if (existingIndex >= 0) {
      final existing = state.openPanels[existingIndex].copyWith(
        title: resolvedTitle,
        viewId: resolvedViewId,
        sessionId: sessionId.isNotEmpty ? sessionId : null,
        slot: slot,
        reportsWindowState: shouldReport,
        initialState: Map<String, Object?>.unmodifiable(initialState),
        loading: true,
        clearError: true,
      );
      final reordered = <OpenPluginPanelState>[
        ...state.openPanels.where((p) => p.instanceKey != instanceKey),
        existing,
      ];
      state = state.copyWith(
        openPanels: List<OpenPluginPanelState>.unmodifiable(reordered),
      );
      await _loadPanelView(existing);
      if (shouldReport) {
        await reportPluginWindows(
          daemonId: daemonId,
          pluginId: pluginId,
          workspaceRoot: workspaceRoot,
        );
      }
      return state.openPanels.last;
    }

    final pluginPanelCount = state.openPanels
        .where((p) => p.daemonId == daemonId && p.pluginId == pluginId)
        .length;
    if (pluginPanelCount >= maxWindowsPerPlugin ||
        state.openPanels.length >= maxGlobalPanels) {
      return null;
    }

    final created = OpenPluginPanelState(
      daemonId: daemonId,
      pluginId: pluginId,
      pluginDisplayName: pluginName,
      windowKey: windowKey,
      title: resolvedTitle,
      viewId: resolvedViewId,
      workspaceRoot: workspaceRoot,
      sessionId: sessionId,
      slot: slot,
      reportsWindowState: shouldReport,
      initialState: Map<String, Object?>.unmodifiable(initialState),
      loading: true,
    );
    state = state.copyWith(
      openPanels: List<OpenPluginPanelState>.unmodifiable(
        <OpenPluginPanelState>[...state.openPanels, created],
      ),
    );
    await _loadPanelView(created);
    if (shouldReport) {
      await reportPluginWindows(
        daemonId: daemonId,
        pluginId: pluginId,
        workspaceRoot: workspaceRoot,
      );
    }
    return state.openPanels
        .where((p) => p.instanceKey == instanceKey)
        .firstOrNull;
  }

  /// 关闭指定独立面板并在其属于 `ui.window@v1` 窗口时向归属 Daemon 上报最新窗口快照。
  Future<void> closePanel({
    required String daemonId,
    required String pluginId,
    required String windowKey,
    String workspaceRoot = '',
  }) async {
    final instanceKey = '$daemonId::$pluginId::$windowKey';
    final closing = state.openPanels
        .where((p) => p.instanceKey == instanceKey)
        .firstOrNull;
    if (closing == null) {
      return;
    }
    final next = state.openPanels
        .where((p) => p.instanceKey != instanceKey)
        .toList(growable: false);
    state = state.copyWith(
      openPanels: List<OpenPluginPanelState>.unmodifiable(next),
    );
    if (closing.reportsWindowState) {
      await reportPluginWindows(
        daemonId: daemonId,
        pluginId: pluginId,
        workspaceRoot: workspaceRoot,
      );
    }
  }

  /// 更新指定面板内声明式表单输入框的当前草稿值。
  void updatePanelFormValue({
    required String instanceKey,
    required String fieldKey,
    required String value,
  }) {
    final nextPanels = state.openPanels
        .map((p) {
          if (p.instanceKey != instanceKey) {
            return p;
          }
          final nextForm = Map<String, String>.from(p.formValues)
            ..[fieldKey] = value;
          return p.copyWith(
            formValues: Map<String, String>.unmodifiable(nextForm),
          );
        })
        .toList(growable: false);
    state = state.copyWith(
      openPanels: List<OpenPluginPanelState>.unmodifiable(nextPanels),
    );
  }

  /// 调用独立面板内声明的交互动作并刷新视图文档与摘要。
  Future<void> invokePanelAction({
    required OpenPluginPanelState panel,
    required String actionId,
    String payloadJson = '{}',
  }) async {
    final repo = _resolveRepo();
    if (repo == null) {
      return;
    }
    final latestPanel =
        state.openPanels
            .where((p) => p.instanceKey == panel.instanceKey)
            .firstOrNull ??
        panel;
    final mergedState = <String, Object?>{
      ...?latestPanel.document?.state,
      ...latestPanel.initialState,
      ...latestPanel.formValues,
    };
    _replacePanel(panel.instanceKey, (p) => p.copyWith(loading: true));
    try {
      final result = await repo.invokePluginAction(
        pluginId: panel.pluginId,
        workspaceRoot: panel.workspaceRoot,
        sessionId: latestPanel.sessionId,
        viewId: panel.viewId,
        actionId: actionId,
        payloadJson: payloadJson,
        stateJson: jsonEncode(mergedState),
      );
      if (!ref.mounted) {
        return;
      }
      if (result.updatedDocument != null) {
        final updatedDoc = result.updatedDocument!;
        _replacePanel(panel.instanceKey, (p) {
          final mergedDoc = p.initialState.isEmpty
              ? updatedDoc
              : updatedDoc.copyWith(
                  state: Map<String, Object?>.unmodifiable(<String, Object?>{
                    ...p.initialState,
                    ...updatedDoc.state,
                  }),
                );
          return p.copyWith(
            loading: false,
            document: mergedDoc,
            initialState: const <String, Object?>{},
            clearError: true,
          );
        });
        if (updatedDoc.windowSummary != null) {
          final nextSummaries = Map<String, PluginWindowSummaryModel>.from(
            state.summariesByKey,
          )..[panel.instanceKey] = updatedDoc.windowSummary!;
          state = state.copyWith(
            summariesByKey: Map<String, PluginWindowSummaryModel>.unmodifiable(
              nextSummaries,
            ),
          );
        }
      } else {
        _replacePanel(
          panel.instanceKey,
          (p) => p.copyWith(
            loading: false,
            errorMessage: result.ok
                ? null
                : (result.errorMessage.isNotEmpty
                      ? result.errorMessage
                      : '执行扩展操作未完成，请稍后重试。'),
            clearError: result.ok,
          ),
        );
      }
    } catch (_) {
      if (ref.mounted) {
        _replacePanel(
          panel.instanceKey,
          (p) =>
              p.copyWith(loading: false, errorMessage: '执行扩展操作失败，请检查网络连接后重试。'),
        );
      }
    }
  }

  /// 切换指定设备当前激活的前景悬浮插件索引。
  void selectOverlayIndex({required String daemonId, required int index}) {
    final overlays = state.activeOverlaysForDevice(daemonId);
    if (overlays.isEmpty) {
      return;
    }
    final nextIndices = Map<String, int>.from(state.activeOverlayIndices)
      ..[daemonId] = index.clamp(0, overlays.length - 1);
    state = state.copyWith(
      activeOverlayIndices: Map<String, int>.unmodifiable(nextIndices),
    );
  }

  /// 响应应用前后台生命周期变化：
  /// - 进入后台（`backgrounded == true`）立即冻结 `PluginOverlayHost` 定时器，并将活跃插件
  ///   [PluginWindowSummaryModel] 组装为 [LiveActivitySummary] 桥接至 [LiveActivityPort]；
  ///   当原生实况胶囊返回 `false` 时自动写入 [PluginWindowsState.fallbackLiveCapsuleSummary]
  ///   交由 `InAppLiveCapsule` 承接；
  /// - 回到前台（`backgrounded == false`）恢复前景动画并结束后台专属实况活动。
  Future<void> setAppLifecycleBackgrounded(
    bool backgrounded, {
    bool liveCapsuleEnabled = true,
  }) async {
    if (state.isBackgrounded == backgrounded && !backgrounded) {
      return;
    }
    state = state.copyWith(isBackgrounded: backgrounded);
    if (backgrounded) {
      await _syncBackgroundLiveActivity(enabled: liveCapsuleEnabled);
    } else {
      final activeTaskId = state.activePluginLiveTaskId;
      if (activeTaskId != null) {
        final livePort = ref.read(mobileRuntimeServicesProvider).liveActivity;
        await livePort.end(activeTaskId);
      }
      if (ref.mounted) {
        state = state.copyWith(
          pluginLiveActivityActive: false,
          clearActiveLiveTaskId: true,
          clearFallbackLiveCapsule: true,
        );
      }
    }
  }

  /// 显式按当前 `ui.window@v1` 插件窗口状态向归属 Daemon 上报 `ReportPluginWindowState`。
  ///
  /// 非 `hasWindowAbility` 插件及 `OPEN_VIEW` 二级视图面板将被短路跳过，避免非法窗口状态上报。
  Future<void> reportPluginWindows({
    required String daemonId,
    required String pluginId,
    String workspaceRoot = '',
  }) async {
    final repo = _resolveRepo();
    if (repo == null) {
      return;
    }
    final plugin = findPlugin(daemonId: daemonId, pluginId: pluginId);
    if (plugin != null && !plugin.hasWindowAbility) {
      return;
    }
    final reports = <PluginOpenWindowReport>[];
    for (final bp in state.activeOverlaysForDevice(daemonId)) {
      if (bp.pluginId == pluginId) {
        reports.add(
          PluginOpenWindowReport(
            windowKey: bp.windowKey,
            preset: PluginWindowPreset.overlay,
            title: bp.displayTitle,
            visible: !state.isBackgrounded,
            focused: false,
            alwaysOnTop: true,
            logicalWidth: bp.defaultWidth > 0 ? bp.defaultWidth : 76,
            logicalHeight: bp.defaultHeight > 0 ? bp.defaultHeight : 82,
          ),
        );
      }
    }
    for (final panel in state.openPanels) {
      if (panel.daemonId == daemonId &&
          panel.pluginId == pluginId &&
          panel.reportsWindowState) {
        reports.add(
          PluginOpenWindowReport(
            windowKey: panel.windowKey,
            preset: PluginWindowPreset.panel,
            title: panel.title,
            visible: !state.isBackgrounded,
            focused: state.topPanel?.instanceKey == panel.instanceKey,
            alwaysOnTop: false,
          ),
        );
      }
    }
    try {
      await repo.reportPluginWindowState(
        clientId: mobileClientId,
        pluginId: pluginId,
        workspaceRoot: workspaceRoot,
        windows: reports,
      );
    } catch (_) {}
  }

  /// 当单台远端设备断开连接时清理归属该设备的全部窗口蓝图与打开面板（严守多机隔离）。
  void clearDeviceWindows(String daemonId) {
    if (daemonId.isEmpty) {
      return;
    }
    _syncSeqByDevice[daemonId] = (_syncSeqByDevice[daemonId] ?? 0) + 1;
    final nextByDevice = Map<String, List<PluginDescriptorModel>>.from(
      state.pluginsByDevice,
    )..remove(daemonId);
    final nextSyncedRoots = Map<String, String>.from(
      state.syncedWorkspaceRootByDevice,
    )..remove(daemonId);
    final nextPanels = state.openPanels
        .where((p) => p.daemonId != daemonId)
        .toList(growable: false);
    final nextSummaries = Map<String, PluginWindowSummaryModel>.from(
      state.summariesByKey,
    )..removeWhere((k, _) => k.startsWith('$daemonId::'));
    final nextDocs = Map<String, SduiViewDocumentModel>.from(
      state.overlayDocuments,
    )..removeWhere((k, _) => k.startsWith('$daemonId::'));
    state = state.copyWith(
      pluginsByDevice: Map<String, List<PluginDescriptorModel>>.unmodifiable(
        nextByDevice,
      ),
      syncedWorkspaceRootByDevice: Map<String, String>.unmodifiable(
        nextSyncedRoots,
      ),
      openPanels: List<OpenPluginPanelState>.unmodifiable(nextPanels),
      summariesByKey: Map<String, PluginWindowSummaryModel>.unmodifiable(
        nextSummaries,
      ),
      overlayDocuments: Map<String, SduiViewDocumentModel>.unmodifiable(
        nextDocs,
      ),
      clearFallbackLiveCapsule: state.fallbackLiveCapsuleDaemonId == daemonId,
    );
  }

  /// 将 [PluginWindowSummaryModel] 组装为 [LiveActivitySummary]（纯映射，便于单测复用）。
  static LiveActivitySummary buildLiveActivitySummary({
    required String daemonId,
    required String pluginId,
    required String windowKey,
    required String fallbackTitle,
    required String fallbackSessionId,
    required PluginWindowSummaryModel summary,
  }) {
    final resolvedTitle = summary.title.isNotEmpty
        ? summary.title
        : fallbackTitle;
    final resolvedDetail = summary.subtitle.isNotEmpty
        ? summary.subtitle
        : '扩展正在远端同步最新状态';
    final resolvedSession = summary.targetSessionId.isNotEmpty
        ? summary.targetSessionId
        : fallbackSessionId;
    return LiveActivitySummary(
      taskId: 'verdor-plugin-$daemonId-$pluginId-$windowKey',
      daemonId: daemonId,
      sessionId: resolvedSession,
      title: resolvedTitle,
      detail: resolvedDetail,
      badgeLabel: summary.effectiveBadgeLabel,
      isWarning: summary.isWarning,
    );
  }

  // ==============================
  // 私有仓储获取、视图加载与实况胶囊桥接辅助
  // ==============================

  PluginRepository? _resolveRepo() {
    return ref.read(pluginRepositoryFactoryProvider)(ref);
  }

  Future<void> _hydrateOverlayView({
    required PluginRepository repo,
    required String daemonId,
    required String workspaceRoot,
    required PluginWindowBlueprintModel blueprint,
    String overrideViewId = '',
    bool preserveExistingSummary = false,
  }) async {
    final targetViewId = overrideViewId.trim().isNotEmpty
        ? overrideViewId.trim()
        : blueprint.effectiveMobileViewId;
    final compositeKey =
        '$daemonId::${blueprint.pluginId}::${blueprint.windowKey}';
    try {
      final doc = await repo.getPluginView(
        pluginId: blueprint.pluginId,
        workspaceRoot: workspaceRoot,
        viewId: targetViewId,
        slot: 'overlay',
      );
      if (!ref.mounted || doc == null) {
        return;
      }
      final nextDocs = Map<String, SduiViewDocumentModel>.from(
        state.overlayDocuments,
      )..[compositeKey] = doc;
      final nextSummaries = Map<String, PluginWindowSummaryModel>.from(
        state.summariesByKey,
      );
      if (doc.windowSummary != null &&
          (!preserveExistingSummary ||
              !nextSummaries.containsKey(compositeKey))) {
        nextSummaries[compositeKey] = doc.windowSummary!;
      }
      state = state.copyWith(
        overlayDocuments: Map<String, SduiViewDocumentModel>.unmodifiable(
          nextDocs,
        ),
        summariesByKey: Map<String, PluginWindowSummaryModel>.unmodifiable(
          nextSummaries,
        ),
      );

      final sprite = doc.findFirstSpriteSheet();
      if (sprite != null && sprite.assetPath.isNotEmpty) {
        unawaited(
          _loadAndDecodeSpriteAsset(
            repo: repo,
            pluginId: blueprint.pluginId,
            workspaceRoot: workspaceRoot,
            assetPath: sprite.assetPath,
          ),
        );
      }
    } catch (_) {}
  }

  Future<void> _loadPanelView(OpenPluginPanelState panel) async {
    final repo = _resolveRepo();
    if (repo == null) {
      _replacePanel(
        panel.instanceKey,
        (p) => p.copyWith(loading: false, errorMessage: '当前尚未连接到远端电脑。'),
      );
      return;
    }
    try {
      final doc = await repo.getPluginView(
        pluginId: panel.pluginId,
        workspaceRoot: panel.workspaceRoot,
        sessionId: panel.sessionId,
        viewId: panel.viewId,
        slot: panel.slot,
      );
      if (!ref.mounted) {
        return;
      }
      _replacePanel(panel.instanceKey, (p) {
        final targetDoc = doc ?? p.document;
        final mergedDoc = (targetDoc != null && p.initialState.isNotEmpty)
            ? targetDoc.copyWith(
                state: Map<String, Object?>.unmodifiable(<String, Object?>{
                  ...targetDoc.state,
                  ...p.initialState,
                }),
              )
            : targetDoc;
        return p.copyWith(
          loading: false,
          document: mergedDoc,
          initialState: mergedDoc != null
              ? const <String, Object?>{}
              : p.initialState,
          clearError: true,
        );
      });
      final sprite = doc?.findFirstSpriteSheet();
      if (sprite != null && sprite.assetPath.isNotEmpty) {
        unawaited(
          _loadAndDecodeSpriteAsset(
            repo: repo,
            pluginId: panel.pluginId,
            workspaceRoot: panel.workspaceRoot,
            assetPath: sprite.assetPath,
          ),
        );
      }
    } catch (_) {
      if (ref.mounted) {
        _replacePanel(
          panel.instanceKey,
          (p) => p.copyWith(loading: false, errorMessage: '加载扩展面板视图失败，请稍后重试。'),
        );
      }
    }
  }

  Future<void> _loadAndDecodeSpriteAsset({
    required PluginRepository repo,
    required String pluginId,
    required String workspaceRoot,
    required String assetPath,
  }) async {
    final cacheKey = '$pluginId::$assetPath';
    if (state.decodedImages.containsKey(cacheKey)) {
      return;
    }
    try {
      final asset = await repo.readPluginAssetChunk(
        pluginId: pluginId,
        workspaceRoot: workspaceRoot,
        assetPath: assetPath,
      );
      if (asset.bytes.isEmpty || !ref.mounted) {
        return;
      }
      final codec = await ui.instantiateImageCodec(asset.bytes);
      final frame = await codec.getNextFrame();
      codec.dispose();
      if (!ref.mounted) {
        frame.image.dispose();
        return;
      }
      final nextImages = Map<String, ui.Image>.from(state.decodedImages)
        ..[cacheKey] = frame.image;
      state = state.copyWith(
        decodedImages: Map<String, ui.Image>.unmodifiable(nextImages),
      );
    } catch (_) {}
  }

  Future<void> _syncBackgroundLiveActivity({required bool enabled}) async {
    if (!enabled) {
      final existing = state.activePluginLiveTaskId;
      if (existing != null) {
        await ref
            .read(mobileRuntimeServicesProvider)
            .liveActivity
            .end(existing);
      }
      if (ref.mounted) {
        state = state.copyWith(
          pluginLiveActivityActive: false,
          clearActiveLiveTaskId: true,
          clearFallbackLiveCapsule: true,
        );
      }
      return;
    }

    final wsState = ref.read(mobileWorkspaceProvider);
    final activeDeviceId = wsState.activeDeviceId;
    final candidate = _pickBackgroundSummaryCandidate(activeDeviceId);
    if (candidate == null) {
      return;
    }

    final liveSummary = buildLiveActivitySummary(
      daemonId: candidate.daemonId,
      pluginId: candidate.pluginId,
      windowKey: candidate.windowKey,
      fallbackTitle: candidate.title,
      fallbackSessionId: wsState.activeSessionId,
      summary: candidate.summary,
    );
    final livePort = ref.read(mobileRuntimeServicesProvider).liveActivity;
    final ok = await livePort.startOrUpdate(liveSummary);
    if (!ref.mounted) {
      return;
    }
    if (ok) {
      state = state.copyWith(
        pluginLiveActivityActive: true,
        activePluginLiveTaskId: liveSummary.taskId,
        clearFallbackLiveCapsule: true,
      );
    } else {
      state = state.copyWith(
        pluginLiveActivityActive: false,
        clearActiveLiveTaskId: true,
        fallbackLiveCapsuleSummary: candidate.summary,
        fallbackLiveCapsuleDaemonId: candidate.daemonId,
        fallbackLiveCapsuleTitle: liveSummary.title,
      );
    }
  }

  ({
    String daemonId,
    String pluginId,
    String windowKey,
    String title,
    PluginWindowSummaryModel summary,
  })?
  _pickBackgroundSummaryCandidate(String preferredDaemonId) {
    final orderedDevices = <String>[
      if (preferredDaemonId.isNotEmpty) preferredDaemonId,
      ...state.pluginsByDevice.keys.where((id) => id != preferredDaemonId),
    ];
    for (final daemonId in orderedDevices) {
      final overlays = state.activeOverlaysForDevice(daemonId);
      if (overlays.isEmpty) {
        continue;
      }
      final idx = state.activeOverlayIndexForDevice(daemonId);
      final ordered = <PluginWindowBlueprintModel>[
        overlays[idx],
        for (var i = 0; i < overlays.length; i++)
          if (i != idx) overlays[i],
      ];
      for (final bp in ordered) {
        if (!bp.liveCapsuleSync) {
          continue;
        }
        final key = '$daemonId::${bp.pluginId}::${bp.windowKey}';
        final summary =
            state.summariesByKey[key] ??
            state.overlayDocuments[key]?.windowSummary;
        if (summary != null) {
          return (
            daemonId: daemonId,
            pluginId: bp.pluginId,
            windowKey: bp.windowKey,
            title: bp.displayTitle,
            summary: summary,
          );
        }
      }
    }
    for (final entry in state.summariesByKey.entries) {
      final parts = entry.key.split('::');
      if (parts.length == 3) {
        return (
          daemonId: parts[0],
          pluginId: parts[1],
          windowKey: parts[2],
          title: entry.value.title.isNotEmpty ? entry.value.title : parts[1],
          summary: entry.value,
        );
      }
    }
    return null;
  }

  PluginWindowBlueprintModel? _findBlueprint({
    required String daemonId,
    required String pluginId,
    required String windowKey,
  }) {
    final plugins = pluginsForDevice(daemonId);
    for (final plugin in plugins) {
      if (plugin.pluginId != pluginId) {
        continue;
      }
      for (final bp in plugin.windows) {
        if (bp.windowKey == windowKey) {
          return bp;
        }
      }
      if (plugin.windows.isNotEmpty) {
        return plugin.windows.first;
      }
    }
    return null;
  }

  /// 返回指定远端设备 [daemonId] 已同步的插件描述列表（未同步时返回空不可变列表）。
  List<PluginDescriptorModel> pluginsForDevice(String daemonId) {
    return state.pluginsByDevice[daemonId] ?? const <PluginDescriptorModel>[];
  }

  String _findPluginDisplayName({
    required String daemonId,
    required String pluginId,
  }) {
    for (final plugin in pluginsForDevice(daemonId)) {
      if (plugin.pluginId == pluginId) {
        return plugin.displayName;
      }
    }
    return pluginId;
  }

  void _replacePanel(
    String instanceKey,
    OpenPluginPanelState Function(OpenPluginPanelState current) updater,
  ) {
    final next = state.openPanels
        .map((p) => p.instanceKey == instanceKey ? updater(p) : p)
        .toList(growable: false);
    state = state.copyWith(
      openPanels: List<OpenPluginPanelState>.unmodifiable(next),
    );
  }
}

/// 插件仓储解析工厂 Provider（默认从 `mobileWorkspaceProvider` 读取活跃统一通道仓储，可在测试覆写）。
final Provider<PluginRepository? Function(Ref ref)>
pluginRepositoryFactoryProvider = Provider<PluginRepository? Function(Ref ref)>(
  (_) =>
      (ref) => ref.read(mobileWorkspaceProvider.notifier).activePluginRepo,
);

/// 全局插件独立窗口与悬浮表面状态 Provider。
final NotifierProvider<PluginWindowsController, PluginWindowsState>
pluginWindowsProvider =
    NotifierProvider<PluginWindowsController, PluginWindowsState>(
      PluginWindowsController.new,
    );
