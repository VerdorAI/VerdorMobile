/// 基于 `verdor.core.v1` 生成 Stub 的真实 gRPC 仓储层实现。
///
/// 依据 `design/0018`：无论底层是直连 TLS 还是 Hub 零知识 E2EE 隧道，
/// 均经由同一条 `ClientChannel` 调用标准 gRPC 接口，业务层零协议分叉。
library;

import 'dart:async';
import 'dart:convert';

import 'package:fixnum/fixnum.dart';
import 'package:grpc/service_api.dart' as grpc_api;
import 'package:verdor_mobile/core/errors/verdor_error.dart';
import 'package:verdor_mobile/core/gen/verdor/core/v1/background.pbgrpc.dart'
    as bgv1;
import 'package:verdor_mobile/core/gen/verdor/core/v1/common.pbenum.dart'
    as commonv1;
import 'package:verdor_mobile/core/gen/verdor/core/v1/node.pbgrpc.dart'
    as nodev1;
import 'package:verdor_mobile/core/gen/verdor/core/v1/notice.pbgrpc.dart'
    as noticev1;
import 'package:verdor_mobile/core/gen/verdor/core/v1/project.pbgrpc.dart'
    as projv1;
import 'package:verdor_mobile/core/gen/verdor/core/v1/session.pbgrpc.dart'
    as sessionv1;
import 'package:verdor_mobile/core/gen/verdor/core/v1/workspace.pbgrpc.dart'
    as wsv1;
import 'package:verdor_mobile/data/mobile_repositories.dart';
import 'package:verdor_mobile/domain/approval/approval_models.dart';
import 'package:verdor_mobile/domain/sdui/sdui_models.dart';
import 'package:verdor_mobile/domain/timeline/timeline_models.dart';

/// 节点握手、引擎发现与授权项目列举仓储。
class GrpcNodeRepository {
  /// 使用统一 gRPC 通道构造节点仓储。
  GrpcNodeRepository(grpc_api.ClientChannel channel)
    : _node = nodev1.NodeServiceClient(channel),
      _project = projv1.ProjectServiceClient(channel);

  final nodev1.NodeServiceClient _node;
  final projv1.ProjectServiceClient _project;

  /// 执行客户端握手，获取 Daemon 标识、版本与能力集。
  Future<nodev1.HandshakeResponse> handshake({
    required String clientId,
    String clientVersion = '0.1.0',
  }) {
    return _node.handshake(
      nodev1.HandshakeRequest(
        clientKind: 'mobile',
        clientId: clientId,
        clientVersion: clientVersion,
        protocolVersion: 1,
      ),
    );
  }

  /// 列举远端电脑上已登记的项目列表。
  Future<List<projv1.ProjectSummary>> listProjects() async {
    final resp = await _project.listProjects(projv1.ListProjectsRequest());
    return resp.projects;
  }
}

/// 会话快照水合、创建、增量流监听、发送消息、审批裁决与三模态回退仓储。
class GrpcSessionRepository {
  /// 使用统一 gRPC 通道构造会话仓储。
  GrpcSessionRepository(grpc_api.ClientChannel channel)
    : _session = sessionv1.SessionServiceClient(channel);

  final sessionv1.SessionServiceClient _session;

  /// 拉取当前设备下全部会话摘要并映射为领域 [SessionSummary]。
  Future<List<SessionSummary>> listSessions({required String deviceId}) async {
    final resp = await _session.listSessions(sessionv1.ListSessionsRequest());
    return resp.sessions
        .map((s) => mapSessionSummary(s, deviceId: deviceId))
        .toList(growable: false);
  }

  /// 在远端电脑新建一条对话并返回映射后的 [SessionSummary]。
  Future<SessionSummary> createSession({
    required String deviceId,
    required String workspaceRoot,
    String title = '',
    String projectId = '',
  }) async {
    final resp = await _session.createSession(
      sessionv1.CreateSessionRequest(
        workspaceRoot: workspaceRoot,
        title: title,
        projectId: projectId,
      ),
    );
    return mapSessionSummary(resp.session, deviceId: deviceId);
  }

  /// 将 Protobuf [sessionv1.SessionSummary] 映射为移动端领域摘要模型。
  static SessionSummary mapSessionSummary(
    sessionv1.SessionSummary s, {
    required String deviceId,
    bool hasPendingApproval = false,
  }) {
    final isRunning = s.turnStatus == commonv1.TurnStatus.TURN_STATUS_RUNNING;
    final projectName = s.projectId.isNotEmpty
        ? s.projectId
        : _basename(s.workspaceRoot);
    final root = s.workspaceRoot.isNotEmpty
        ? s.workspaceRoot
        : s.effectiveCwd;
    return SessionSummary(
      sessionId: s.sessionId,
      projectName: projectName.isNotEmpty ? projectName : '默认工作区',
      branchName: s.worktreeBranch.isNotEmpty ? s.worktreeBranch : 'main',
      deviceId: deviceId,
      workspaceRoot: root,
      title: s.title.isNotEmpty ? s.title : '新对话',
      subtitle: s.modelId.isNotEmpty ? s.modelId : root,
      timeLabel: isRunning
          ? '进行中'
          : (hasPendingApproval ? '待审批' : _formatUnixMs(s.updatedUnixMs.toInt())),
      isRunning: isRunning,
      hasPendingApproval: hasPendingApproval,
    );
  }

  /// 获取全量会话快照，并归并为单调有序的领域时间线与待决审批。
  Future<
    ({
      int latestSeq,
      String workspaceRoot,
      List<TimelineItem> timeline,
      List<PendingApproval> approvals,
    })
  >
  getSessionSnapshot({
    required String sessionId,
    required String deviceName,
    String projectName = '',
  }) async {
    final resp = await _session.getSessionSnapshot(
      sessionv1.GetSessionSnapshotRequest(
        sessionId: sessionId,
        recentMessageLimit: 60,
        recentEventLimit: 120,
      ),
    );

    final items = <TimelineItem>[];
    for (final msg in resp.messages) {
      final seq = msg.seq.toInt();
      final textBuf = StringBuffer();
      final traceSteps = <String>[];
      for (final block in msg.blocks) {
        switch (block.whichBlock()) {
          case sessionv1.ContentBlock_Block.text:
            textBuf.write(block.text.text);
          case sessionv1.ContentBlock_Block.toolUse:
            traceSteps.add('调用 ${block.toolUse.toolName}');
          case sessionv1.ContentBlock_Block.toolResult:
            traceSteps.add('返回 ${block.toolResult.toolName}');
          case sessionv1.ContentBlock_Block.thinking:
          case sessionv1.ContentBlock_Block.attachment:
          case sessionv1.ContentBlock_Block.notSet:
            break;
        }
      }
      if (msg.role == sessionv1.MessageRole.MESSAGE_ROLE_USER) {
        items.add(
          UserMessageItem(
            seq: seq,
            id: msg.messageId,
            text: textBuf.toString(),
          ),
        );
      } else {
        if (traceSteps.isNotEmpty) {
          items.add(
            ProcessTraceGroupItem(
              seq: seq,
              id: '${msg.messageId}-trace',
              summary: '已完成 ${traceSteps.length} 步工具操作',
              steps: traceSteps,
            ),
          );
        }
        if (textBuf.isNotEmpty) {
          items.add(
            AssistantMarkdownItem(
              seq: traceSteps.isNotEmpty ? seq + 1 : seq,
              id: msg.messageId,
              markdown: textBuf.toString(),
            ),
          );
        }
      }
    }

    final resolvedProjectName = projectName.isNotEmpty
        ? projectName
        : (resp.session.projectId.isNotEmpty
              ? resp.session.projectId
              : _basename(resp.session.workspaceRoot));

    final approvals = resp.pendingApprovals
        .map(
          (a) => mapPendingApproval(
            a,
            deviceName: deviceName,
            projectName: resolvedProjectName,
          ),
        )
        .toList(growable: false);

    return (
      latestSeq: resp.latestSeq.toInt(),
      workspaceRoot: resp.session.workspaceRoot.isNotEmpty
          ? resp.session.workspaceRoot
          : resp.session.effectiveCwd,
      timeline: TimelineReducer.merge(const <TimelineItem>[], items),
      approvals: approvals,
    );
  }

  /// 将 Protobuf [sessionv1.PendingApproval] 映射为移动端审批领域模型。
  static PendingApproval mapPendingApproval(
    sessionv1.PendingApproval a, {
    required String deviceName,
    required String projectName,
  }) {
    final lowerTool = a.toolName.toLowerCase();
    final isHighRisk =
        lowerTool.contains('bash') ||
        lowerTool.contains('shell') ||
        lowerTool.contains('exec') ||
        lowerTool.contains('terminal') ||
        lowerTool.contains('write') ||
        lowerTool.contains('delete');
    return PendingApproval(
      approvalId: a.approvalId,
      sessionId: a.sessionId,
      deviceName: deviceName,
      projectName: projectName.isNotEmpty ? projectName : '当前项目',
      title: a.reason.isNotEmpty ? a.reason : '确认执行 ${a.toolName}',
      commandPreview: a.inputJson.isNotEmpty ? a.inputJson : a.toolName,
      requiresBiometric: isHighRisk,
    );
  }

  /// 按 [afterSeq] 订阅服务端增量事件流；若收到 `StreamGapEvent` 则抛出 [VerdorErrorKind.streamGap]。
  Stream<sessionv1.SessionServerFrame> watchSession({
    required String sessionId,
    required int afterSeq,
  }) async* {
    final stream = _session.watchSession(
      sessionv1.WatchSessionRequest(
        sessionId: sessionId,
        afterSeq: Int64(afterSeq),
      ),
    );
    await for (final frame in stream) {
      if (frame.whichEvent() == sessionv1.SessionServerFrame_Event.streamGap) {
        throw VerdorError(
          kind: VerdorErrorKind.streamGap,
          userMessage: '离线期间产生较多新记录，正在为您同步完整对话状态。',
          detail: frame.streamGap.reason,
        );
      }
      yield frame;
    }
  }

  /// 发送用户消息指令。
  Future<sessionv1.SendSessionCommandResponse> submitPrompt({
    required String sessionId,
    required String clientCmdId,
    required String prompt,
  }) {
    return _session.sendSessionCommand(
      sessionv1.SendSessionCommandRequest(
        sessionId: sessionId,
        clientCmdId: clientCmdId,
        submitTurn: sessionv1.SubmitTurnCommand(prompt: prompt),
      ),
    );
  }

  /// 发送权限审批裁决（支持一次允许 / 本会话允许 / 拒绝）。
  Future<sessionv1.SendSessionCommandResponse> resolveApproval({
    required String sessionId,
    required String clientCmdId,
    required String approvalId,
    required bool allow,
    bool allowAlways = false,
  }) {
    final decision = !allow
        ? commonv1.ApprovalDecisionKind.APPROVAL_DECISION_KIND_DENY
        : (allowAlways
              ? commonv1.ApprovalDecisionKind.APPROVAL_DECISION_KIND_ALLOW_ALWAYS
              : commonv1.ApprovalDecisionKind.APPROVAL_DECISION_KIND_ALLOW);
    return _session.sendSessionCommand(
      sessionv1.SendSessionCommandRequest(
        sessionId: sessionId,
        clientCmdId: clientCmdId,
        resolveApproval: sessionv1.ResolveApprovalCommand(
          approvalId: approvalId,
          decision: decision,
        ),
      ),
    );
  }

  /// 执行三模态对话/工作区回退（对齐 `design/0043`）。
  Future<sessionv1.RollbackSessionResponse> rollback({
    required String sessionId,
    required RollbackMode mode,
    int steps = 1,
  }) {
    final protoMode = switch (mode) {
      RollbackMode.chatAndFiles =>
        sessionv1.RollbackMode.ROLLBACK_MODE_CONVERSATION_AND_FILES,
      RollbackMode.chatOnly =>
        sessionv1.RollbackMode.ROLLBACK_MODE_CONVERSATION_ONLY,
      RollbackMode.filesOnly =>
        sessionv1.RollbackMode.ROLLBACK_MODE_FILES_ONLY,
    };
    return _session.rollbackSession(
      sessionv1.RollbackSessionRequest(
        sessionId: sessionId,
        steps: steps,
        mode: protoMode,
      ),
    );
  }

  static String _basename(String path) {
    final clean = path.replaceAll(RegExp(r'/+$'), '');
    if (clean.isEmpty) {
      return '';
    }
    final idx = clean.lastIndexOf('/');
    return idx >= 0 ? clean.substring(idx + 1) : clean;
  }

  static String _formatUnixMs(int unixMs) {
    if (unixMs <= 0) {
      return '最近';
    }
    final diff = DateTime.now().millisecondsSinceEpoch - unixMs;
    if (diff < 60 * 1000) {
      return '刚刚';
    }
    if (diff < 60 * 60 * 1000) {
      return '${diff ~/ (60 * 1000)} 分钟前';
    }
    if (diff < 24 * 60 * 60 * 1000) {
      return '${diff ~/ (60 * 60 * 1000)} 小时前';
    }
    return '${diff ~/ (24 * 60 * 60 * 1000)} 天前';
  }
}

/// 全局轻通知流仓储（用于跨会话待审批提醒与他端已裁决撤卡同步）。
class GrpcNoticeRepository {
  /// 使用统一 gRPC 通道构造通知仓储。
  GrpcNoticeRepository(grpc_api.ClientChannel channel)
    : _notice = noticev1.NoticeServiceClient(channel);

  final noticev1.NoticeServiceClient _notice;

  /// 订阅全局通知流。
  Stream<noticev1.NoticeFrame> watchNotices({int afterNoticeId = 0}) {
    return _notice.watchNotices(
      noticev1.WatchNoticesRequest(afterNoticeId: Int64(afterNoticeId)),
    );
  }
}

/// 工作区 Git 变更、Diff、目录浏览与后台 PTY 终端流仓储。
class GrpcWorkspaceRepository {
  /// 使用统一 gRPC 通道构造工作区仓储。
  GrpcWorkspaceRepository(grpc_api.ClientChannel channel)
    : _ws = wsv1.WorkspaceServiceClient(channel),
      _bg = bgv1.BackgroundServiceClient(channel);

  final wsv1.WorkspaceServiceClient _ws;
  final bgv1.BackgroundServiceClient _bg;

  /// 获取工作区 Git 变更文件列表。
  Future<wsv1.GetGitStatusResponse> getGitStatus(String workspaceRoot) {
    return _ws.getGitStatus(
      wsv1.GetGitStatusRequest(workspaceRoot: workspaceRoot),
    );
  }

  /// 获取单文件 Unified Diff 并解析为移动端单栏 [DiffFileModel]。
  Future<DiffFileModel> getFileDiff({
    required String workspaceRoot,
    required String relativePath,
  }) async {
    final resp = await _ws.getFileDiff(
      wsv1.GetFileDiffRequest(
        workspaceRoot: workspaceRoot,
        relativePath: relativePath,
      ),
    );
    return parseUnifiedDiff(
      relativePath: relativePath,
      rawPatch: resp.unifiedDiff,
    );
  }

  /// 列举远端工作区指定目录下的文件和子目录。
  Future<List<wsv1.DirectoryEntry>> listDirectory({
    required String workspaceRoot,
    String relativeDir = '',
  }) async {
    final resp = await _ws.listDirectory(
      wsv1.ListDirectoryRequest(
        workspaceRoot: workspaceRoot,
        relativeDir: relativeDir,
      ),
    );
    return resp.entries;
  }

  /// 读取远端工作区文本文件片段（上限 64 KB）。
  Future<wsv1.ReadWorkspaceFileResponse> readWorkspaceFile({
    required String workspaceRoot,
    required String relativePath,
  }) {
    return _ws.readWorkspaceFile(
      wsv1.ReadWorkspaceFileRequest(
        workspaceRoot: workspaceRoot,
        relativePath: relativePath,
        maxBytes: 64 * 1024,
      ),
    );
  }

  /// 列举远端后台任务与用户交互终端。
  Future<List<bgv1.BackgroundTaskSummary>> listBackgroundTasks({
    String sessionId = '',
    String workspaceRoot = '',
  }) async {
    final resp = await _bg.listBackgroundTasks(
      bgv1.ListBackgroundTasksRequest(
        sessionId: sessionId,
        workspaceRoot: workspaceRoot,
      ),
    );
    return resp.tasks;
  }

  /// 在远端工作区新建用户交互终端 PTY。
  Future<bgv1.BackgroundTaskSummary> createUserTerminal({
    required String workspaceRoot,
    String title = '移动端远程终端',
  }) async {
    final resp = await _bg.createUserTerminal(
      bgv1.CreateUserTerminalRequest(
        workspaceRoot: workspaceRoot,
        cols: 100,
        rows: 32,
        title: title,
      ),
    );
    return resp.task;
  }

  /// 向远端后台终端写入标准输入字节。
  Future<void> writePtyInput({
    required String taskId,
    required String input,
  }) async {
    await _bg.controlBackground(
      bgv1.ControlBackgroundRequest(
        taskId: taskId,
        writePtyInput: bgv1.WritePtyInputAction(data: utf8.encode(input)),
      ),
    );
  }

  /// 订阅后台任务或终端 PTY 输出文本流。
  Stream<String> watchBackgroundOutput(String taskId) async* {
    final stream = _bg.watchBackground(
      bgv1.WatchBackgroundRequest(taskId: taskId),
    );
    await for (final frame in stream) {
      if (frame.hasPtyOutput()) {
        yield utf8.decode(frame.ptyOutput.data, allowMalformed: true);
      }
    }
  }

  /// 将标准 Unified Diff 文本解析为移动端单栏 [DiffFileModel]。
  static DiffFileModel parseUnifiedDiff({
    required String relativePath,
    required String rawPatch,
  }) {
    final shortName = relativePath.contains('/')
        ? relativePath.split('/').last
        : relativePath;
    final lines = <DiffLineModel>[];
    var additions = 0;
    var deletions = 0;
    var currentLine = 1;

    for (final raw in const LineSplitter().convert(rawPatch)) {
      if (raw.startsWith('---') || raw.startsWith('+++')) {
        continue;
      }
      if (raw.startsWith('@@')) {
        final match = RegExp(r'\+(\d+)').firstMatch(raw);
        if (match != null) {
          currentLine = int.tryParse(match.group(1) ?? '1') ?? currentLine;
        }
        continue;
      }
      if (raw.startsWith('+')) {
        additions++;
        lines.add(
          DiffLineModel(
            lineNumber: currentLine++,
            kind: DiffLineKind.added,
            content: raw.substring(1),
          ),
        );
      } else if (raw.startsWith('-')) {
        deletions++;
        lines.add(
          DiffLineModel(
            lineNumber: currentLine,
            kind: DiffLineKind.removed,
            content: raw.substring(1),
          ),
        );
      } else if (raw.startsWith(' ')) {
        lines.add(
          DiffLineModel(
            lineNumber: currentLine++,
            kind: DiffLineKind.context,
            content: raw.substring(1),
          ),
        );
      }
    }

    return DiffFileModel(
      fileName: shortName,
      relativePath: relativePath,
      additions: additions,
      deletions: deletions,
      lines: lines,
    );
  }
}
