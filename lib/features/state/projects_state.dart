/// 移动端「项目」二级页独立 Riverpod 状态切片（含按需懒加载详情）。
///
/// 依据 `design/0018` 与 `design/0076`：对接 `ProjectService.ListRegisteredRepos`，
/// 展开单卡时按需并发调用 `InspectRegisteredRepo` 与 `WorkspaceService.ListWorktrees`。
library;

import 'dart:async';

import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:verdor_mobile/domain/workspace/mobile_domain_models.dart';
import 'package:verdor_mobile/features/workspace_state.dart';

/// 项目列表与懒加载详情状态快照。
class MobileProjectsState {
  /// 构造项目页面状态。
  const MobileProjectsState({
    this.loading = false,
    this.projects = const <ProjectDetailModel>[],
    this.expandedRepoId = '',
    this.errorMessage,
  });

  /// 是否正在拉取项目清单。
  final bool loading;

  /// 已登记项目详情列表。
  final List<ProjectDetailModel> projects;

  /// 当前展开的仓库 ID。
  final String expandedRepoId;

  /// 可选错误提示。
  final String? errorMessage;

  /// 生成局部更新副本。
  MobileProjectsState copyWith({
    bool? loading,
    List<ProjectDetailModel>? projects,
    String? expandedRepoId,
    String? errorMessage,
    bool clearError = false,
  }) {
    return MobileProjectsState(
      loading: loading ?? this.loading,
      projects: projects ?? this.projects,
      expandedRepoId: expandedRepoId ?? this.expandedRepoId,
      errorMessage: clearError ? null : (errorMessage ?? this.errorMessage),
    );
  }
}

/// 项目页面状态控制器（Riverpod `Notifier`）。
///
/// 监听活跃设备切换与重连完成事件自动清空旧机数据并重拉，通过单调请求代次屏蔽
/// 慢回包覆盖新机状态，并支持卡片展开时按需懒加载规则文件与 Worktree 数量。
class MobileProjectsNotifier extends Notifier<MobileProjectsState> {
  int _loadGen = 0;
  String _boundDeviceId = '';
  bool _needsReloadOnConnect = false;

  @override
  MobileProjectsState build() {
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
          state = const MobileProjectsState();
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
            (_needsReloadOnConnect || state.errorMessage != null)) {
          _needsReloadOnConnect = false;
          unawaited(load());
        }
      },
    );
    return const MobileProjectsState();
  }

  /// 从当前已连接电脑拉取已登记项目库清单。
  Future<void> load() async {
    final myGen = ++_loadGen;
    final wsState = ref.read(mobileWorkspaceProvider);
    final targetDeviceId = wsState.activeDeviceId;
    _boundDeviceId = targetDeviceId;
    final wsNotifier = ref.read(mobileWorkspaceProvider.notifier);
    final nodeRepo = wsNotifier.activeNodeRepo;
    final deviceName = wsState.activeDevice?.displayName ?? '当前电脑';
    if (nodeRepo == null || targetDeviceId.isEmpty) {
      state = const MobileProjectsState(
        errorMessage: '请先选择并连接一台在线电脑，再浏览其已登记项目。',
      );
      return;
    }

    state = state.copyWith(loading: true, clearError: true);
    try {
      final repos = await nodeRepo.listRegisteredRepos();
      if (!ref.mounted ||
          myGen != _loadGen ||
          ref.read(mobileWorkspaceProvider).activeDeviceId != targetDeviceId) {
        return;
      }
      final mapped = repos
          .map((r) {
            final gm = r.hasGitMeta() ? r.gitMeta : null;
            final slug =
                (gm != null &&
                    gm.remoteOwner.isNotEmpty &&
                    gm.remoteRepo.isNotEmpty)
                ? '${gm.remoteOwner}/${gm.remoteRepo}'
                : '';
            return ProjectDetailModel(
              repoId: r.repoId,
              displayName: r.displayName.isNotEmpty
                  ? r.displayName
                  : r.originRootPath.split('/').last,
              originRootPath: r.originRootPath,
              machineName: deviceName,
              branchName: (gm != null && gm.currentBranch.isNotEmpty)
                  ? gm.currentBranch
                  : 'main',
              tags: r.tags.toList(growable: false),
              isGitRepo: gm?.isGitRepo ?? false,
              isGitHub: gm?.hostKind.toLowerCase() == 'github',
              remoteSlug: slug,
            );
          })
          .toList(growable: false);
      state = state.copyWith(
        loading: false,
        projects: mapped,
        expandedRepoId: mapped.isNotEmpty ? mapped.first.repoId : '',
      );
      if (mapped.isNotEmpty) {
        await _ensureDetailsLoaded(
          mapped.first,
          expectedGen: myGen,
          expectedDeviceId: targetDeviceId,
        );
      }
    } catch (e) {
      if (ref.mounted &&
          myGen == _loadGen &&
          ref.read(mobileWorkspaceProvider).activeDeviceId == targetDeviceId) {
        state = state.copyWith(loading: false, errorMessage: '读取项目库失败：$e');
      }
    }
  }

  /// 展开或收起指定项目卡片，首次展开时按需懒加载规则文件与 Worktree 数。
  Future<void> toggleExpand(String repoId) async {
    if (state.expandedRepoId == repoId) {
      state = state.copyWith(expandedRepoId: '');
      return;
    }
    final myGen = _loadGen;
    final targetDeviceId = ref.read(mobileWorkspaceProvider).activeDeviceId;
    state = state.copyWith(expandedRepoId: repoId);
    for (final p in state.projects) {
      if (p.repoId == repoId) {
        await _ensureDetailsLoaded(
          p,
          expectedGen: myGen,
          expectedDeviceId: targetDeviceId,
        );
        break;
      }
    }
  }

  // ==============================
  // 私有单卡详情懒加载辅助
  // ==============================

  Future<void> _ensureDetailsLoaded(
    ProjectDetailModel target, {
    required int expectedGen,
    required String expectedDeviceId,
  }) async {
    if (target.detailsLoaded) {
      return;
    }
    final wsNotifier = ref.read(mobileWorkspaceProvider.notifier);
    final nodeRepo = wsNotifier.activeNodeRepo;
    final wsRepo = wsNotifier.activeWorkspaceRepo;
    if (nodeRepo == null) {
      return;
    }

    var ruleFiles = const <String>[];
    var skillNames = const <String>[];
    int? worktreeCount;

    try {
      final inspected = await nodeRepo.inspectRegisteredRepo(target.repoId);
      ruleFiles = inspected.ruleFiles
          .map((f) => f.name)
          .toList(growable: false);
      skillNames = inspected.projectSkills.toList(growable: false);
    } catch (_) {}

    if (!ref.mounted ||
        expectedGen != _loadGen ||
        ref.read(mobileWorkspaceProvider).activeDeviceId != expectedDeviceId) {
      return;
    }

    if (wsRepo != null && target.originRootPath.isNotEmpty) {
      try {
        final wts = await wsRepo.listWorktrees(target.originRootPath);
        worktreeCount = wts.length;
      } catch (_) {}
    }

    if (!ref.mounted ||
        expectedGen != _loadGen ||
        ref.read(mobileWorkspaceProvider).activeDeviceId != expectedDeviceId) {
      return;
    }
    state = state.copyWith(
      projects: state.projects
          .map(
            (p) => p.repoId == target.repoId
                ? p.copyWith(
                    worktreeCount: worktreeCount,
                    ruleFiles: ruleFiles,
                    skillNames: skillNames,
                    detailsLoaded: true,
                  )
                : p,
          )
          .toList(growable: false),
    );
  }
}

/// 移动端「项目」二级页状态 Provider。
final mobileProjectsProvider =
    NotifierProvider<MobileProjectsNotifier, MobileProjectsState>(
      MobileProjectsNotifier.new,
    );
