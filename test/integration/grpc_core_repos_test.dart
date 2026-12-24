/// 真实进程内 gRPC 核心仓储集成测试（`spec/0003` 单文件 `<= 400` 行）。
library;

import 'dart:convert';
import 'dart:io';

import 'package:fixnum/fixnum.dart';
import 'package:grpc/grpc.dart';
import 'package:test/test.dart';
import 'package:verdor_mobile/core/errors/verdor_error.dart';
import 'package:verdor_mobile/core/gen/verdor/core/v1/background.pbgrpc.dart'
    as bgv1;
import 'package:verdor_mobile/core/gen/verdor/core/v1/common.pbenum.dart'
    as commonv1;
import 'package:verdor_mobile/core/gen/verdor/core/v1/node.pbgrpc.dart'
    as nodev1;
import 'package:verdor_mobile/core/gen/verdor/core/v1/notice.pbgrpc.dart'
    as noticev1;
import 'package:verdor_mobile/core/gen/verdor/core/v1/session.pbgrpc.dart'
    as sessionv1;
import 'package:verdor_mobile/core/gen/verdor/core/v1/workspace.pbgrpc.dart'
    as wsv1;
import 'package:verdor_mobile/core/gen/verdor/hub/v1/hub.pbgrpc.dart' as hubv1;
import 'package:verdor_mobile/data/grpc_mobile_repositories.dart';
import 'package:verdor_mobile/domain/sdui/sdui_models.dart';
import 'package:verdor_mobile/domain/timeline/timeline_models.dart';
import 'package:verdor_mobile/transport/grpc_channel_factory.dart';
import 'package:verdor_mobile/transport/hub_relay_client.dart';

void main() {
  late Server server;
  late ClientChannel channel;

  setUpAll(() async {
    server = Server.create(
      services: <Service>[
        _MockNodeService(),
        _MockSessionService(),
        _MockNoticeService(),
        _MockWorkspaceService(),
        _MockBackgroundService(),
        _MockHubAuthService(),
        _MockHubNodeDirectoryService(),
      ],
    );
    await server.serve(address: InternetAddress.loopbackIPv4, port: 0);
    channel = GrpcChannelFactory.createInsecureLoopbackChannel(
      port: server.port!,
    );
  });

  tearDownAll(() async {
    await channel.shutdown();
    await server.shutdown();
  });

  test('GrpcNodeRepository.handshake 与会话快照/流/StreamGap/回退全链路', () async {
    final resp = await GrpcNodeRepository(channel).handshake(
      clientId: 'mobile-test-1',
    );
    expect(resp.daemonId, equals('daemon-mbp-01'));
    expect(resp.daemonVersion, equals('0.9.0'));

    final repo = GrpcSessionRepository(channel);
    final sessions = await repo.listSessions(deviceId: 'daemon-mbp-01');
    expect(sessions.single.title, equals('支付回调幂等修复'));
    expect(sessions.single.isRunning, isTrue);

    final snapshot = await repo.getSessionSnapshot(
      sessionId: 'sess-1',
      deviceName: 'MacBook Pro',
      deviceId: 'daemon-mbp-01',
    );
    expect(snapshot.latestSeq, equals(12));
    expect(snapshot.timeline.first, isA<UserMessageItem>());
    expect(snapshot.timeline.last, isA<AssistantMarkdownItem>());
    expect(snapshot.approvals.single.daemonId, equals('daemon-mbp-01'));

    final frames = await repo
        .watchSession(sessionId: 'sess-1', afterSeq: 12)
        .toList();
    expect(frames.single.seq, equals(Int64(13)));

    await expectLater(
      repo.watchSession(sessionId: 'sess-gap', afterSeq: 1).toList(),
      throwsA(
        isA<VerdorError>().having(
          (e) => e.kind,
          'kind',
          VerdorErrorKind.streamGap,
        ),
      ),
    );

    final ack = await repo.submitPrompt(
      sessionId: 'sess-1',
      clientCmdId: 'cmd-1',
      prompt: '继续验证单测',
    );
    expect(ack.status, commonv1.CommandAckStatus.COMMAND_ACK_STATUS_ACCEPTED);

    final approveAck = await repo.resolveApproval(
      sessionId: 'sess-1',
      clientCmdId: 'cmd-2',
      approvalId: 'appr-1',
      allow: true,
    );
    expect(
      approveAck.status,
      commonv1.CommandAckStatus.COMMAND_ACK_STATUS_ACCEPTED,
    );

    final rollbackResp = await repo.rollback(
      sessionId: 'sess-1',
      mode: RollbackMode.chatAndFiles,
    );
    expect(rollbackResp.rolledBackTurns, equals(1));
  });

  test('GrpcNoticeRepository、GrpcWorkspaceRepository 与 HubRelayClient', () async {
    final notices = await GrpcNoticeRepository(channel).watchNotices().toList();
    expect(notices.single.noticeId, equals(Int64(99)));

    final wsRepo = GrpcWorkspaceRepository(channel);
    final gitStatus = await wsRepo.getGitStatus('/repo/verdor');
    expect(gitStatus.branch, equals('main'));
    expect(gitStatus.changes.length, equals(1));

    final diff = await wsRepo.getFileDiff(
      workspaceRoot: '/repo/verdor',
      relativePath: 'internal/payment/callback.go',
    );
    expect(diff.additions, equals(1));
    expect(diff.deletions, equals(1));

    final outputs = await wsRepo.watchBackgroundOutput('bg-1').toList();
    expect(outputs.join(), contains('PASS'));

    final hub = HubRelayClient(channel);
    final login = await hub.login(username: 'xiao_lfeng', password: 'secret');
    final nodes = await hub.listMyNodes(accessToken: login.tokens.accessToken);
    expect(nodes.single.daemonId, equals('daemon-mbp-01'));
    final relay = await hub.openRelaySession(
      accessToken: login.tokens.accessToken,
      daemonId: 'daemon-mbp-01',
    );
    expect(relay.clientTicket, equals('ticket-once-123'));
    expect(relay.daemonStaticPubkey.length, equals(32));
  });
}

class _MockNodeService extends nodev1.NodeServiceBase {
  @override
  Future<nodev1.HandshakeResponse> handshake(
    ServiceCall call,
    nodev1.HandshakeRequest request,
  ) async => nodev1.HandshakeResponse(
    daemonId: 'daemon-mbp-01',
    daemonVersion: '0.9.0',
    protocolVersion: 1,
  );

  @override
  dynamic noSuchMethod(Invocation invocation) => super.noSuchMethod(invocation);
}

class _MockSessionService extends sessionv1.SessionServiceBase {
  @override
  Future<sessionv1.ListSessionsResponse> listSessions(
    ServiceCall call,
    sessionv1.ListSessionsRequest request,
  ) async => sessionv1.ListSessionsResponse(
    sessions: <sessionv1.SessionSummary>[
      sessionv1.SessionSummary(
        sessionId: 'sess-1',
        projectId: '幽篁后端',
        worktreeBranch: 'main',
        title: '支付回调幂等修复',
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
      title: '支付回调幂等修复',
    ),
    latestSeq: Int64(12),
    messages: <sessionv1.StoredMessage>[
      sessionv1.StoredMessage(
        messageId: 'm-1',
        seq: Int64(1),
        role: sessionv1.MessageRole.MESSAGE_ROLE_USER,
        blocks: <sessionv1.ContentBlock>[
          sessionv1.ContentBlock(text: sessionv1.TextContentBlock(text: '补锁')),
        ],
      ),
      sessionv1.StoredMessage(
        messageId: 'm-2',
        seq: Int64(2),
        role: sessionv1.MessageRole.MESSAGE_ROLE_ASSISTANT,
        blocks: <sessionv1.ContentBlock>[
          sessionv1.ContentBlock(text: sessionv1.TextContentBlock(text: '已补')),
        ],
      ),
    ],
    pendingApprovals: <sessionv1.PendingApproval>[
      sessionv1.PendingApproval(
        approvalId: 'appr-1',
        sessionId: request.sessionId,
        toolName: 'bash',
        reason: '运行支付单元测试',
        inputJson: 'go test ./internal/payment/...',
      ),
    ],
  );

  @override
  Stream<sessionv1.SessionServerFrame> watchSession(
    ServiceCall call,
    sessionv1.WatchSessionRequest request,
  ) async* {
    if (request.sessionId == 'sess-gap') {
      yield sessionv1.SessionServerFrame(
        sessionId: request.sessionId,
        seq: Int64(0),
        streamGap: sessionv1.StreamGapEvent(
          requestedAfterSeq: request.afterSeq,
          earliestAvailableSeq: Int64(500),
          latestSeq: Int64(2600),
          reason: 'ring buffer evicted',
        ),
      );
      return;
    }
    yield sessionv1.SessionServerFrame(
      sessionId: request.sessionId,
      seq: request.afterSeq + 1,
      heartbeat: sessionv1.SessionHeartbeatEvent(latestSeq: request.afterSeq + 1),
    );
  }

  @override
  Future<sessionv1.SendSessionCommandResponse> sendSessionCommand(
    ServiceCall call,
    sessionv1.SendSessionCommandRequest request,
  ) async => sessionv1.SendSessionCommandResponse(
    status: commonv1.CommandAckStatus.COMMAND_ACK_STATUS_ACCEPTED,
    seq: Int64(14),
  );

  @override
  Future<sessionv1.RollbackSessionResponse> rollbackSession(
    ServiceCall call,
    sessionv1.RollbackSessionRequest request,
  ) async => sessionv1.RollbackSessionResponse(
    rolledBackTurns: request.steps,
    seq: Int64(10),
  );

  @override
  dynamic noSuchMethod(Invocation invocation) => super.noSuchMethod(invocation);
}

class _MockNoticeService extends noticev1.NoticeServiceBase {
  @override
  Stream<noticev1.NoticeFrame> watchNotices(
    ServiceCall call,
    noticev1.WatchNoticesRequest request,
  ) async* {
    yield noticev1.NoticeFrame(noticeId: Int64(99));
  }
}

class _MockWorkspaceService extends wsv1.WorkspaceServiceBase {
  @override
  Future<wsv1.GetGitStatusResponse> getGitStatus(
    ServiceCall call,
    wsv1.GetGitStatusRequest request,
  ) async => wsv1.GetGitStatusResponse(
    isGitRepo: true,
    branch: 'main',
    dirty: true,
    changes: <wsv1.GitFileChange>[
      wsv1.GitFileChange(
        path: 'internal/payment/callback.go',
        status: 'M',
        additions: 1,
        deletions: 1,
      ),
    ],
  );

  @override
  Future<wsv1.GetFileDiffResponse> getFileDiff(
    ServiceCall call,
    wsv1.GetFileDiffRequest request,
  ) async => wsv1.GetFileDiffResponse(
    unifiedDiff: '--- a/c.go\n+++ b/c.go\n@@ -1,2 +1,2 @@\n-old\n+new\n',
    additions: 1,
    deletions: 1,
  );

  @override
  dynamic noSuchMethod(Invocation invocation) => super.noSuchMethod(invocation);
}

class _MockBackgroundService extends bgv1.BackgroundServiceBase {
  @override
  Stream<bgv1.BackgroundServerFrame> watchBackground(
    ServiceCall call,
    bgv1.WatchBackgroundRequest request,
  ) async* {
    yield bgv1.BackgroundServerFrame(
      taskId: request.taskId,
      offset: Int64(1),
      ptyOutput: bgv1.PtyOutputEvent(data: utf8.encode('PASS ok\n')),
    );
  }

  @override
  dynamic noSuchMethod(Invocation invocation) => super.noSuchMethod(invocation);
}

class _MockHubAuthService extends hubv1.AuthServiceBase {
  @override
  Future<hubv1.LoginResponse> login(
    ServiceCall call,
    hubv1.LoginRequest request,
  ) async => hubv1.LoginResponse(
    tokens: hubv1.AuthTokens(
      accessToken: 'jwt-access-token',
      refreshToken: 'jwt-refresh-token',
    ),
  );

  @override
  dynamic noSuchMethod(Invocation invocation) => super.noSuchMethod(invocation);
}

class _MockHubNodeDirectoryService extends hubv1.NodeDirectoryServiceBase {
  @override
  Future<hubv1.ListMyNodesResponse> listMyNodes(
    ServiceCall call,
    hubv1.ListMyNodesRequest request,
  ) async => hubv1.ListMyNodesResponse(
    nodes: <hubv1.NodeInfo>[
      hubv1.NodeInfo(daemonId: 'daemon-mbp-01', hostname: 'MacBook-Pro', online: true),
    ],
  );

  @override
  Future<hubv1.OpenRelaySessionResponse> openRelaySession(
    ServiceCall call,
    hubv1.OpenRelaySessionRequest request,
  ) async => hubv1.OpenRelaySessionResponse(
    sessionId: 'relay-s1',
    clientTicket: 'ticket-once-123',
    daemonStaticPubkey: List<int>.filled(32, 7),
    relayWsPath: '/bridge/v1/relay/client/relay-s1',
  );

  @override
  dynamic noSuchMethod(Invocation invocation) => super.noSuchMethod(invocation);
}
