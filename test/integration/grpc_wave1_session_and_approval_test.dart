/// Wave 1 真实进程内 Loopback gRPC 与 `PureDartE2eeTunnel` 多模态会话/审批集成测试。
///
/// 依据 `design/0096`、`plan/0101` 与 `spec/0003`（严格 `<= 400` 行）：
/// - `C01` 流式建会闭环（`step -> auth_required` 无会话产出 vs `step -> ready.session`）；
/// - 历史消息向上分页（`has_more` / `oldest_seq`）、两阶段多挂载检查点 Diff、强制回退与 `/redo`；
/// - `@`/`/` 自动补全、历史原图 `ReadExternalFile`、`UNIMPLEMENTED` 降级与插件宿主写操作审批；
/// - `M04` `2.5 MiB`（`2621440` 字节）图片 + `48 KiB` 缩略图及结构化审批/队列 CAS 指令穿透
///   `PureDartE2eeTunnel`（Noise NK + Yamux）与 Loopback gRPC 双向往返 `SHA-256` 逐字节一致。
library;

import 'dart:async';
import 'dart:io';
import 'dart:typed_data';

import 'package:crypto/crypto.dart';
import 'package:cryptography/cryptography.dart';
import 'package:fixnum/fixnum.dart';
import 'package:grpc/grpc.dart';
import 'package:test/test.dart';
import 'package:verdor_mobile/core/gen/verdor/core/v1/common.pb.dart' as commonpb;
import 'package:verdor_mobile/core/gen/verdor/core/v1/common.pbenum.dart' as commonv1;
import 'package:verdor_mobile/core/gen/verdor/core/v1/plugin.pbgrpc.dart' as pluginv1;
import 'package:verdor_mobile/core/gen/verdor/core/v1/session.pbgrpc.dart' as sessionv1;
import 'package:verdor_mobile/core/gen/verdor/core/v1/workspace.pbgrpc.dart' as wsv1;
import 'package:verdor_mobile/data/grpc_mobile_repositories.dart';
import 'package:verdor_mobile/data/grpc_plugin_repository.dart';
import 'package:verdor_mobile/domain/approval/plugin_approval_models.dart';
import 'package:verdor_mobile/domain/sdui/sdui_models.dart';
import 'package:verdor_mobile/domain/session/delivery_queue_models.dart';
import 'package:verdor_mobile/domain/timeline/timeline_models.dart';
import 'package:verdor_mobile/platform/platform_ports.dart';
import 'package:verdor_mobile/transport/grpc_channel_factory.dart';
import 'package:verdor_mobile/transport/noise_nk_session.dart';
import 'package:verdor_mobile/transport/pure_dart_e2ee_tunnel.dart';
import 'package:verdor_mobile/transport/transport_contracts.dart';
import 'package:verdor_mobile/transport/yamux_codec.dart';

void main() {
  late _Wave1SessionService sessionSvc;
  late Server grpcServer;
  late ClientChannel loopbackChannel;

  setUpAll(() async {
    sessionSvc = _Wave1SessionService();
    grpcServer = Server.create(services: <Service>[sessionSvc, _Wave1WorkspaceService(), _Wave1PluginService()]);
    await grpcServer.serve(address: InternetAddress.loopbackIPv4, port: 0);
    loopbackChannel = GrpcChannelFactory.createInsecureLoopbackChannel(port: grpcServer.port!);
  });

  tearDownAll(() async {
    await loopbackChannel.shutdown();
    await grpcServer.shutdown();
  });

  test('C01 流式建会闭环：step -> auth_required 不产出会话，step -> ready 产出就绪会话', () async {
    final repo = GrpcSessionRepository(loopbackChannel);
    final authReq = sessionv1.CreateSessionRequest(workspaceRoot: '/repo/verdor', providerId: 'codex-need-login');
    final authFrames = await repo.createSessionStream(authReq).toList();
    expect(authFrames, hasLength(2));
    expect(authFrames.first.hasStep(), isTrue);
    expect(authFrames.last.authRequired.providerId, 'codex');
    expect(authFrames.any((f) => f.hasReady()), isFalse);

    final readyReq = sessionv1.CreateSessionRequest(workspaceRoot: '/repo/verdor', providerId: 'claude', title: 'Wave1 流式会话');
    final readyFrames = await repo.createSessionStream(readyReq).toList();
    expect(readyFrames.first.step.phase, 'validate_workspace');
    expect(readyFrames.last.ready.session.sessionId, 'sess-stream-ready-1');
    expect(readyFrames.last.ready.session.title, 'Wave1 流式会话');
  });

  test('历史消息分页、两阶段多挂载检查点 Diff、强制回退与 redoSession 闭环', () async {
    final repo = GrpcSessionRepository(loopbackChannel);
    final page = await repo.listSessionMessages(sessionId: 'sess-wave1', beforeSeq: 40, limit: 2);
    expect(page.hasMore, isTrue);
    expect(page.oldestSeq, 31);
    expect(page.items.first, isA<UserMessageItem>());
    expect(page.items.last, isA<AssistantMarkdownItem>());

    final checkpoints = await repo.inspectTurnCheckpoints(sessionId: 'sess-wave1', includeFileList: true);
    expect(sessionSvc.lastIncludeFileList, isTrue);
    expect(checkpoints.hasExternalUncommittedDrift, isTrue);
    expect(checkpoints.externalDriftFiles, <String>['lib/app/bootstrap.dart']);
    expect(checkpoints.checkpoints.single.files.first.displayPath, 'VerdorDocument/README.md');

    final diff = await repo.getTurnCheckpointDiff(sessionId: 'sess-wave1', turnId: 'turn-7', mountKey: 'docs', relativePath: 'README.md');
    expect(diff.mountKey, 'docs');
    expect(diff.unifiedDiff, contains('+Wave 1 验收通过'));

    final rb = await repo.rollbackSessionDetailed(sessionId: 'sess-wave1', targetTurnId: 'turn-7', mode: RollbackMode.chatAndFiles, force: true);
    expect(sessionSvc.lastRollbackForce, isTrue);
    expect(rb.rolledBackTurns, 2);

    final redo = await repo.redoSession(sessionId: 'sess-wave1', steps: 1);
    expect(redo.redoneTurns, 1);
    expect(redo.restoredFilesCount, 3);
  });

  test('@ / 补全、历史原图按需读取、UNIMPLEMENTED 降级与插件写操作审批', () async {
    final wsRepo = GrpcWorkspaceRepository(loopbackChannel);
    final pluginRepo = GrpcPluginRepository(loopbackChannel);
    final mentions = await wsRepo.completeMention(workspaceRoot: '/repo/verdor', query: 'ask');
    expect(mentions.single.effectiveToken, '@lib/domain/ask.dart');

    final commands = await wsRepo.listCommands(sessionId: 'sess-wave1');
    expect(commands, hasLength(2));
    expect(commands.first.source, ComposerCandidateSource.plugin);
    expect(commands.last.available, isFalse);
    expect(commands.last.unavailableReason, '当前无可恢复步数');

    final externalImg = await wsRepo.readExternalFile(path: '/var/verdor/attachments/arch.png', allowBinaryImage: true);
    expect(externalImg.isBinary, isTrue);
    expect(externalImg.detectedMime, 'image/png');
    expect(externalImg.binaryData, <int>[0x89, 0x50, 0x4E, 0x47]);

    final pending = await pluginRepo.listPendingPluginApprovals(projectId: 'proj-w1');
    expect(pending.single.approvalId, 'plg-appr-9');
    expect(pending.single.actionKindLabel, '修改工作区文件');
    final resolved = await pluginRepo.resolvePluginApproval(approvalId: 'plg-appr-9', approve: true, reason: 'Diff 核验无误');
    expect(resolved.lifecycle, PluginApprovalLifecycle.approved);

    final legacyServer = Server.create(services: const <Service>[]);
    await legacyServer.serve(address: InternetAddress.loopbackIPv4, port: 0);
    final legacyChannel = GrpcChannelFactory.createInsecureLoopbackChannel(port: legacyServer.port!);
    addTearDown(() async { await legacyChannel.shutdown(); await legacyServer.shutdown(); });
    expect(await GrpcWorkspaceRepository(legacyChannel).completeMention(workspaceRoot: '/repo', query: 'a'), isEmpty);
    expect(await GrpcWorkspaceRepository(legacyChannel).listCommands(sessionId: 'sess-1'), isEmpty);
    expect(await GrpcPluginRepository(legacyChannel).listPendingPluginApprovals(projectId: 'p1'), isEmpty);
  });

  test('M04 2.5 MiB 多模态附件与结构化审批/队列 CAS 指令穿透 PureDartE2eeTunnel 往返 SHA-256 零损', () async {
    const dataLen = 2621440; // 2.5 MiB
    const thumbLen = 49152; // 48 KiB
    final imageBytes = _deterministicBytes(dataLen, seed: 73);
    final thumbBytes = _deterministicBytes(thumbLen, seed: 19);
    final expectedDataSha = sha256.convert(imageBytes).toString();
    final expectedThumbSha = sha256.convert(thumbBytes).toString();

    final bridge = await _E2eeRelayBridge.start(grpcPort: grpcServer.port!);
    final tunnel = PureDartE2eeTunnel(daemonId: 'daemon-wave1-e2ee', trustStore: TofuTrustStore(InMemorySecureStorage()));
    await tunnel.connect(
      relayWssUri: bridge.relayWsUri, daemonStaticPubkey: bridge.daemonStaticPubkey,
      expectedPinSha256: sha256.convert(bridge.daemonStaticPubkey).bytes,
    );
    final tunnelChannel = GrpcChannelFactory.createTunnelChannel(tunnel: tunnel);
    addTearDown(() async { await tunnelChannel.shutdown(); await tunnel.close(); await bridge.close(); });

    final e2eeRepo = GrpcSessionRepository(tunnelChannel);
    final draft = ComposerAttachmentDraft(
      id: 'att-2p5m', name: 'architecture_2p5m.png', mimeType: 'image/png',
      kind: MobileAttachmentKind.image, bytes: imageBytes, thumbnailBytes: thumbBytes,
    );
    final deliverAck = await e2eeRepo.deliverTurn(
      sessionId: 'sess-e2ee-m04', clientCmdId: 'cmd-m04-deliver', prompt: '核对架构草图',
      intent: MobileDeliveryIntent.insert, mentions: const <String>['lib/main.dart'], attachments: <ComposerAttachmentDraft>[draft],
    );
    expect(deliverAck.status, commonv1.CommandAckStatus.COMMAND_ACK_STATUS_ACCEPTED);
    final serverAtt = sessionSvc.lastUploadedAttachment!;
    expect(serverAtt.data.length, dataLen);
    expect(serverAtt.thumbnailData.length, thumbLen);
    expect(sha256.convert(serverAtt.data).toString(), expectedDataSha);
    expect(sha256.convert(serverAtt.thumbnailData).toString(), expectedThumbSha);

    // 清空队列时由服务端经同一 E2EE 隧道回传该 2.5 MiB 附件，校验双向加密流往返零损
    final clearResp = await e2eeRepo.clearQueue(sessionId: 'sess-e2ee-m04', clientCmdId: 'cmd-m04-clear');
    final roundTrip = GrpcSessionRepository.mapRestoredTurnAttachment(clearResp.restoredAttachments.single, id: 'restored-1');
    expect(roundTrip.sizeBytes, dataLen);
    expect(sha256.convert(roundTrip.bytes).toString(), expectedDataSha);
    expect(sha256.convert(roundTrip.thumbnailBytes!).toString(), expectedThumbSha);

    await e2eeRepo.resolveApprovalDetailed(
      sessionId: 'sess-e2ee-m04', clientCmdId: 'cmd-m04-appr', approvalId: 'appr-q-9', allow: true,
      updatedInputJson: '{"answers":{"env_target":"prod-hk"}}', selectedValue: 'prod-hk', reason: 'prod-hk', expectedSegmentId: 4,
    );
    expect(sessionSvc.lastResolveCmd?.updatedInputJson, '{"answers":{"env_target":"prod-hk"}}');
    expect(sessionSvc.lastResolveCmd?.selectedValue, 'prod-hk');
    expect(sessionSvc.lastExpectedSegmentId, 4);

    await e2eeRepo.manageDelivery(
      sessionId: 'sess-e2ee-m04', clientCmdId: 'cmd-m04-queue', promoteDeliveryId: 'deliv-42', expectedQueueRevision: 7,
    );
    expect(sessionSvc.lastManageCmd?.promoteDeliveryId, 'deliv-42');
    expect(sessionSvc.lastManageCmd?.hasExpectedQueueRevision(), isTrue);
    expect(sessionSvc.lastManageCmd?.expectedQueueRevision, Int64(7));
  });
}

// ==============================
// 私有测试夹具与进程内 E2EE/gRPC 协议桩
// ==============================

Uint8List _deterministicBytes(int length, {required int seed}) {
  final out = Uint8List(length);
  for (var i = 0, s = seed & 0x7FFFFFFF; i < length; i++) {
    s = (s * 1103515245 + 12345) & 0x7FFFFFFF;
    out[i] = (s >> 16) & 0xFF;
  }
  return out;
}

class _E2eeRelayBridge {
  _E2eeRelayBridge._(this._http, this.daemonStaticPubkey, this._yamuxList);
  final HttpServer _http;
  final List<int> daemonStaticPubkey;
  final List<YamuxSession> _yamuxList;
  Uri get relayWsUri => Uri.parse('ws://127.0.0.1:${_http.port}/bridge/v1/relay/client');

  static Future<_E2eeRelayBridge> start({required int grpcPort}) async {
    final keyPair = await X25519().newKeyPair();
    final pub = (await keyPair.extractPublicKey()).bytes;
    final yamuxList = <YamuxSession>[];
    final http = await HttpServer.bind(InternetAddress.loopbackIPv4, 0);
    http.listen((HttpRequest req) async {
      final ws = await WebSocketTransformer.upgrade(req);
      final responder = await NoiseNkHandshake.createResponder(localStaticKeyPair: keyPair);
      final decrypted = StreamController<List<int>>();
      NoiseTransportPair? pair;
      var sendChain = Future<void>.value();
      var recvChain = Future<void>.value();
      var handshakeDone = false;

      ws.listen((dynamic raw) {
        if (raw is! List<int>) return;
        final frame = Uint8List.fromList(raw);
        if (!handshakeDone) {
          handshakeDone = true;
          recvChain = recvChain.then((_) async {
            await responder.readMessage1(frame);
            final (msg2, activePair) = await responder.writeMessage2();
            pair = activePair;
            ws.add(msg2);
            yamuxList.add(YamuxSession(
              isClient: false,
              incomingBytes: decrypted.stream,
              sendBytes: (Uint8List plain) => sendChain = sendChain.then((_) async {
                for (final c in await activePair.encryptChunks(plain)) {
                  ws.add(c);
                }
              }),
              onIncomingStream: (YamuxStream s) => _bridgeYamuxToTcp(s, grpcPort),
            ));
          });
          return;
        }
        recvChain = recvChain.then((_) async {
          final plain = await pair!.decryptFrame(frame);
          if (!decrypted.isClosed) decrypted.add(plain);
        });
      }, onDone: () => unawaited(decrypted.close()));
    });
    return _E2eeRelayBridge._(http, pub, yamuxList);
  }

  static void _bridgeYamuxToTcp(YamuxStream stream, int grpcPort) {
    final tcpFuture = Socket.connect(InternetAddress.loopbackIPv4, grpcPort);
    var writeChain = Future<void>.value();
    stream.incoming.listen(
      (List<int> chunk) => writeChain = writeChain.then((_) async => (await tcpFuture).add(chunk)),
      onDone: () => writeChain = writeChain.then((_) async {
        final tcp = await tcpFuture;
        await tcp.flush();
        await tcp.close();
      }),
    );
    unawaited(tcpFuture.then((Socket tcp) => tcp.listen(stream.add, onDone: () => unawaited(stream.close()))));
  }

  Future<void> close() async {
    for (final y in _yamuxList) { await y.close(); }
    await _http.close(force: true);
  }
}

class _Wave1SessionService extends sessionv1.SessionServiceBase {
  bool lastIncludeFileList = false;
  bool lastRollbackForce = false;
  int lastExpectedSegmentId = 0;
  sessionv1.TurnAttachment? lastUploadedAttachment;
  sessionv1.ResolveApprovalCommand? lastResolveCmd;
  sessionv1.ManageDeliveryCommand? lastManageCmd;

  @override
  Stream<sessionv1.CreateSessionStreamFrame> createSessionStream(ServiceCall c, sessionv1.CreateSessionRequest r) async* {
    yield sessionv1.CreateSessionStreamFrame(step: sessionv1.BootstrapStepEvent(
      phase: 'validate_workspace', status: sessionv1.BootstrapStepStatus.BOOTSTRAP_STEP_STATUS_COMPLETED,
    ));
    if (r.providerId == 'codex-need-login') {
      yield sessionv1.CreateSessionStreamFrame(authRequired: sessionv1.BootstrapAuthRequiredEvent(
        providerId: 'codex', providerName: 'OpenAI Codex', reason: '请先登录引擎账号',
      ));
      return;
    }
    yield sessionv1.CreateSessionStreamFrame(ready: sessionv1.BootstrapReadyEvent(
      session: sessionv1.SessionSummary(sessionId: 'sess-stream-ready-1', workspaceRoot: r.workspaceRoot, title: r.title),
    ));
  }

  @override
  Future<sessionv1.ListSessionMessagesResponse> listSessionMessages(ServiceCall c, sessionv1.ListSessionMessagesRequest r) async =>
      sessionv1.ListSessionMessagesResponse(hasMore: true, oldestSeq: Int64(31), messages: <sessionv1.StoredMessage>[
        sessionv1.StoredMessage(messageId: 'm-31', seq: Int64(31), role: sessionv1.MessageRole.MESSAGE_ROLE_USER,
          blocks: <sessionv1.ContentBlock>[sessionv1.ContentBlock(text: sessionv1.TextContentBlock(text: '历史提问'))]),
        sessionv1.StoredMessage(messageId: 'm-32', seq: Int64(32), role: sessionv1.MessageRole.MESSAGE_ROLE_ASSISTANT,
          blocks: <sessionv1.ContentBlock>[sessionv1.ContentBlock(text: sessionv1.TextContentBlock(text: '历史回答'))]),
      ]);

  @override
  Future<sessionv1.ListTurnCheckpointsResponse> listTurnCheckpoints(ServiceCall c, sessionv1.ListTurnCheckpointsRequest r) async {
    lastIncludeFileList = r.includeFileList;
    return sessionv1.ListTurnCheckpointsResponse(
      hasExternalUncommittedDrift: true, externalDriftFiles: <String>['lib/app/bootstrap.dart'],
      checkpoints: <sessionv1.TurnCheckpointSummary>[sessionv1.TurnCheckpointSummary(
        turnId: 'turn-7', turnSeq: Int64(7), canRollbackConversation: true, canRollbackFiles: true,
        files: <sessionv1.CheckpointFileChange>[
          sessionv1.CheckpointFileChange(mountKey: 'docs', mountAlias: 'VerdorDocument', path: 'README.md', additions: 4),
        ],
      )],
    );
  }

  @override
  Future<sessionv1.GetTurnCheckpointDiffResponse> getTurnCheckpointDiff(ServiceCall c, sessionv1.GetTurnCheckpointDiffRequest r) async =>
      sessionv1.GetTurnCheckpointDiffResponse(unifiedDiff: '--- a/${r.relativePath}\n+++ b/${r.relativePath}\n@@ -1 +1,2 @@\n+Wave 1 验收通过\n');

  @override
  Future<sessionv1.RollbackSessionResponse> rollbackSession(ServiceCall c, sessionv1.RollbackSessionRequest r) async {
    lastRollbackForce = r.force;
    return sessionv1.RollbackSessionResponse(rolledBackTurns: 2, seq: Int64(25));
  }

  @override
  Future<sessionv1.RedoSessionResponse> redoSession(ServiceCall c, sessionv1.RedoSessionRequest r) async =>
      sessionv1.RedoSessionResponse(redoneTurns: r.steps, restoredFilesCount: 3, seq: Int64(26));

  @override
  Future<sessionv1.SendSessionCommandResponse> sendSessionCommand(ServiceCall c, sessionv1.SendSessionCommandRequest r) async {
    lastExpectedSegmentId = r.expectedSegmentId.toInt();
    if (r.hasDeliverTurn() && r.deliverTurn.content.attachments.isNotEmpty) {
      lastUploadedAttachment = r.deliverTurn.content.attachments.single;
    } else if (r.hasResolveApproval()) {
      lastResolveCmd = r.resolveApproval;
    } else if (r.hasManageDelivery()) {
      lastManageCmd = r.manageDelivery;
    } else if (r.hasClearQueue() && lastUploadedAttachment != null) {
      return sessionv1.SendSessionCommandResponse(
        status: commonv1.CommandAckStatus.COMMAND_ACK_STATUS_ACCEPTED,
        restoredAttachments: <sessionv1.TurnAttachment>[lastUploadedAttachment!],
      );
    }
    return sessionv1.SendSessionCommandResponse(status: commonv1.CommandAckStatus.COMMAND_ACK_STATUS_ACCEPTED, seq: Int64(50));
  }

  @override
  dynamic noSuchMethod(Invocation invocation) => super.noSuchMethod(invocation);
}

class _Wave1WorkspaceService extends wsv1.WorkspaceServiceBase {
  @override
  Future<wsv1.CompleteMentionResponse> completeMention(ServiceCall c, wsv1.CompleteMentionRequest r) async =>
      wsv1.CompleteMentionResponse(candidates: <wsv1.MentionCandidate>[wsv1.MentionCandidate(path: 'lib/domain/ask.dart', label: 'ask.dart', score: 0.98)]);
  @override
  Future<wsv1.ListCommandsResponse> listCommands(ServiceCall c, wsv1.ListCommandsRequest r) async =>
      wsv1.ListCommandsResponse(commands: <commonpb.SlashCommandInfo>[
        commonpb.SlashCommandInfo(name: 'pr-review', available: true, source: 'plugin'),
        commonpb.SlashCommandInfo(name: 'redo', available: false, unavailableReason: '当前无可恢复步数'),
      ]);
  @override
  Future<wsv1.ReadExternalFileResponse> readExternalFile(ServiceCall c, wsv1.ReadExternalFileRequest r) async =>
      wsv1.ReadExternalFileResponse(isBinary: r.allowBinaryImage, detectedMime: 'image/png', binaryData: const <int>[0x89, 0x50, 0x4E, 0x47], totalBytes: Int64(4));
  @override
  dynamic noSuchMethod(Invocation invocation) => super.noSuchMethod(invocation);
}

class _Wave1PluginService extends pluginv1.PluginServiceBase {
  @override
  Future<pluginv1.ListPendingPluginApprovalsResponse> listPendingPluginApprovals(ServiceCall c, pluginv1.ListPendingPluginApprovalsRequest r) async =>
      pluginv1.ListPendingPluginApprovalsResponse(approvals: <pluginv1.PluginActionApprovalInfo>[
        pluginv1.PluginActionApprovalInfo(
          approvalId: 'plg-appr-9', pluginId: 'verdor-github', pluginDisplayName: 'GitHub 协作',
          actionKind: 'workspace_edit', targetSummary: 'lib/main.dart', projectId: r.projectId,
          state: pluginv1.PluginActionApprovalState.PLUGIN_ACTION_APPROVAL_STATE_PENDING,
        ),
      ]);
  @override
  Future<pluginv1.ResolvePluginApprovalResponse> resolvePluginApproval(ServiceCall c, pluginv1.ResolvePluginApprovalRequest r) async =>
      pluginv1.ResolvePluginApprovalResponse(approval: pluginv1.PluginActionApprovalInfo(
        approvalId: r.approvalId, pluginId: 'verdor-github', actionKind: 'workspace_edit', reason: r.reason,
        state: r.approve ? pluginv1.PluginActionApprovalState.PLUGIN_ACTION_APPROVAL_STATE_APPROVED : pluginv1.PluginActionApprovalState.PLUGIN_ACTION_APPROVAL_STATE_DENIED,
      ));
  @override
  dynamic noSuchMethod(Invocation invocation) => super.noSuchMethod(invocation);
}
