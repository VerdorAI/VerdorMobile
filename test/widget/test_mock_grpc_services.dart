/// 进程内测试桩 Mock gRPC 服务定义（与 `test_hub_daemon_harness.dart` 配合，严格 `<= 400` 行）。
library;

import 'package:fixnum/fixnum.dart';
import 'package:grpc/grpc.dart';
import 'package:verdor_mobile/core/gen/verdor/core/v1/background.pbgrpc.dart'
    as bgv1;
import 'package:verdor_mobile/core/gen/verdor/core/v1/common.pb.dart'
    as commonpb;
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
import 'package:verdor_mobile/core/gen/verdor/core/v1/usage.pbgrpc.dart'
    as usagev1;
import 'package:verdor_mobile/core/gen/verdor/core/v1/workspace.pbgrpc.dart'
    as wsv1;

/// 创建全套进程内 Mock gRPC 服务列表。
List<Service> buildHarnessGrpcServices(List<String> resolvedApprovals) {
  return <Service>[
    _HarnessNodeService(),
    _HarnessProjectService(),
    _HarnessSessionService(resolvedApprovals),
    _HarnessNoticeService(),
    _HarnessWorkspaceService(),
    _HarnessBackgroundService(),
    _HarnessUsageService(),
  ];
}

class _HarnessNodeService extends nodev1.NodeServiceBase {
  @override
  Future<nodev1.HandshakeResponse> handshake(
    ServiceCall call,
    nodev1.HandshakeRequest request,
  ) async => nodev1.HandshakeResponse(
    daemonId: 'daemon-real-1',
    daemonVersion: '0.9.0',
    protocolVersion: 1,
  );

  @override
  Future<nodev1.ListHarnessesResponse> listHarnesses(
    ServiceCall call,
    nodev1.ListHarnessesRequest request,
  ) async => nodev1.ListHarnessesResponse(
    harnesses: <commonpb.HarnessInfo>[
      commonpb.HarnessInfo(
        kind: commonv1.HarnessKind.HARNESS_KIND_CLAUDE_CODE,
        displayName: 'Claude Code',
        available: true,
      ),
    ],
  );

  @override
  dynamic noSuchMethod(Invocation invocation) => super.noSuchMethod(invocation);
}

class _HarnessProjectService extends projv1.ProjectServiceBase {
  @override
  Future<projv1.ListProjectsResponse> listProjects(
    ServiceCall call,
    projv1.ListProjectsRequest request,
  ) async => projv1.ListProjectsResponse(
    projects: <projv1.ProjectSummary>[
      projv1.ProjectSummary(
        projectId: 'p-1',
        displayName: '幽篁后端',
        projectionDir: '/repo/verdor',
      ),
    ],
  );

  @override
  Future<projv1.ListRegisteredReposResponse> listRegisteredRepos(
    ServiceCall call,
    projv1.ListRegisteredReposRequest request,
  ) async => projv1.ListRegisteredReposResponse(
    repos: <projv1.RegisteredRepo>[
      projv1.RegisteredRepo(
        repoId: 'r-1',
        displayName: 'VerdorDaemon',
        originRootPath: '/repo/verdor',
      ),
    ],
  );

  @override
  dynamic noSuchMethod(Invocation invocation) => super.noSuchMethod(invocation);
}

class _HarnessSessionService extends sessionv1.SessionServiceBase {
  _HarnessSessionService(this.resolvedApprovals);
  final List<String> resolvedApprovals;

  @override
  Future<sessionv1.ListSessionsResponse> listSessions(
    ServiceCall call,
    sessionv1.ListSessionsRequest request,
  ) async => sessionv1.ListSessionsResponse(
    sessions: <sessionv1.SessionSummary>[
      sessionv1.SessionSummary(
        sessionId: 'sess-real-1',
        projectId: '幽篁后端',
        workspaceRoot: '/repo/verdor',
        worktreeBranch: 'main',
        title: '真实支付网关并发锁排查',
        modelId: 'claude-sonnet',
        turnStatus: commonv1.TurnStatus.TURN_STATUS_RUNNING,
      ),
    ],
  );

  @override
  Future<sessionv1.GetSessionSnapshotResponse> getSessionSnapshot(
    ServiceCall call,
    sessionv1.GetSessionSnapshotRequest request,
  ) async => sessionv1.GetSessionSnapshotResponse(
    session: sessionv1.SessionSummary(
      sessionId: request.sessionId,
      projectId: '幽篁后端',
      workspaceRoot: '/repo/verdor',
      title: '真实支付网关并发锁排查',
    ),
    latestSeq: Int64(2),
    messages: <sessionv1.StoredMessage>[
      sessionv1.StoredMessage(
        messageId: 'm1',
        seq: Int64(1),
        role: sessionv1.MessageRole.MESSAGE_ROLE_USER,
        blocks: <sessionv1.ContentBlock>[
          sessionv1.ContentBlock(
            text: sessionv1.TextContentBlock(text: '排查回调幂等边界'),
          ),
        ],
      ),
      sessionv1.StoredMessage(
        messageId: 'm2',
        seq: Int64(2),
        role: sessionv1.MessageRole.MESSAGE_ROLE_ASSISTANT,
        blocks: <sessionv1.ContentBlock>[
          sessionv1.ContentBlock(
            text: sessionv1.TextContentBlock(
              text: '已完成订单互斥锁修复，详见 @internal/payment/callback.go：\n\n```go\ndefer unlock()\n```',
            ),
          ),
        ],
      ),
    ],
    pendingApprovals: <sessionv1.PendingApproval>[
      sessionv1.PendingApproval(
        approvalId: 'appr-real-1',
        sessionId: request.sessionId,
        toolName: 'bash',
        reason: '执行端到端并发回归',
        inputJson: 'go test -race ./internal/payment/...',
      ),
    ],
  );

  @override
  Stream<sessionv1.SessionServerFrame> watchSession(
    ServiceCall call,
    sessionv1.WatchSessionRequest request,
  ) async* {
    yield sessionv1.SessionServerFrame(
      sessionId: request.sessionId,
      seq: request.afterSeq,
      heartbeat: sessionv1.SessionHeartbeatEvent(latestSeq: request.afterSeq),
    );
  }

  @override
  Future<sessionv1.SendSessionCommandResponse> sendSessionCommand(
    ServiceCall call,
    sessionv1.SendSessionCommandRequest request,
  ) async {
    if (request.hasResolveApproval()) {
      resolvedApprovals.add(request.resolveApproval.approvalId);
    }
    return sessionv1.SendSessionCommandResponse(
      status: commonv1.CommandAckStatus.COMMAND_ACK_STATUS_ACCEPTED,
      seq: Int64(3),
    );
  }

  @override
  dynamic noSuchMethod(Invocation invocation) => super.noSuchMethod(invocation);
}

class _HarnessNoticeService extends noticev1.NoticeServiceBase {
  @override
  Stream<noticev1.NoticeFrame> watchNotices(
    ServiceCall call,
    noticev1.WatchNoticesRequest request,
  ) async* {
    yield noticev1.NoticeFrame(noticeId: Int64(1));
  }
}

class _HarnessWorkspaceService extends wsv1.WorkspaceServiceBase {
  @override
  Future<wsv1.GetGitStatusResponse> getGitStatus(
    ServiceCall call,
    wsv1.GetGitStatusRequest request,
  ) async => wsv1.GetGitStatusResponse(
    isGitRepo: true,
    branch: 'main',
    changes: <wsv1.GitFileChange>[
      wsv1.GitFileChange(
        path: 'internal/payment/callback.go',
        status: 'M',
        additions: 1,
        deletions: 0,
      ),
    ],
  );

  @override
  Future<wsv1.GetFileDiffResponse> getFileDiff(
    ServiceCall call,
    wsv1.GetFileDiffRequest request,
  ) async => wsv1.GetFileDiffResponse(
    unifiedDiff:
        '--- a/callback.go\n+++ b/callback.go\n@@ -1,1 +1,2 @@\n ctx\n+defer unlock()\n',
    additions: 1,
    deletions: 0,
  );

  @override
  Future<wsv1.ListDirectoryResponse> listDirectory(
    ServiceCall call,
    wsv1.ListDirectoryRequest request,
  ) async => wsv1.ListDirectoryResponse(
    entries: <wsv1.DirectoryEntry>[
      wsv1.DirectoryEntry(name: 'callback.go', path: 'callback.go'),
    ],
  );

  @override
  dynamic noSuchMethod(Invocation invocation) => super.noSuchMethod(invocation);
}

class _HarnessBackgroundService extends bgv1.BackgroundServiceBase {
  @override
  Future<bgv1.ListBackgroundTasksResponse> listBackgroundTasks(
    ServiceCall call,
    bgv1.ListBackgroundTasksRequest request,
  ) async => bgv1.ListBackgroundTasksResponse();

  @override
  dynamic noSuchMethod(Invocation invocation) => super.noSuchMethod(invocation);
}

class _HarnessUsageService extends usagev1.UsageServiceBase {
  @override
  Future<usagev1.GetUsageOverviewResponse> getUsageOverview(
    ServiceCall call,
    usagev1.GetUsageOverviewRequest request,
  ) async => usagev1.GetUsageOverviewResponse(
    providers: <usagev1.ProviderQuotaSnapshot>[
      usagev1.ProviderQuotaSnapshot(
        providerId: 'claude',
        displayName: 'Claude Code',
        harnessKind: commonv1.HarnessKind.HARNESS_KIND_CLAUDE_CODE,
        planLabel: 'Pro',
        rangeTurnCount: 7,
        windows: <usagev1.QuotaWindow>[
          usagev1.QuotaWindow(
            windowId: '5h',
            label: '5 小时窗口',
            usedPercent: 25,
            isPrimary: true,
          ),
        ],
      ),
    ],
  );

  @override
  dynamic noSuchMethod(Invocation invocation) => super.noSuchMethod(invocation);
}
