/// 会话回合检查点清单、外部未提交漂移提示与单文件 Unified Diff 领域模型（纯 Dart）。
///
/// 依据 `design/0040`、`design/0043` 与 `design/0096`：
/// - 精确对齐 `ListTurnCheckpoints(include_file_list: true)` 与
///   `GetTurnCheckpointDiff(session_id, turn_id, mount_key, relative_path)` 两阶段协议；
/// - 保留 `mountKey` 以正确区分多挂载虚拟项目中的同名相对路径文件，同时暴露外部手改漂移
///   与超大跳过文件风险提示。
library;

/// 单个检查点内受影响的文件变更统计条目（映射 `CheckpointFileChange`）。
final class CheckpointFileChangeItem {
  /// 构造检查点文件变更项。
  const CheckpointFileChangeItem({
    required this.mountKey,
    required this.mountAlias,
    required this.path,
    this.oldPath = '',
    this.status = 'M',
    this.additions = 0,
    this.deletions = 0,
    this.isBinary = false,
  });

  /// 挂载仓唯一键（单仓为 `'primary'`，多挂载虚拟项目为对应 `mount_id` / `mount_key`）。
  final String mountKey;

  /// 面向用户展示的挂载仓库名。
  final String mountAlias;

  /// 仓库内文件相对路径。
  final String path;

  /// 重命名场景下的旧路径。
  final String oldPath;

  /// Git 变更状态短码（`'M'` / `'A'` / `'D'` / `'R'`）。
  final String status;

  /// 新增行数。
  final int additions;

  /// 删除行数。
  final int deletions;

  /// 是否为二进制文件。
  final bool isBinary;

  /// 带可选挂载前缀的可读文件标签（多挂载同名文件不混淆）。
  String get displayPath =>
      (mountAlias.trim().isNotEmpty && mountAlias != 'primary')
          ? '${mountAlias.trim()}/$path'
          : path;
}

/// 单个对话回合检查点摘要（映射 `TurnCheckpointSummary`）。
final class TurnCheckpointItem {
  /// 构造单轮检查点摘要。
  const TurnCheckpointItem({
    required this.turnId,
    required this.turnSeq,
    this.createdUnixMs = 0,
    this.canRollbackConversation = true,
    this.canRollbackFiles = false,
    this.cumulativeFilesChanged = 0,
    this.cumulativeAdditions = 0,
    this.cumulativeDeletions = 0,
    this.files = const <CheckpointFileChangeItem>[],
    this.skippedLargeFiles = const <String>[],
  });

  /// 目标回合 ID。
  final String turnId;

  /// 目标回合序号。
  final int turnSeq;

  /// 检查点创建时间戳（Unix 毫秒）。
  final int createdUnixMs;

  /// 当前引擎是否支持回退该轮对话消息。
  final bool canRollbackConversation;

  /// 宿主快照是否支持回退该轮工作区文件。
  final bool canRollbackFiles;

  /// 回退至该检查点累计影响的变更文件数。
  final int cumulativeFilesChanged;

  /// 累计新增行数。
  final int cumulativeAdditions;

  /// 累计删除行数。
  final int cumulativeDeletions;

  /// 具体受影响的文件清单。
  final List<CheckpointFileChangeItem> files;

  /// 因超出快照体积阈值被跳过的大文件列表。
  final List<String> skippedLargeFiles;
}

/// 会话全量检查点与外部漂移风险快照（映射 `ListTurnCheckpointsResponse`）。
final class SessionCheckpointsSnapshot {
  /// 构造会话检查点列表快照。
  const SessionCheckpointsSnapshot({
    this.checkpoints = const <TurnCheckpointItem>[],
    this.hasExternalUncommittedDrift = false,
    this.externalDriftFiles = const <String>[],
  });

  /// 按回合排序的检查点清单。
  final List<TurnCheckpointItem> checkpoints;

  /// 工作区是否存在 AI 回合之外的人工未提交手改漂移。
  final bool hasExternalUncommittedDrift;

  /// 检测到外部手改漂移的文件路径列表。
  final List<String> externalDriftFiles;
}

/// 检查点内单个文件的按需 Unified Diff 预览（映射 `GetTurnCheckpointDiffResponse`）。
final class CheckpointFileDiffPreview {
  /// 构造检查点单文件 Diff 预览。
  const CheckpointFileDiffPreview({
    required this.turnId,
    required this.mountKey,
    required this.relativePath,
    required this.unifiedDiff,
    this.truncated = false,
    this.isBinary = false,
  });

  /// 所属回合 ID。
  final String turnId;

  /// 所属挂载仓键。
  final String mountKey;

  /// 仓库内相对路径。
  final String relativePath;

  /// Unified Diff 文本正文。
  final String unifiedDiff;

  /// 是否因超出 `maxBytes` 被截断。
  final bool truncated;

  /// 是否为二进制文件。
  final bool isBinary;
}
