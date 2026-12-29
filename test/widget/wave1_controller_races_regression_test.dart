/// Wave 1 Carbon 审计控制器竞态、跨会话审批隔离、断线重连幂等对账与 `SubSession` 门控回归测试。
///
/// 依据 `design/0044`、`design/0083`、`design/0093`、`design/0096`、`spec/0003`（单文件 `<= 400` 行，零 `.skip`）与 `spec/0007`：
/// - 验证 `NoticeFrame.approvalPending` 轻量骨架门禁、跨会话审批零越界盲批，以及同 `approvalId`
///   完整 `SessionServerFrame.approvalRequested` 到达后的原位多题问卷升级与防降级保护；
/// - 验证 `deliverTurn` 遭遇 `GrpcError.unavailable` 后跨断线置空与切会话重连保留 `inFlightCommands`，
///   经 `GetSessionCommandResult` 在 `notFound` 下携带 `expectedSegmentId` 原 ID 补发、在 `FAILED` 下无损恢复文本与附件；
/// - 验证 `AI_MANAGED` 只读输入舱提示栏与 `+` 菜单隐藏回退项，以及运行态 `USER_TAKEN_OVER`
///   勾选「同时中断当前正在生成的回复」提交 `ReleaseSessionControlCommand.interruptIfRunning == true` 闭环。
library;

import 'dart:convert';
import 'dart:io';
import 'dart:typed_data';

import 'package:fixnum/fixnum.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:grpc/grpc.dart' as grpc;
import 'package:verdor_mobile/core/gen/verdor/core/v1/common.pbenum.dart' as commonv1;
import 'package:verdor_mobile/core/gen/verdor/core/v1/notice.pb.dart' as noticev1;
import 'package:verdor_mobile/core/gen/verdor/core/v1/session.pbgrpc.dart' as sessionv1;
import 'package:verdor_mobile/data/grpc_mobile_repositories.dart';
import 'package:verdor_mobile/data/mobile_repositories.dart';
import 'package:verdor_mobile/domain/approval/approval_models.dart';
import 'package:verdor_mobile/domain/session/subagent_models.dart';
import 'package:verdor_mobile/domain/timeline/timeline_models.dart';
import 'package:verdor_mobile/features/chat/chat_composer_bar.dart';
import 'package:verdor_mobile/features/chat/conversation_stage_view.dart';
import 'package:verdor_mobile/features/state/session_delivery_state.dart';
import 'package:verdor_mobile/features/state/subagent_inspector_state.dart';
import 'package:verdor_mobile/features/workspace_state.dart';
import 'package:verdor_mobile/platform/platform_ports.dart';
import 'package:verdor_mobile/transport/grpc_channel_factory.dart';
import 'package:verdor_mobile/ui/renderers/composer_attachment_strip.dart';
import 'package:verdor_mobile/ui/theme/paper_ink_tokens.dart';

void main() {
  testWidgets('NoticeFrame.approvalPending -> approvalRequested 原位升级与跨会话审批隔离', (tester) async {
    _configurePhoneViewport(tester);
    await tester.runAsync(() async {
      final rig = await _RaceLoopbackRig.start(
        MobileWorkspaceState(
          isBootstrapping: false, connectionStatus: DeviceConnectionStatus.connected,
          activeSessionId: 'sess-cur', activeSegmentId: 7,
          sessions: <SessionSummary>[_summary('sess-cur', '当前主对话', seg: 7), _summary('sess-other', '后台独立会话', seg: 2)],
          timeline: const <TimelineItem>[UserMessageItem(seq: 1, id: 'u1', text: '准备发布数据库变更')],
        ),
      );
      try {
        await _pumpRig(tester, rig, _stageView('sess-cur'));
        final wsNotifier = rig.container.read(mobileWorkspaceProvider.notifier);

        // 1. 其他无关会话的轻量 Notice：全局待审批计数增长，但绝不越界出现在当前会话 DockedRimTray。
        wsNotifier.applyNoticeFrameForTesting(_pendingNotice(1, 'appr-bg-other', 'sess-other', 'bash', summary: '后台无关会话清理脚本'));
        await tester.pump();
        expect(rig.container.read(mobileWorkspaceProvider).pendingApprovalCount, 1);
        expect(find.textContaining('后台无关会话清理脚本'), findsNothing);
        expect(_byKey('rim_deny_appr-bg-other'), findsNothing);

        // 2. 当前会话轻量 Notice：仅显示同步中保护态与拒绝按钮，无盲批放行按钮且零原始工具名泄露。
        wsNotifier.applyNoticeFrameForTesting(
          _pendingNotice(2, 'appr-q-up', 'sess-cur', 'AskUserQuestion', kind: 'question', summary: '请确认主库容灾方案'),
        );
        await tester.pump();
        final skeleton = rig.container.read(mobileWorkspaceProvider).approvals.firstWhere((a) => a.approvalId == 'appr-q-up');
        expect((skeleton.isLightweightNotice, skeleton.requiresBiometric, skeleton.disallowAllowAlways), (true, true, true));
        expect(find.text('正在同步完整确认内容…'), findsOneWidget);
        expect(_byKey('rim_allow_appr-q-up'), findsNothing);
        expect(find.textContaining('AskUserQuestion'), findsNothing);

        // 3. 完整 AskUserQuestion approvalRequested 帧到达：原位升级为完整多题问卷卡，且晚到重复 Notice 不降级。
        wsNotifier.applySessionFrameForTesting(
          'sess-cur',
          sessionv1.SessionServerFrame(
            sessionId: 'sess-cur', seq: Int64(3),
            approvalRequested: sessionv1.ApprovalRequestedEvent(
              approval: sessionv1.PendingApproval(
                approvalId: 'appr-q-up', sessionId: 'sess-cur', toolName: 'AskUserQuestion', supportsRewrite: true,
                inputJson: jsonEncode(<String, Object?>{
                  'questions': <Map<String, Object?>>[
                    <String, Object?>{'header': '拓扑', 'question': '请选择主库容灾拓扑', 'multiSelect': false, 'options': <String>['同城双活 (Recommended)', '异地冷备']},
                    <String, Object?>{'header': '快照', 'question': '需开启哪些备份策略？', 'multiSelect': true, 'options': <String>['小时级增量', '每日全量']},
                  ],
                }),
              ),
            ),
          ),
        );
        wsNotifier.applyNoticeFrameForTesting(_pendingNotice(3, 'appr-q-up', 'sess-cur', 'AskUserQuestion'));
        await tester.pump();
        final upgraded = rig.container.read(mobileWorkspaceProvider).approvals.where((a) => a.approvalId == 'appr-q-up').single;
        expect((upgraded.isLightweightNotice, upgraded.kind), (false, MobileApprovalKind.askUserQuestion));
        expect(find.text('正在同步完整确认内容…'), findsNothing);
        expect(find.text('请选择主库容灾拓扑'), findsOneWidget);

        await tester.tap(find.text('同城双活'));
        await tester.pump();
        await tester.tap(find.text('小时级增量'));
        await tester.pump();
        await tester.tap(_byKey('blocking_question_submit_appr-q-up'));
        await _pumpUntil(tester, () => rig.service.lastResolvedApproval != null);
        expect(rig.service.lastExpectedSegmentId, 7);
        final answers = (jsonDecode(rig.service.lastResolvedApproval!.updatedInputJson) as Map<String, dynamic>)['answers'] as Map<String, dynamic>;
        expect(answers['请选择主库容灾拓扑'], '同城双活');
        expect(answers['需开启哪些备份策略？'], '小时级增量');
      } finally {
        await _teardownRig(tester, rig);
      }
    });
  });

  testWidgets('弱网 unavailable -> 断线置空与切会话重连 -> reconcileUncertainCommands 幂等补发与失败草稿恢复', (tester) async {
    _configurePhoneViewport(tester);
    await tester.runAsync(() async {
      final rig = await _RaceLoopbackRig.start(
        MobileWorkspaceState(
          isBootstrapping: false, connectionStatus: DeviceConnectionStatus.connected,
          activeSessionId: 'sess-net-1', activeSegmentId: 4,
          sessions: <SessionSummary>[_summary('sess-net-1', '弱网幂等会话', seg: 4), _summary('sess-net-2', '另一会话', seg: 8)],
        ),
      );
      try {
        await _pumpRig(
          tester, rig,
          ChatComposerBar(tokens: VerdorThemeTokens.qinqiLight, sessionId: 'sess-net-1', onOpenWorkspace: () {}, onOpenRollback: () {}),
        );
        final delivery = rig.container.read(sessionDeliveryProvider.notifier);

        // 1. 首轮发送遭遇 unavailable：保留带 expectedSegmentId(4) 的 uncertainAfterTransportError 在途记录。
        rig.service.failNextDeliverUnavailable = true;
        expect(await delivery.submitComposerTurn('核对弱网重连原 ID 幂等补发'), isTrue);
        await tester.pump();
        final firstCmdId = rig.container.read(sessionDeliveryProvider).inFlightCommands.keys.single;
        expect(rig.container.read(sessionDeliveryProvider).inFlightCommands[firstCmdId]!.expectedSegmentId, 4);

        // 2. 断线置空会话 + 切换其他会话：未发送草稿附件隔离清空，但 inFlightCommands 全程不丢。
        delivery.addPickedPayloads(<PickedMediaPayload>[PickedMediaPayload(fileName: 'temp.png', mimeType: 'image/png', bytes: _k1x1Png)]);
        expect(rig.container.read(sessionDeliveryProvider).attachments, hasLength(1));
        rig.ws.patchState((s) => s.copyWith(connectionStatus: DeviceConnectionStatus.reconnecting, activeSessionId: ''));
        await tester.pump();
        expect(rig.container.read(sessionDeliveryProvider).attachments, isEmpty);
        expect(rig.container.read(sessionDeliveryProvider).inFlightCommands.containsKey(firstCmdId), isTrue);

        rig.ws.patchState((s) => s.copyWith(activeSessionId: 'sess-net-2'));
        await tester.pump();
        expect(rig.container.read(sessionDeliveryProvider).inFlightCommands.containsKey(firstCmdId), isTrue);

        // 3. 重连完成且服务端返回 notFound：携带最新 expectedSegmentId(6) 与原 clientCmdId 安全补发一次。
        rig.service.commandResultFound = false;
        rig.ws.patchState((s) => s.copyWith(
          activeSessionId: 'sess-net-1', activeSegmentId: 6,
          sessions: <SessionSummary>[_summary('sess-net-1', '弱网幂等会话', seg: 6)],
          connectionStatus: DeviceConnectionStatus.connected,
        ));
        await _pumpUntil(tester, () => rig.container.read(sessionDeliveryProvider).inFlightCommands.isEmpty);
        expect(rig.service.replayedClientCmdIds, contains(firstCmdId));
        expect(rig.service.lastDeliverExpectedSegmentId, 6);

        // 4. 第二轮模拟服务端落库为 FAILED：重连对账后自动将长文本与多模态附件无损恢复到草稿槽。
        delivery.addPickedPayloads(<PickedMediaPayload>[PickedMediaPayload(fileName: 'arch.png', mimeType: 'image/png', bytes: _k1x1Png)]);
        rig.service.failNextDeliverUnavailable = true;
        await delivery.submitComposerTurn('失败后需无损回填的正文与图片');
        await tester.pump();
        expect(rig.container.read(sessionDeliveryProvider).inFlightCommands, hasLength(1));

        rig.service.commandResultFound = true;
        rig.service.commandResultOpState = sessionv1.CommandOperationState.COMMAND_OPERATION_STATE_FAILED;
        rig.ws.patchState((s) => s.copyWith(connectionStatus: DeviceConnectionStatus.reconnecting));
        await tester.pump();
        rig.ws.patchState((s) => s.copyWith(connectionStatus: DeviceConnectionStatus.connected));
        await _pumpUntil(tester, () => rig.container.read(sessionDeliveryProvider).inFlightCommands.isEmpty);
        await tester.pump();

        expect(find.byType(ComposerAttachmentStrip), findsOneWidget);
        expect(rig.container.read(sessionDeliveryProvider).attachments.single.name, 'arch.png');
        expect(tester.widget<EditableText>(find.byType(EditableText)).controller.text, '失败后需无损回填的正文与图片');
        expect(find.textContaining('gRPC Error'), findsNothing);
      } finally {
        await _teardownRig(tester, rig);
      }
    });
  });

  testWidgets('AI_MANAGED 只读输入门控、+ 菜单隐藏回退项与运行态 interrupt_if_running 交还托管闭环', (tester) async {
    _configurePhoneViewport(tester);
    await tester.runAsync(() async {
      final rig = await _RaceLoopbackRig.start(
        MobileWorkspaceState(
          isBootstrapping: false, connectionStatus: DeviceConnectionStatus.connected,
          activeSessionId: 'sub-sess-9', activeSegmentId: 5, activeTurnRunning: true, redoCount: 2,
          sessions: <SessionSummary>[
            _summary('sub-sess-9', '架构迁移子对话', seg: 5, controlMode: MobileSessionControlMode.aiManaged, parentSessionId: 'sess-main-1'),
          ],
          timeline: const <TimelineItem>[AssistantMarkdownItem(seq: 1, id: 'a1', markdown: '正在自动核查迁移脚本依赖…')],
        ),
      );
      try {
        await _pumpRig(tester, rig, _stageView('sub-sess-9'));

        // 1. AI_MANAGED 态下输入舱呈现只读托管提示栏，无 EditableText，且 + 菜单隐藏回退与恢复回退项。
        expect(_byKey('chat_composer_ai_managed_bar'), findsOneWidget);
        expect(find.text('当前子对话正由上级智能体自动协同推进，接管后即可输入发言'), findsOneWidget);
        expect(find.byType(EditableText), findsNothing);

        await tester.tap(_byKey('chat_plus_button'));
        await tester.pump(const Duration(milliseconds: 240));
        expect(find.text('打开工作区'), findsOneWidget);
        expect(find.text('回退检查点'), findsNothing);
        expect(find.text('恢复上次回退'), findsNothing);
        await tester.tapAt(const Offset(10, 10));
        await tester.pump(const Duration(milliseconds: 240));

        // 2. 点击输入舱「立即接管」解锁发言，随后在 activeTurnRunning: true 下点击「交还智能体托管」->「中断并交还托管」。
        await tester.tap(_byKey('chat_composer_takeover_button'));
        await _pumpUntil(tester, () => rig.container.read(subagentInspectorProvider).activeControlBanner.isUserTakenOver);
        expect(rig.service.lastTakeoverInterrupt, isFalse);
        expect(find.byType(EditableText), findsOneWidget);

        await tester.tap(_byKey('subsession_release_button'));
        await tester.pump(const Duration(milliseconds: 240));
        expect(find.text('同时中断当前正在生成的回复'), findsOneWidget);
        expect(find.text('中断并交还托管'), findsOneWidget);

        await tester.enterText(find.byType(EditableText).last, '已补充连接池上限配置，请中断旧轮重新生成');
        await tester.pump();
        await tester.tap(_byKey('subsession_confirm_release_button'));
        await _pumpUntil(tester, () => rig.container.read(subagentInspectorProvider).activeControlBanner.isAiManaged);

        expect(rig.service.lastReleaseInterruptIfRunning, isTrue);
        expect(rig.service.lastReleaseHandbackNote, '已补充连接池上限配置，请中断旧轮重新生成');
        expect(rig.service.lastExpectedSegmentId, 5);
        expect(_byKey('chat_composer_ai_managed_bar'), findsOneWidget);
      } finally {
        await _teardownRig(tester, rig);
      }
    });
  });
}

// ==============================
// 私有纯 widgets 舞台包装与进程内真实 Loopback gRPC 夹具
// ==============================

final Uint8List _k1x1Png = base64Decode(
  'iVBORw0KGgoAAAANSUhEUgAAAAEAAAABCAQAAAC1HAwCAAAAC0lEQVR42mNkYAAAAAYAAjCB0C8AAAAASUVORK5CYII=',
);

Finder _byKey(String key) => find.byKey(ValueKey<String>(key));

noticev1.NoticeFrame _pendingNotice(
  int id, String approvalId, String sessionId, String toolName, {String kind = '', String summary = ''}
) => noticev1.NoticeFrame(
  noticeId: Int64(id),
  approvalPending: noticev1.ApprovalPendingNotice(
    approvalId: approvalId, sessionId: sessionId, toolName: toolName, interactionKind: kind, summary: summary,
  ),
);

Widget _stageView(String sid) => ConversationStageView(
  tokens: VerdorThemeTokens.qinqiLight, sessionId: sid,
  onOpenSidebar: () {}, onOpenWorkspace: () {}, onOpenWorkspaceFile: (_) {}, onStartWelcome: () {},
);

SessionSummary _summary(
  String id, String title, {required int seg, MobileSessionControlMode controlMode = MobileSessionControlMode.userStandard, String parentSessionId = ''}
) => SessionSummary(
  sessionId: id, projectName: 'VerdorMobile', branchName: 'main', deviceId: 'dev-race-1',
  workspaceRoot: '/repo/verdor', title: title, subtitle: 'claude-sonnet-4', timeLabel: '刚刚',
  controlMode: controlMode, parentSessionId: parentSessionId, activeSegmentId: seg,
);

void _configurePhoneViewport(WidgetTester tester) {
  tester.view.physicalSize = const Size(390, 844);
  tester.view.devicePixelRatio = 1.0;
  addTearDown(tester.view.reset);
}

Future<void> _pumpRig(WidgetTester tester, _RaceLoopbackRig rig, Widget child) async {
  const t = VerdorThemeTokens.qinqiLight;
  await tester.pumpWidget(UncontrolledProviderScope(
    container: rig.container,
    child: WidgetsApp(
      color: t.primary, home: VerdorThemeScope(tokens: t, child: child),
      pageRouteBuilder: <T>(RouteSettings s, WidgetBuilder b) => PageRouteBuilder<T>(settings: s, pageBuilder: (c, _, _) => b(c)),
    ),
  ));
  await tester.pump();
}

Future<void> _pumpUntil(WidgetTester tester, bool Function() predicate) async {
  for (var i = 0; i < 40 && !predicate(); i++) {
    await Future<void>.delayed(const Duration(milliseconds: 20));
    await tester.pump(const Duration(milliseconds: 30));
  }
  await tester.pump();
}

Future<void> _teardownRig(WidgetTester tester, _RaceLoopbackRig rig) async {
  await tester.pumpWidget(const SizedBox.shrink());
  await tester.pump();
  await rig.dispose();
}

class _RaceLoopbackRig {
  _RaceLoopbackRig._(this.server, this.channel, this.service, this.ws, this.container);
  final grpc.Server server;
  final grpc.ClientChannel channel;
  final _RaceSessionService service;
  final _MutableLoopbackWorkspaceNotifier ws;
  final ProviderContainer container;

  static Future<_RaceLoopbackRig> start(MobileWorkspaceState seed) async {
    final service = _RaceSessionService();
    final server = grpc.Server.create(services: <grpc.Service>[service]);
    await server.serve(address: InternetAddress.loopbackIPv4, port: 0);
    final channel = GrpcChannelFactory.createInsecureLoopbackChannel(port: server.port!);
    final repo = GrpcSessionRepository(channel);
    late _MutableLoopbackWorkspaceNotifier wsNotifier;
    final container = ProviderContainer(overrides: [
      sessionRepositoryFactoryProvider.overrideWithValue((_) => repo),
      mobileWorkspaceProvider.overrideWith(() => wsNotifier = _MutableLoopbackWorkspaceNotifier(seed, repo)),
    ]);
    container.read(mobileWorkspaceProvider);
    return _RaceLoopbackRig._(server, channel, service, wsNotifier, container);
  }

  Future<void> dispose() async {
    container.dispose();
    try { await channel.terminate(); } catch (_) {}
    await server.shutdown().timeout(const Duration(milliseconds: 300), onTimeout: () {});
  }
}

class _MutableLoopbackWorkspaceNotifier extends MobileWorkspaceNotifier {
  _MutableLoopbackWorkspaceNotifier(this._seed, this._repo);
  final MobileWorkspaceState _seed;
  final GrpcSessionRepository _repo;
  @override GrpcSessionRepository? get activeSessionRepo => _repo;
  @override MobileWorkspaceState build() => _seed;
  void patchState(MobileWorkspaceState Function(MobileWorkspaceState) fn) => state = fn(state);
  @override Future<void> syncLiveActivity({bool enabled = true}) async {}
  @override Future<void> markSessionRead(String sessionId, {int? latestSeq}) async {}
}

class _RaceSessionService extends sessionv1.SessionServiceBase {
  bool failNextDeliverUnavailable = false;
  bool commandResultFound = false;
  sessionv1.CommandOperationState commandResultOpState = sessionv1.CommandOperationState.COMMAND_OPERATION_STATE_COMPLETED;
  int lastExpectedSegmentId = 0;
  int lastDeliverExpectedSegmentId = 0;
  final List<String> replayedClientCmdIds = <String>[];
  sessionv1.ResolveApprovalCommand? lastResolvedApproval;
  bool? lastTakeoverInterrupt;
  bool? lastReleaseInterruptIfRunning;
  String? lastReleaseHandbackNote;

  @override
  Future<sessionv1.GetSessionCommandResultResponse> getSessionCommandResult(
    grpc.ServiceCall call, sessionv1.GetSessionCommandResultRequest request,
  ) async => sessionv1.GetSessionCommandResultResponse(
    found: commandResultFound, status: commonv1.CommandAckStatus.COMMAND_ACK_STATUS_ACCEPTED,
    operationState: commandResultOpState, message: 'engine turn failed',
  );

  @override
  Future<sessionv1.SendSessionCommandResponse> sendSessionCommand(
    grpc.ServiceCall call, sessionv1.SendSessionCommandRequest request,
  ) async {
    lastExpectedSegmentId = request.expectedSegmentId.toInt();
    if (request.hasDeliverTurn()) {
      if (failNextDeliverUnavailable) {
        failNextDeliverUnavailable = false;
        throw const grpc.GrpcError.unavailable('link dropped');
      }
      lastDeliverExpectedSegmentId = request.expectedSegmentId.toInt();
      replayedClientCmdIds.add(request.clientCmdId);
    }
    if (request.hasResolveApproval()) lastResolvedApproval = request.resolveApproval;
    if (request.hasTakeoverSession()) lastTakeoverInterrupt = request.takeoverSession.interruptActiveTurn;
    if (request.hasReleaseSessionControl()) {
      lastReleaseInterruptIfRunning = request.releaseSessionControl.interruptIfRunning;
      lastReleaseHandbackNote = request.releaseSessionControl.handbackNote;
    }
    return sessionv1.SendSessionCommandResponse(
      status: commonv1.CommandAckStatus.COMMAND_ACK_STATUS_ACCEPTED, seq: Int64(10),
    );
  }

  @override
  dynamic noSuchMethod(Invocation invocation) => super.noSuchMethod(invocation);
}
