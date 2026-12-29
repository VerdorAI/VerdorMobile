/// 插件宿主写操作审批领域模型与状态收敛器（纯 Dart，零 Flutter 依赖）。
///
/// 依据 `design/0096`、`spec/0005` 与 `spec/0007`：精确映射 `plugin.proto`
/// `PluginActionApprovalInfo` 与 `notice.proto` `PluginActionApprovalNotice`，
/// 支持 `preview_diff` 代码差异审阅、过期判定、多端先决收敛与按会话过滤。
library;

/// 插件宿主写操作审批的生命周期五态。
enum PluginApprovalLifecycle {
  /// 等待用户批准或拒绝。
  pending,

  /// 已批准执行。
  approved,

  /// 已拒绝执行。
  denied,

  /// 超过有效期未处理已自动过期。
  expired,

  /// 已被插件侧或宿主撤销。
  revoked,
}

/// 单条插件宿主写操作审批模型（精确对应 `PluginActionApprovalInfo`）。
final class PendingPluginApproval {
  /// 构造插件写操作审批模型。
  const PendingPluginApproval({
    required this.approvalId,
    required this.pluginId,
    required this.pluginDisplayName,
    required this.actionKind,
    required this.targetSummary,
    this.previewDiff = '',
    this.contentSha256 = '',
    this.reason = '',
    this.projectId = '',
    this.sessionId = '',
    this.mountId = '',
    this.lifecycle = PluginApprovalLifecycle.pending,
    this.createdAtMs = 0,
    this.expiresAtMs = 0,
    this.resolvedAtMs = 0,
  });

  /// 审批请求唯一标识。
  final String approvalId;

  /// 请求执行写操作的插件 ID。
  final String pluginId;

  /// 插件面向用户的展示名称。
  final String pluginDisplayName;

  /// 宿主写操作类型码（如 `workspace_edit`、`git_stage`、`git_commit`、`git_worktree_create`、`session_deliver`）。
  final String actionKind;

  /// 受影响目标文件或仓库的人类可读摘要。
  final String targetSummary;

  /// 可选 Unified Diff 预览文本（可能为空串）。
  final String previewDiff;

  /// 待写入内容的十六进制 SHA-256 摘要。
  final String contentSha256;

  /// 插件提供的变更原因说明或拒绝理由。
  final String reason;

  /// 关联虚拟项目 ID。
  final String projectId;

  /// 关联会话 ID（为空时表示项目级全局插件动作）。
  final String sessionId;

  /// 关联仓库挂载 ID。
  final String mountId;

  /// 当前审批生命周期状态。
  final PluginApprovalLifecycle lifecycle;

  /// 创建时间（Unix 毫秒）。
  final int createdAtMs;

  /// 过期截止时间（Unix 毫秒，`0` 表示无显式过期上限）。
  final int expiresAtMs;

  /// 终态结算时间（Unix 毫秒）。
  final int resolvedAtMs;

  /// 遵循 `spec/0007` 的自然中文动作分类名称（零工程黑话）。
  String get actionKindLabel {
    return switch (actionKind.trim()) {
      'workspace_edit' => '修改工作区文件',
      'git_stage' => '暂存代码改动',
      'git_commit' => '创建代码提交',
      'git_worktree_create' => '新建分支工作树',
      'session_deliver' => '向对话投递消息',
      _ => '执行扩展写操作',
    };
  }

  /// 是否附带可展开审阅的 Unified Diff 内容。
  bool get hasPreviewDiff => previewDiff.trim().isNotEmpty;

  /// 在给定当前时间 [nowMs] 下是否仍处于可拍板的待决状态。
  bool isActionableAt({int? nowMs}) {
    if (lifecycle != PluginApprovalLifecycle.pending) {
      return false;
    }
    if (expiresAtMs > 0) {
      final ts = nowMs ?? DateTime.now().millisecondsSinceEpoch;
      if (ts >= expiresAtMs) {
        return false;
      }
    }
    return true;
  }

  /// 生成局部状态更新后的副本。
  PendingPluginApproval copyWith({
    PluginApprovalLifecycle? lifecycle,
    String? reason,
    int? resolvedAtMs,
  }) {
    return PendingPluginApproval(
      approvalId: approvalId,
      pluginId: pluginId,
      pluginDisplayName: pluginDisplayName,
      actionKind: actionKind,
      targetSummary: targetSummary,
      previewDiff: previewDiff,
      contentSha256: contentSha256,
      reason: reason ?? this.reason,
      projectId: projectId,
      sessionId: sessionId,
      mountId: mountId,
      lifecycle: lifecycle ?? this.lifecycle,
      createdAtMs: createdAtMs,
      expiresAtMs: expiresAtMs,
      resolvedAtMs: resolvedAtMs ?? this.resolvedAtMs,
    );
  }
}

/// 插件写操作审批列表归并协调器。
abstract final class PluginApprovalCoordinator {
  /// 将新增或状态更新的 [incoming] 按 `approvalId` 幂等合并入 [current]。
  static List<PendingPluginApproval> upsert(
    List<PendingPluginApproval> current,
    PendingPluginApproval incoming,
  ) {
    final idx = current.indexWhere((e) => e.approvalId == incoming.approvalId);
    if (idx < 0) {
      return List<PendingPluginApproval>.unmodifiable(<PendingPluginApproval>[
        incoming,
        ...current,
      ]);
    }
    final next = List<PendingPluginApproval>.from(current);
    next[idx] = incoming;
    return List<PendingPluginApproval>.unmodifiable(next);
  }

  /// 将对账拉取的待决清单 [pendingFromServer] 与本地缓存合并（保留其他终态回执并同步服务端待决集）。
  static List<PendingPluginApproval> reconcilePending(
    List<PendingPluginApproval> current,
    Iterable<PendingPluginApproval> pendingFromServer,
  ) {
    final byId = <String, PendingPluginApproval>{};
    for (final s in pendingFromServer) {
      byId[s.approvalId] = s;
    }
    for (final local in current) {
      if (byId.containsKey(local.approvalId)) {
        continue;
      }
      if (local.lifecycle != PluginApprovalLifecycle.pending) {
        byId[local.approvalId] = local;
      }
    }
    final sorted = byId.values.toList()
      ..sort((a, b) => b.createdAtMs.compareTo(a.createdAtMs));
    return List<PendingPluginApproval>.unmodifiable(sorted);
  }

  /// 过滤归属当前 [sessionId]（或无绑定会话但归属当前 [projectId]）的待拍板插件审批项。
  static List<PendingPluginApproval> pendingForSession(
    List<PendingPluginApproval> all, {
    required String sessionId,
    String projectId = '',
    int? nowMs,
  }) {
    return all
        .where((item) {
          if (!item.isActionableAt(nowMs: nowMs)) {
            return false;
          }
          if (item.sessionId.isNotEmpty) {
            return item.sessionId == sessionId;
          }
          if (projectId.isNotEmpty && item.projectId.isNotEmpty) {
            return item.projectId == projectId;
          }
          return true;
        })
        .toList(growable: false);
  }
}
