/// 移动端「用量」二级页独立 Riverpod 状态切片。
///
/// 依据 `design/0018` 与 `design/0056`：对接活跃电脑的 `UsageService`，
/// 当远端 Daemon 尚未升级时以温和降级态呈现。
library;

import 'dart:async';

import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:verdor_mobile/domain/workspace/mobile_domain_models.dart';
import 'package:verdor_mobile/features/workspace_state.dart';

/// 用量总览页面状态快照。
class MobileUsageState {
  /// 构造用量页面状态。
  const MobileUsageState({
    this.loading = false,
    this.overview = const UsageOverviewModel(),
    this.selectedDayIndex = -1,
  });

  /// 是否正在请求远端配额与消耗数据。
  final bool loading;

  /// 最新用量总览模型。
  final UsageOverviewModel overview;

  /// 7 日柱状图当前高亮索引（`-1` 默认指向最后一天「今日」）。
  final int selectedDayIndex;

  /// 生成局部更新副本。
  MobileUsageState copyWith({
    bool? loading,
    UsageOverviewModel? overview,
    int? selectedDayIndex,
  }) {
    return MobileUsageState(
      loading: loading ?? this.loading,
      overview: overview ?? this.overview,
      selectedDayIndex: selectedDayIndex ?? this.selectedDayIndex,
    );
  }
}

/// 用量总览控制器（Riverpod `Notifier`）。
///
/// 监听活跃设备切换与重连完成事件自动清空并重载，使用单调代次防止慢响应串台，
/// 远端 Daemon 尚未支持 `UsageService` 时交由仓储返回温和降级文案。
class MobileUsageNotifier extends Notifier<MobileUsageState> {
  int _loadGen = 0;
  String _boundDeviceId = '';
  bool _needsReloadOnConnect = false;

  @override
  MobileUsageState build() {
    _loadGen = 0;
    _needsReloadOnConnect = false;
    _boundDeviceId = ref.read(mobileWorkspaceProvider).activeDeviceId;
    ref.listen<(String, DeviceConnectionStatus)>(
      mobileWorkspaceProvider.select(
        (s) => (s.activeDeviceId, s.connectionStatus),
      ),
      (prev, next) {
        final (nextDeviceId, nextStatus) = next;
        final deviceChanged = nextDeviceId != _boundDeviceId;
        final disconnected =
            nextStatus == DeviceConnectionStatus.disconnected ||
            nextDeviceId.isEmpty;
        if (deviceChanged || disconnected) {
          _boundDeviceId = nextDeviceId;
          _loadGen++;
          state = const MobileUsageState();
          if (nextDeviceId.isNotEmpty &&
              nextStatus == DeviceConnectionStatus.connected) {
            _needsReloadOnConnect = false;
            unawaited(load());
          } else {
            _needsReloadOnConnect = nextDeviceId.isNotEmpty;
          }
        } else if (prev != null &&
            prev.$2 != DeviceConnectionStatus.connected &&
            nextStatus == DeviceConnectionStatus.connected &&
            nextDeviceId.isNotEmpty &&
            (_needsReloadOnConnect || state.overview.errorMessage != null)) {
          _needsReloadOnConnect = false;
          unawaited(load());
        }
      },
    );
    return const MobileUsageState();
  }

  // ==============================
  // 公开用量拉取与趋势高亮切换
  // ==============================

  /// 从当前已连接电脑拉取最新 7 日配额与消耗总览。
  Future<void> load({bool forceRefresh = false}) async {
    final myGen = ++_loadGen;
    final targetDeviceId = ref.read(mobileWorkspaceProvider).activeDeviceId;
    _boundDeviceId = targetDeviceId;
    final repo = ref.read(mobileWorkspaceProvider.notifier).activeUsageRepo;
    if (repo == null || targetDeviceId.isEmpty) {
      state = const MobileUsageState(
        overview: UsageOverviewModel(
          errorMessage: '请先在首页选择并连接一台在线电脑，再查看订阅配额与用量。',
        ),
      );
      return;
    }
    state = state.copyWith(loading: true);
    if (forceRefresh) {
      try {
        await repo.refreshQuota();
      } catch (_) {}
    }
    if (!ref.mounted ||
        myGen != _loadGen ||
        ref.read(mobileWorkspaceProvider).activeDeviceId != targetDeviceId) {
      return;
    }
    final overview = await repo.getUsageOverview();
    if (!ref.mounted ||
        myGen != _loadGen ||
        ref.read(mobileWorkspaceProvider).activeDeviceId != targetDeviceId) {
      return;
    }
    state = state.copyWith(
      loading: false,
      overview: overview,
      selectedDayIndex: overview.dailyTrend.isEmpty
          ? -1
          : overview.dailyTrend.length - 1,
    );
  }

  /// 切换 7 日趋势柱状图高亮日索引。
  void selectDay(int index) {
    state = state.copyWith(selectedDayIndex: index);
  }
}

/// 移动端「用量」二级页状态 Provider。
final mobileUsageProvider =
    NotifierProvider<MobileUsageNotifier, MobileUsageState>(
      MobileUsageNotifier.new,
    );
