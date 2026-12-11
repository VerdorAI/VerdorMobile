/// 真实进程内 gRPC 服务端集成测试：
/// 覆盖 `verdor.core.v1` 全套仓储、`verdor.hub.v1` 中继控制面，以及
/// 经由 `Noise NK + Yamux` 加密隧道跑通真实 `gRPC` RPC 的端到端验证。
library;

import 'dart:async';
import 'dart:convert';
import 'dart:io';
import 'dart:typed_data';

import 'package:cryptography/cryptography.dart';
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
import 'package:verdor_mobile/transport/noise_nk_session.dart';
import 'package:verdor_mobile/transport/transport_contracts.dart';
import 'package:verdor_mobile/transport/yamux_codec.dart';

void main() {
  late Server server;
  late int port;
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
    port = server.port!;
    channel = GrpcChannelFactory.createInsecureLoopbackChannel(port: port);
  });

  tearDownAll(() async {
    await channel.shutdown();
    await server.shutdown();
  });

  test('GrpcNodeRepository.handshake 返回 Daemon 标识与版本', () async {
    final repo = GrpcNodeRepository(channel);
    final resp = await repo.handshake(clientId: 'mobile-test-1');
    expect(resp.daemonId, equals('daemon-mbp-01'));
    expect(resp.daemonVersion, equals('0.9.0'));
  });

  test('GrpcSessionRepository 覆盖列表、快照、增量流、StreamGap、指令与回退', () async {
    final repo = GrpcSessionRepository(channel);

    final sessions = await repo.listSessions(deviceId: 'daemon-mbp-01');
    expect(sessions.length, equals(1));
    expect(sessions.first.title, equals('支付回调幂等修复'));
    expect(sessions.first.isRunning, isTrue);

    final snapshot = await repo.getSessionSnapshot(
      sessionId: 'sess-1',
      deviceName: 'MacBook Pro',
    );
    expect(snapshot.latestSeq, equals(12));
    expect(snapshot.timeline.length, equals(2));
    expect(snapshot.timeline.first, isA<UserMessageItem>());
    expect(snapshot.timeline.last, isA<AssistantMarkdownItem>());
    expect(snapshot.approvals.length, equals(1));
    expect(snapshot.approvals.first.approvalId, equals('appr-1'));

    // 正常增量补流
    final frames = await repo
        .watchSession(sessionId: 'sess-1', afterSeq: 12)
        .toList();
    expect(frames.length, equals(1));
    expect(frames.first.seq, equals(Int64(13)));

    // 服务端返回 StreamGapEvent 时转换为领域 VerdorErrorKind.streamGap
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

    final promptResp = await repo.submitPrompt(
      sessionId: 'sess-1',
      clientCmdId: 'cmd-1',
      prompt: '继续验证单测',
    );
    expect(
      promptResp.status,
      equals(commonv1.CommandAckStatus.COMMAND_ACK_STATUS_ACCEPTED),
    );

    final approveResp = await repo.resolveApproval(
      sessionId: 'sess-1',
      clientCmdId: 'cmd-2',
      approvalId: 'appr-1',
      allow: true,
    );
    expect(
      approveResp.status,
      equals(commonv1.CommandAckStatus.COMMAND_ACK_STATUS_ACCEPTED),
    );

    final rollbackResp = await repo.rollback(
      sessionId: 'sess-1',
      mode: RollbackMode.chatAndFiles,
    );
    expect(rollbackResp.rolledBackTurns, equals(1));
  });

  test('GrpcNoticeRepository 与 GrpcWorkspaceRepository 完整响应', () async {
    final noticeRepo = GrpcNoticeRepository(channel);
    final notices = await noticeRepo.watchNotices().toList();
    expect(notices.length, equals(1));
    expect(notices.first.noticeId, equals(Int64(99)));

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
  });

  test('HubRelayClient 登录、列举节点与签发一次性中继票据', () async {
    final hub = HubRelayClient(channel);
    final login = await hub.login(username: 'xiao_lfeng', password: 'secret');
    expect(login.tokens.accessToken, equals('jwt-access-token'));

    final nodes = await hub.listMyNodes(accessToken: login.tokens.accessToken);
    expect(nodes.length, equals(1));
    expect(nodes.first.daemonId, equals('daemon-mbp-01'));

    final relay = await hub.openRelaySession(
      accessToken: login.tokens.accessToken,
      daemonId: 'daemon-mbp-01',
    );
    expect(relay.clientTicket, equals('ticket-once-123'));
    expect(relay.daemonStaticPubkey.length, equals(32));
  });

  test('端到端：Noise NK + Yamux 密文隧道承载真实 gRPC Handshake 调用', () async {
    final x25519 = X25519();
    final daemonStatic = await x25519.newKeyPair();
    final daemonStaticPub = (await daemonStatic.extractPublicKey()).bytes;

    final initiator = await NoiseNkHandshake.createInitiator(
      remoteStaticPubkey: daemonStaticPub,
    );
    final responder = await NoiseNkHandshake.createResponder(
      localStaticKeyPair: daemonStatic,
    );
    await responder.readMessage1(await initiator.writeMessage1());
    final (msg2, serverNoise) = await responder.writeMessage2();
    final clientNoise = await initiator.readMessage2(msg2);

    final clientDecrypted = StreamController<List<int>>();
    final serverDecrypted = StreamController<List<int>>();
    var c2sChain = Future<void>.value();
    var s2cChain = Future<void>.value();

    void pumpEncrypted(
      Uint8List plain,
      NoiseTransportPair sender,
      NoiseTransportPair receiver,
      StreamController<List<int>> target,
      bool isC2S,
    ) {
      Future<void> task(void _) async {
        final frames = await sender.encryptChunks(plain);
        for (final cipher in frames) {
          final decoded = await receiver.decryptFrame(cipher);
          if (!target.isClosed) {
            target.add(decoded);
          }
        }
      }

      if (isC2S) {
        c2sChain = c2sChain.then(task);
      } else {
        s2cChain = s2cChain.then(task);
      }
    }

    // 服务端 Yamux 收到逻辑流后桥接到本地 loopback gRPC Server（模拟 VerdorDaemon Relay Bridge）
    final serverYamux = YamuxSession(
      isClient: false,
      incomingBytes: serverDecrypted.stream,
      sendBytes: (b) =>
          pumpEncrypted(b, serverNoise, clientNoise, clientDecrypted, false),
      onIncomingStream: (yamuxStream) {
        unawaited(() async {
          final tcp = await Socket.connect(InternetAddress.loopbackIPv4, port);
          yamuxStream.incoming.listen(
            tcp.add,
            onDone: () => unawaited(tcp.close()),
          );
          tcp.listen(
            yamuxStream.add,
            onDone: () => unawaited(yamuxStream.close()),
          );
        }());
      },
    );

    final clientYamux = YamuxSession(
      isClient: true,
      incomingBytes: clientDecrypted.stream,
      sendBytes: (b) =>
          pumpEncrypted(b, clientNoise, serverNoise, serverDecrypted, true),
    );

    final tunnel = _InMemoryYamuxTunnel(clientYamux);
    final tunnelChannel = GrpcChannelFactory.createTunnelChannel(
      tunnel: tunnel,
      authority: 'daemon-mbp-01.verdor.tunnel',
    );

    final nodeRepo = GrpcNodeRepository(tunnelChannel);
    final resp = await nodeRepo.handshake(clientId: 'mobile-e2ee-test');
    expect(resp.daemonId, equals('daemon-mbp-01'));
    expect(resp.daemonVersion, equals('0.9.0'));

    await tunnelChannel.shutdown();
    await clientYamux.close();
    await serverYamux.close();
    await c2sChain;
    await s2cChain;
    await clientDecrypted.close();
    await serverDecrypted.close();
  });
}

// ============================================================================
// 私有内存隧道包装与 Mock gRPC 服务端实现
// ============================================================================

class _InMemoryYamuxTunnel implements TunnelTransport {
  _InMemoryYamuxTunnel(this._yamux);
  final YamuxSession _yamux;

  @override
  Future<void> connect({
    required Uri relayWssUri,
    required List<int> daemonStaticPubkey,
    required List<int> expectedPinSha256,
  }) async {}

  @override
  Future<TunnelByteStream> openStream() async => _yamux.openStream();

  @override
  Future<void> close() => _yamux.close();
}

class _MockNodeService extends nodev1.NodeServiceBase {
  @override
  Future<nodev1.HandshakeResponse> handshake(
    ServiceCall call,
    nodev1.HandshakeRequest request,
  ) async {
    return nodev1.HandshakeResponse(
      daemonId: 'daemon-mbp-01',
      daemonVersion: '0.9.0',
      protocolVersion: 1,
    );
  }

  @override
  dynamic noSuchMethod(Invocation invocation) => super.noSuchMethod(invocation);
}

class _MockSessionService extends sessionv1.SessionServiceBase {
  @override
  Future<sessionv1.ListSessionsResponse> listSessions(
    ServiceCall call,
    sessionv1.ListSessionsRequest request,
  ) async {
    return sessionv1.ListSessionsResponse(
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
  }

  @override
  Future<sessionv1.GetSessionSnapshotResponse> getSessionSnapshot(
    ServiceCall call,
    sessionv1.GetSessionSnapshotRequest request,
  ) async {
    return sessionv1.GetSessionSnapshotResponse(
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
            sessionv1.ContentBlock(
              text: sessionv1.TextContentBlock(text: '请补齐并发锁'),
            ),
          ],
        ),
        sessionv1.StoredMessage(
          messageId: 'm-2',
          seq: Int64(2),
          role: sessionv1.MessageRole.MESSAGE_ROLE_ASSISTANT,
          blocks: <sessionv1.ContentBlock>[
            sessionv1.ContentBlock(
              text: sessionv1.TextContentBlock(text: '已补齐订单级互斥锁'),
            ),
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
  }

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
      heartbeat: sessionv1.SessionHeartbeatEvent(
        latestSeq: request.afterSeq + 1,
      ),
    );
  }

  @override
  Future<sessionv1.SendSessionCommandResponse> sendSessionCommand(
    ServiceCall call,
    sessionv1.SendSessionCommandRequest request,
  ) async {
    return sessionv1.SendSessionCommandResponse(
      status: commonv1.CommandAckStatus.COMMAND_ACK_STATUS_ACCEPTED,
      seq: Int64(14),
    );
  }

  @override
  Future<sessionv1.RollbackSessionResponse> rollbackSession(
    ServiceCall call,
    sessionv1.RollbackSessionRequest request,
  ) async {
    return sessionv1.RollbackSessionResponse(
      rolledBackTurns: request.steps,
      seq: Int64(10),
    );
  }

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
  ) async {
    return wsv1.GetGitStatusResponse(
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
  }

  @override
  Future<wsv1.GetFileDiffResponse> getFileDiff(
    ServiceCall call,
    wsv1.GetFileDiffRequest request,
  ) async {
    return wsv1.GetFileDiffResponse(
      unifiedDiff:
          '--- a/callback.go\n+++ b/callback.go\n@@ -1,2 +1,2 @@\n-old\n+new\n',
      additions: 1,
      deletions: 1,
    );
  }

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
  ) async {
    return hubv1.LoginResponse(
      tokens: hubv1.AuthTokens(
        accessToken: 'jwt-access-token',
        refreshToken: 'jwt-refresh-token',
      ),
    );
  }

  @override
  dynamic noSuchMethod(Invocation invocation) => super.noSuchMethod(invocation);
}

class _MockHubNodeDirectoryService extends hubv1.NodeDirectoryServiceBase {
  @override
  Future<hubv1.ListMyNodesResponse> listMyNodes(
    ServiceCall call,
    hubv1.ListMyNodesRequest request,
  ) async {
    return hubv1.ListMyNodesResponse(
      nodes: <hubv1.NodeInfo>[
        hubv1.NodeInfo(
          daemonId: 'daemon-mbp-01',
          hostname: 'MacBook-Pro',
          online: true,
        ),
      ],
    );
  }

  @override
  Future<hubv1.OpenRelaySessionResponse> openRelaySession(
    ServiceCall call,
    hubv1.OpenRelaySessionRequest request,
  ) async {
    return hubv1.OpenRelaySessionResponse(
      sessionId: 'relay-s1',
      clientTicket: 'ticket-once-123',
      daemonStaticPubkey: List<int>.filled(32, 7),
      relayWsPath: '/bridge/v1/relay/client/relay-s1',
    );
  }

  @override
  dynamic noSuchMethod(Invocation invocation) => super.noSuchMethod(invocation);
}
