/// 移动端仓储抽象层（仅向 `features/` 暴露强类型领域数据，屏蔽底层 Stub 细节）。
///
/// 依据 `design/0018`、`design/0083`、`design/0098`、`spec/0007` 与 `BUG 0195`：
/// 定义跨端统一的会话摘要 [SessionSummary]（含前景异步等待态静默收束、会话级未提交净差异追踪与四态语义书脊推导）
/// 与顶层仓储抽象契约。
library;

import 'package:verdor_mobile/core/gen/verdor/core/v1/background.pb.dart'
    as bgv1;
import 'package:verdor_mobile/core/gen/verdor/core/v1/session.pb.dart'
    as sessionv1;
import 'package:verdor_mobile/domain/approval/approval_models.dart';
import 'package:verdor_mobile/domain/sdui/sdui_models.dart';
import 'package:verdor_mobile/domain/session/subagent_models.dart';
import 'package:verdor_mobile/domain/timeline/timeline_models.dart';
import 'package:verdor_mobile/domain/workspace/mobile_domain_models.dart';
import 'package:verdor_mobile/transport/transport_contracts.dart';

/// 会话列表与落地页中的单条会话概要。
class SessionSummary {
  /// 构造会话概要。
  const SessionSummary({
    required this.sessionId,
    required this.projectName,
    required this.branchName,
    required this.deviceId,
    this.workspaceRoot = '',
    required this.title,
    required this.subtitle,
    required this.timeLabel,
    this.isRunning = false,
    this.isWaitingAsync = false,
    this.hasPendingApproval = false,
    this.waitingForDecision = false,
    this.pinned = false,
    this.latestSeq = 0,
    this.lastReadSeq = 0,
    this.archivedUnixMs = 0,
    this.agentKind = 'bamboo',
    this.modelId = '',
    this.projectId = '',
    this.undoCount = 0,
    this.redoCount = 0,
    this.controlMode = MobileSessionControlMode.userStandard,
    this.parentSessionId = '',
    this.spawnPurpose = '',
    this.activeSegmentId = 0,
    this.editDiffAdditions = 0,
    this.editDiffDeletions = 0,
    this.editDiffFiles = 0,
    this.editDiffUpdatedUnixMs = 0,
  });

  /// 会话唯一标识。
  final String sessionId;

  /// 所属项目名称（自由对话为空或「自由对话」）。
  final String projectName;

  /// 当前分支名。
  final String branchName;

  /// 所属远端设备标识。
  final String deviceId;

  /// 工作区根路径（供 Diff、文件列表与终端操作）。
  final String workspaceRoot;

  /// 会话标题。
  final String title;

  /// 简洁进度副标。
  final String subtitle;

  /// 时间或状态标签（如「执行中」「12 分钟前」「待审批」）。
  final String timeLabel;

  /// 是否正在后台生成或执行任务。
  final bool isRunning;

  /// 主对话是否已静候后台子代理或定时任务完成（`SESSION_FOREGROUND_PHASE_WAITING_ASYNC`，BUG 0195）。
  final bool isWaitingAsync;

  /// 是否存在待用户拍板的审批项。
  final bool hasPendingApproval;

  /// 服务端标记是否正等待用户决策。
  final bool waitingForDecision;

  /// 是否已在侧栏置顶。
  final bool pinned;

  /// 服务端最新事件序号。
  final int latestSeq;

  /// 用户已读事件序号（用于计算固定绿新完成书脊）。
  final int lastReadSeq;

  /// 归档时间戳（大于 `0` 表示已归档）。
  final int archivedUnixMs;

  /// 智能体徽标类型（`claude` / `codex` / `bamboo` / `pi`）。
  final String agentKind;

  /// 当前会话绑定的模型标识。
  final String modelId;

  /// 关联虚拟项目标识（供插件写操作审批等项目级查询关联）。
  final String projectId;

  /// 当前可执行的对话/文件回退步数。
  final int undoCount;

  /// 当前可恢复回退（`/redo`）的步数。
  final int redoCount;

  /// 当前会话控制权归属模式（`design/0044`）。
  final MobileSessionControlMode controlMode;

  /// 若为派生 `SubSession`，记录其父会话标识。
  final String parentSessionId;

  /// 若为派生 `SubSession`，记录其派生任务目的。
  final String spawnPurpose;

  /// 当前活跃跨渠道运行段序号（供 `SendSessionCommandRequest.expected_segment_id` CAS 校验）。
  final int activeSegmentId;

  /// 本会话在 Git 工作区中尚未提交的净新增行数（`design/0098`）。
  final int editDiffAdditions;

  /// 本会话在 Git 工作区中尚未提交的净删除行数（`design/0098`）。
  final int editDiffDeletions;

  /// 本会话当前仍有未提交差异的活跃文件数（含纯二进制变更，`design/0098`）。
  final int editDiffFiles;

  /// 最近一次会话编辑差异校验或核销归零的 Unix 毫秒时间戳（`design/0098`）。
  ///
  /// 核销归零后仍保留非零时间戳，供通知流与列表快照跨流单调合并以防止旧包回退复活。
  final int editDiffUpdatedUnixMs;

  /// 是否处于归档态。
  bool get isArchived => archivedUnixMs > 0;

  /// 是否存在未读新完成结果。
  bool get hasUnreadCompletion =>
      !isRunning &&
      !hasPendingApproval &&
      !waitingForDecision &&
      latestSeq > lastReadSeq &&
      lastReadSeq > 0;

  /// 计算左侧 `2.5px` 语义书脊分类（优先级：待处理 > 运行中 > 新完成 > 空闲）。
  SessionSpineKind get spineKind {
    if (hasPendingApproval || waitingForDecision) {
      return SessionSpineKind.actionRequired;
    }
    if (isRunning) {
      return SessionSpineKind.running;
    }
    if (hasUnreadCompletion) {
      return SessionSpineKind.newlyCompleted;
    }
    return SessionSpineKind.idle;
  }

  /// 生成局部更新后的会话概要副本。
  SessionSummary copyWith({
    String? title,
    String? subtitle,
    String? timeLabel,
    bool? isRunning,
    bool? isWaitingAsync,
    bool? hasPendingApproval,
    bool? waitingForDecision,
    bool? pinned,
    int? latestSeq,
    int? lastReadSeq,
    int? archivedUnixMs,
    String? agentKind,
    String? modelId,
    String? projectId,
    int? undoCount,
    int? redoCount,
    MobileSessionControlMode? controlMode,
    String? parentSessionId,
    String? spawnPurpose,
    int? activeSegmentId,
    int? editDiffAdditions,
    int? editDiffDeletions,
    int? editDiffFiles,
    int? editDiffUpdatedUnixMs,
  }) {
    return SessionSummary(
      sessionId: sessionId,
      projectName: projectName,
      branchName: branchName,
      deviceId: deviceId,
      workspaceRoot: workspaceRoot,
      title: title ?? this.title,
      subtitle: subtitle ?? this.subtitle,
      timeLabel: timeLabel ?? this.timeLabel,
      isRunning: isRunning ?? this.isRunning,
      isWaitingAsync: isWaitingAsync ?? this.isWaitingAsync,
      hasPendingApproval: hasPendingApproval ?? this.hasPendingApproval,
      waitingForDecision: waitingForDecision ?? this.waitingForDecision,
      pinned: pinned ?? this.pinned,
      latestSeq: latestSeq ?? this.latestSeq,
      lastReadSeq: lastReadSeq ?? this.lastReadSeq,
      archivedUnixMs: archivedUnixMs ?? this.archivedUnixMs,
      agentKind: agentKind ?? this.agentKind,
      modelId: modelId ?? this.modelId,
      projectId: projectId ?? this.projectId,
      undoCount: undoCount ?? this.undoCount,
      redoCount: redoCount ?? this.redoCount,
      controlMode: controlMode ?? this.controlMode,
      parentSessionId: parentSessionId ?? this.parentSessionId,
      spawnPurpose: spawnPurpose ?? this.spawnPurpose,
      activeSegmentId: activeSegmentId ?? this.activeSegmentId,
      editDiffAdditions: editDiffAdditions ?? this.editDiffAdditions,
      editDiffDeletions: editDiffDeletions ?? this.editDiffDeletions,
      editDiffFiles: editDiffFiles ?? this.editDiffFiles,
      editDiffUpdatedUnixMs:
          editDiffUpdatedUnixMs ?? this.editDiffUpdatedUnixMs,
    );
  }

  /// 按 `editDiffUpdatedUnixMs` 单调防乱序规则在会话列表中原地更新指定会话的编辑差异汇总（`design/0098`）。
  ///
  /// 若目标会话不存在、来包时间戳严格旧于已缓存值（`updatedUnixMs > 0 && updatedUnixMs < cur.editDiffUpdatedUnixMs`），
  /// 或四元组与当前值完全一致，则直接返回原列表引用 [sessions] 以跳过无效拷贝与状态重建。
  static List<SessionSummary> patchEditDiffInList(
    List<SessionSummary> sessions,
    String sessionId, {
    required int additions,
    required int deletions,
    required int files,
    required int updatedUnixMs,
  }) {
    if (sessionId.isEmpty || sessions.isEmpty) {
      return sessions;
    }
    final idx = sessions.indexWhere((s) => s.sessionId == sessionId);
    if (idx < 0) {
      return sessions;
    }
    final cur = sessions[idx];
    if (updatedUnixMs > 0 && updatedUnixMs < cur.editDiffUpdatedUnixMs) {
      return sessions;
    }
    if (cur.editDiffAdditions == additions &&
        cur.editDiffDeletions == deletions &&
        cur.editDiffFiles == files &&
        cur.editDiffUpdatedUnixMs == updatedUnixMs) {
      return sessions;
    }
    final next = List<SessionSummary>.of(sessions, growable: false);
    next[idx] = cur.copyWith(
      editDiffAdditions: additions,
      editDiffDeletions: deletions,
      editDiffFiles: files,
      editDiffUpdatedUnixMs: updatedUnixMs,
    );
    return next;
  }

  /// 在列表刷新回包时按 `editDiffUpdatedUnixMs` 单调保留更新的编辑差异状态（`design/0098`）。
  ///
  /// 防止在途旧 `ListSessions` 响应覆盖已被 `edit_diff_changed` 实时更新或核销归零的会话差异。
  static List<SessionSummary> mergeEditDiffMonotonic(
    List<SessionSummary> current,
    List<SessionSummary> incoming,
  ) {
    if (current.isEmpty || incoming.isEmpty) {
      return incoming;
    }
    final prevById = <String, SessionSummary>{
      for (final s in current)
        if (s.editDiffUpdatedUnixMs > 0) s.sessionId: s,
    };
    if (prevById.isEmpty) {
      return incoming;
    }
    var changed = false;
    final merged = incoming
        .map((item) {
          final prev = prevById[item.sessionId];
          if (prev == null ||
              prev.editDiffUpdatedUnixMs <= item.editDiffUpdatedUnixMs) {
            return item;
          }
          changed = true;
          return item.copyWith(
            editDiffAdditions: prev.editDiffAdditions,
            editDiffDeletions: prev.editDiffDeletions,
            editDiffFiles: prev.editDiffFiles,
            editDiffUpdatedUnixMs: prev.editDiffUpdatedUnixMs,
          );
        })
        .toList(growable: false);
    return changed ? merged : incoming;
  }
}

/// 节点与会话只读/交互仓储接口。
abstract interface class MobileWorkspaceRepository {
  /// 获取已配对设备档案列表。
  List<EndpointProfile> listDevices();

  /// 获取当前设备下的会话摘要列表。
  List<SessionSummary> listSessions();

  /// 获取跨设备待决审批队列。
  List<PendingApproval> listApprovals();

  /// 获取指定会话的初始时间线节点。
  List<TimelineItem> getInitialTimeline(String sessionId);

  /// 获取当前工作区的变更 Diff 列表。
  List<DiffFileModel> listChangedFiles();
}

/// 会话级快捷终端指令抽象仓储接口（`design/0104`）。
abstract interface class QuickShellSessionRepository {
  /// 在指定会话中通过 `SendSessionCommand(RunQuickShellCommand)` 启动单命令 PTY。
  Future<sessionv1.SendSessionCommandResponse> runQuickShell({
    required String sessionId,
    required String clientCmdId,
    required String command,
    String workingDir = '',
    String workspaceRoot = '',
    String shellHint = '',
    bgv1.QuickShellSource source =
        bgv1.QuickShellSource.QUICK_SHELL_SOURCE_MOBILE,
    bool autoContinueAi = true,
    int cols = 100,
    int rows = 24,
    String modelProvider = '',
    String modelId = '',
    int expectedSegmentId = 0,
  });

  /// 将已结束或运行中的快捷终端任务通过 `ContinueQuickShellCommand` 接续交由助手分析。
  Future<sessionv1.SendSessionCommandResponse> continueQuickShell({
    required String sessionId,
    required String clientCmdId,
    required String taskId,
    String userNote = '',
    bool detachIfRunning = false,
    String modelProvider = '',
    String modelId = '',
    int expectedSegmentId = 0,
  });
}

/// 后台快捷终端任务与清洗日志溯源抽象仓储接口（`design/0104`）。
abstract interface class QuickShellBackgroundRepository {
  /// 通过 `BackgroundService.RunQuickShell` 直接运行单命令 PTY（代码块一键运行与工作区留痕）。
  Future<bgv1.BackgroundTaskSummary> runQuickShell({
    String sessionId = '',
    required String workspaceRoot,
    String workingDir = '',
    required String command,
    String shellHint = '',
    bgv1.QuickShellSource source =
        bgv1.QuickShellSource.QUICK_SHELL_SOURCE_MOBILE,
    String sourceMessageId = '',
    int sourceBlockIndex = 0,
    int cols = 100,
    int rows = 24,
  });

  /// 按行区间、尾部行数或关键字检索快捷终端清洗后的纯文本日志。
  Future<QuickShellTranscriptSnapshot> getQuickShellTranscript({
    required String taskId,
    int startLine = 0,
    int endLine = 0,
    int tailLines = 0,
    String grep = '',
    int contextLines = 0,
    int maxBytes = 0,
  });

  /// 停止指定快捷终端后台任务。
  Future<bool> stopQuickShellTask({required String taskId, bool force = false});
}
