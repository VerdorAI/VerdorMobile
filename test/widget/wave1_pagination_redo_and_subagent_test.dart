/// Wave 1 零跳动向上历史分页、两阶段检查点单文件 Diff 回退重做、子代理独立抽屉与 `SubSession` 四态接管组件测试。
///
/// 依据 `design/0083`、`design/0096`、`plan/0101`、`spec/0003`（单文件 `<= 400` 行，零 `.skip`）与 `spec/0007`：
/// - 验证 [ConversationStageView] 基于 `CustomScrollView(center:)` 向上加载 `olderTimeline` 时原视口锚点 `0.0 px` 零跳动；
/// - 在琴漆朱批 × 月下竹影明暗四态下验证 [RollbackSelectorRenderer] 外部漂移提示、按需单文件 Diff、`force` 门控与 `/redo`；
/// - 验证 [SubagentInspectorRenderer] 运行中状态徽标、折叠思考摘要、协作通信记录、独立时间线与停止按钮显隐；
/// - 结合进程内真实 Loopback `SessionServiceBase` 验证 [SubSessionControlBanner] `AI_MANAGED ⇄ USER_TAKEN_OVER` 接管与交还闭环。
library;

import 'dart:async';
import 'dart:io';

import 'package:fixnum/fixnum.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:grpc/grpc.dart';
import 'package:verdor_mobile/core/gen/verdor/core/v1/common.pbenum.dart' as commonv1;
import 'package:verdor_mobile/core/gen/verdor/core/v1/session.pbgrpc.dart' as sessionv1;
import 'package:verdor_mobile/data/grpc_mobile_repositories.dart';
import 'package:verdor_mobile/data/mobile_repositories.dart';
import 'package:verdor_mobile/domain/sdui/sdui_models.dart';
import 'package:verdor_mobile/domain/session/checkpoint_diff_models.dart';
import 'package:verdor_mobile/domain/session/subagent_models.dart';
import 'package:verdor_mobile/domain/timeline/timeline_models.dart';
import 'package:verdor_mobile/features/chat/conversation_stage_view.dart';
import 'package:verdor_mobile/features/chat/subsession_control_banner.dart';
import 'package:verdor_mobile/features/state/session_delivery_state.dart';
import 'package:verdor_mobile/features/state/subagent_inspector_state.dart';
import 'package:verdor_mobile/features/workspace_state.dart';
import 'package:verdor_mobile/transport/grpc_channel_factory.dart';
import 'package:verdor_mobile/ui/renderers/rollback_selector_renderer.dart';
import 'package:verdor_mobile/ui/renderers/subagent_inspector_renderer.dart';
import 'package:verdor_mobile/ui/theme/paper_ink_tokens.dart';

void main() {
  testWidgets('ConversationStageView 向上分页加载历史消息时保持锚点 0.0 px 绝对零跳动', (tester) async {
    _configurePhoneViewport(tester);
    await tester.runAsync(() async {
      final rig = await _LoopbackSessionRig.start(_pagedSeedState());
      try {
        await _pumpRigStage(tester, rig, VerdorThemeTokens.qinqiLight, _emptyStageView());
        final scrollCtrl = tester.widget<CustomScrollView>(find.byKey(const ValueKey<String>('chat_timeline_scroll_view'))).controller!;
        expect(scrollCtrl.position.minScrollExtent, lessThan(-20.0));
        expect(scrollCtrl.position.maxScrollExtent, greaterThan(120.0));

        // 滚至顶沿负向区域自动触发向上分页，在分页回包前记录主时间线首条消息屏幕 dy 锚点。
        rig.service.holdOlderPage = Completer<void>();
        scrollCtrl.jumpTo(scrollCtrl.position.minScrollExtent);
        await tester.pump();
        final anchorFinder = find.byKey(const ValueKey<String>('main_tl_m11'));
        expect(anchorFinder, findsOneWidget);
        expect(find.byKey(const ValueKey<String>('older_tl_m10')), findsNothing);
        final dyBefore = tester.getTopLeft(anchorFinder).dy;

        rig.service.holdOlderPage!.complete();
        await _pumpUntil(tester, () => rig.container.read(mobileWorkspaceProvider).olderTimeline.isNotEmpty);
        expect(rig.service.observedBeforeSeqs, equals(<int>[11]));
        expect(find.byKey(const ValueKey<String>('older_tl_m10')), findsOneWidget);
        expect(tester.getTopLeft(anchorFinder).dy - dyBefore, equals(0.0));
      } finally {
        await _teardownRig(tester, rig);
      }
    });
  });

  testWidgets('RollbackSelectorRenderer 四态主题下外部漂移门控、多挂载单文件 Diff 与恢复上次回退', (tester) async {
    const allThemes = <VerdorThemeTokens>[
      VerdorThemeTokens.qinqiLight, VerdorThemeTokens.qinqiDark, VerdorThemeTokens.moonLight, VerdorThemeTokens.moonDark,
    ];
    const snapshot = SessionCheckpointsSnapshot(
      hasExternalUncommittedDrift: true, externalDriftFiles: <String>['VerdorDocument/README.md'],
      checkpoints: <TurnCheckpointItem>[
        TurnCheckpointItem(
          turnId: 'turn-2', turnSeq: 2, canRollbackConversation: true, canRollbackFiles: true,
          cumulativeFilesChanged: 1, cumulativeAdditions: 3, cumulativeDeletions: 1,
          files: <CheckpointFileChangeItem>[
            CheckpointFileChangeItem(mountKey: 'docs', mountAlias: 'VerdorDocument', path: 'README.md', additions: 3, deletions: 1),
          ],
        ),
      ],
    );

    for (final theme in allThemes) {
      var diffPreviews = <String, CheckpointFileDiffPreview>{};
      (String, String, String)? loadedDiffArgs;
      (String, RollbackMode, bool)? confirmedArgs;
      var redoTapped = 0;

      await _pumpHost(
        tester, theme, key: ValueKey<String>('rb_${theme.palette.name}_${theme.brightness.name}'),
        child: StatefulBuilder(builder: (_, setHostState) => RollbackSelectorRenderer(
          tokens: theme, checkpointsSnapshot: snapshot, diffPreviews: diffPreviews, redoCount: 2,
          onLoadFileDiff: (turnId, mountKey, relativePath) {
            loadedDiffArgs = (turnId, mountKey, relativePath);
            setHostState(() => diffPreviews = <String, CheckpointFileDiffPreview>{
              '$turnId|$mountKey|$relativePath': CheckpointFileDiffPreview(
                turnId: turnId, mountKey: mountKey, relativePath: relativePath,
                unifiedDiff: '@@ -10,2 +10,4 @@\n-旧版单步回退说明\n+新增两阶段检查点说明',
              ),
            });
          },
          onConfirmCheckpoint: ({required String targetTurnId, required RollbackMode mode, required bool force}) =>
              confirmedArgs = (targetTurnId, mode, force),
          onRedo: () => redoTapped++,
        )),
      );
      expect(tester.widget<Text>(find.text('检测到工作区存在未提交的手工改动')).style?.color, equals(theme.amber));
      expect(find.text('VerdorDocument/README.md'), findsOneWidget);
      await _tapByKey(tester, 'checkpoint_file_turn-2|docs|README.md');
      expect(loadedDiffArgs, equals(('turn-2', 'docs', 'README.md')));
      expect(tester.widget<Text>(find.text('+新增两阶段检查点说明')).style?.color, equals(theme.diffAddFg));
      await tester.tap(find.text('仅恢复文件（保留对话）'));
      await tester.pump();
      await _tapByKey(tester, 'rollback_force_checkbox');
      await _tapByKey(tester, 'rollback_confirm_button');
      expect(confirmedArgs, equals(('turn-2', RollbackMode.filesOnly, true)));
      await _tapByKey(tester, 'rollback_redo_button');
      expect(redoTapped, equals(1));
    }
  });

  testWidgets('SubagentInspectorRenderer 运行中状态徽标、思考摘要展开、停止子代理与完成态收束', (tester) async {
    const runningThread = SubagentThreadSnapshot(
      subagentId: 'sub-audit-1', title: '协议核验子代理', description: '独立核查分页游标与多挂载回退路径',
      modelLabel: 'claude-sonnet-4', state: 'running', canCancel: true,
      thinkingPreview: '正在核对 before_seq 严格递减边界与去重窗口',
      messages: <SubagentMessageRecord>[
        SubagentMessageRecord(
          messageId: 'm-in', senderSubagentId: 'main', recipientSubagentId: 'sub-audit-1', content: '请核查多挂载同名文件展示格式',
        ),
        SubagentMessageRecord(
          messageId: 'm-out', senderSubagentId: 'sub-audit-1', recipientSubagentId: 'main', content: '已确认采用仓库别名加相对路径展示',
        ),
      ],
      items: <TimelineItem>[
        ProcessTraceGroupItem(seq: 1, id: 'sub-trace-1', summary: '已完成 1 项协议文件读取', steps: <String>['执行 read_file']),
        AssistantMarkdownItem(seq: 2, id: 'sub-md-1', markdown: '检查点单文件差异接口核对通过。'),
      ],
    );

    String? cancelledId;
    var closed = false;
    await _pumpHost(
      tester, VerdorThemeTokens.moonDark,
      child: SubagentInspectorRenderer(
        tokens: VerdorThemeTokens.moonDark, thread: runningThread,
        onCancelSubagent: (id) => cancelledId = id, onClose: () => closed = true,
      ),
    );
    expect(find.text('运行中'), findsOneWidget);
    expect(find.text('协作通信记录 · 2 条'), findsOneWidget);
    expect(find.text('已完成 1 项协议文件读取'), findsOneWidget);
    expect(find.text('检查点单文件差异接口核对通过。'), findsOneWidget);
    expect(find.text('正在核对 before_seq 严格递减边界与去重窗口'), findsNothing);
    await tester.tap(find.text('查看思考摘要'));
    await tester.pump();
    expect(find.text('收起思考过程'), findsOneWidget);
    expect(find.text('正在核对 before_seq 严格递减边界与去重窗口'), findsOneWidget);
    await _tapByKey(tester, 'cancel_subagent_sub-audit-1');
    expect(cancelledId, equals('sub-audit-1'));
    await _tapByKey(tester, 'subagent_inspector_close');
    expect(closed, isTrue);

    await _pumpHost(
      tester, VerdorThemeTokens.moonDark,
      child: SubagentInspectorRenderer(
        tokens: VerdorThemeTokens.moonDark, thread: runningThread.copyWith(state: 'completed', canCancel: false),
        onCancelSubagent: (id) => cancelledId = id, onClose: () {},
      ),
    );
    expect(find.text('已完成'), findsOneWidget);
    expect(find.byKey(const ValueKey<String>('cancel_subagent_sub-audit-1')), findsNothing);
  });

  testWidgets('SubSessionControlBanner AI_MANAGED ⇄ USER_TAKEN_OVER 真实 Loopback 接管与交还闭环', (tester) async {
    _configurePhoneViewport(tester);
    await tester.runAsync(() async {
      final rig = await _LoopbackSessionRig.start(
        MobileWorkspaceState(
          isBootstrapping: false, activeSessionId: 'sub-sess-1', activeSegmentId: 3,
          sessions: <SessionSummary>[
            _buildSummary(
              id: 'sub-sess-1', title: '支付契约核查子对话', controlMode: MobileSessionControlMode.aiManaged,
              parentSessionId: 'sess-main-1', spawnPurpose: '核查支付回调签名契约',
            ),
          ],
        ),
      );
      try {
        await _pumpRigStage(tester, rig, VerdorThemeTokens.qinqiDark, const SubSessionControlBanner(tokens: VerdorThemeTokens.qinqiDark));
        expect(find.text('当前子对话正由上级智能体自动协同推进'), findsOneWidget);
        expect(find.text('任务目标：核查支付回调签名契约'), findsOneWidget);
        _expectZeroEngineeringJargon(tester);

        await tester.tap(find.byKey(const ValueKey<String>('subsession_takeover_button')));
        await tester.pump(const Duration(milliseconds: 260));
        _expectZeroEngineeringJargon(tester);
        await tester.tap(find.text('立即中断并接管'));
        await _pumpUntil(tester, () => rig.container.read(subagentInspectorProvider).activeControlBanner.isUserTakenOver);
        expect(rig.service.takeoverInterruptFlags, equals(<bool>[true]));
        expect(rig.service.observedExpectedSegmentIds.first, equals(3));
        expect(find.text('您已临时接管此子对话'), findsOneWidget);
        _expectZeroEngineeringJargon(tester);

        await tester.tap(find.byKey(const ValueKey<String>('subsession_release_button')));
        await tester.pump(const Duration(milliseconds: 260));
        _expectZeroEngineeringJargon(tester);
        await tester.enterText(find.byType(EditableText), '已确认签名头规范，请继续补齐回归测试');
        await tester.pump();
        await tester.tap(find.byKey(const ValueKey<String>('subsession_confirm_release_button')));
        await _pumpUntil(tester, () => rig.container.read(subagentInspectorProvider).activeControlBanner.isAiManaged);
        expect(rig.service.releaseHandbackNotes, equals(<String>['已确认签名头规范，请继续补齐回归测试']));
        expect(find.text('当前子对话正由上级智能体自动协同推进'), findsOneWidget);
        _expectZeroEngineeringJargon(tester);
      } finally {
        await _teardownRig(tester, rig);
      }
    });
  });
}

// ==============================
// 私有纯 widgets 宿主包装、文案门禁与进程内 Loopback SessionServiceBase 夹具
// ==============================

MobileWorkspaceState _pagedSeedState() => MobileWorkspaceState(
  isBootstrapping: false, activeSessionId: 'sess-paged-1', hasMoreHistory: true, oldestMessageSeq: 11,
  sessions: <SessionSummary>[_buildSummary(id: 'sess-paged-1', title: '历史分页零跳动会话')],
  timeline: <TimelineItem>[
    for (var s = 11; s <= 20; s++)
      s.isOdd
          ? UserMessageItem(seq: s, id: 'm$s', text: '主时间线用户消息 #$s：用于撑满视口滚动高度以验证锚点稳定性。')
          : AssistantMarkdownItem(seq: s, id: 'm$s', markdown: '主时间线助手回复 #$s：验证向上追加历史分页时零跳动。'),
  ],
);

Widget _emptyStageView() => ConversationStageView(
  tokens: VerdorThemeTokens.qinqiLight, sessionId: 'sess-paged-1',
  onOpenSidebar: () {}, onOpenWorkspace: () {}, onOpenWorkspaceFile: (_) {}, onStartWelcome: () {},
);

SessionSummary _buildSummary({
  required String id, required String title,
  MobileSessionControlMode controlMode = MobileSessionControlMode.userStandard,
  String parentSessionId = '', String spawnPurpose = '',
}) => SessionSummary(
  sessionId: id, projectName: 'VerdorMobile', branchName: 'main', deviceId: 'dev-1', workspaceRoot: '/repo/verdor',
  title: title, subtitle: 'claude-sonnet-4', timeLabel: '刚刚', controlMode: controlMode,
  parentSessionId: parentSessionId, spawnPurpose: spawnPurpose, activeSegmentId: 3,
);

void _configurePhoneViewport(WidgetTester tester) {
  tester.view.physicalSize = const Size(390, 844);
  tester.view.devicePixelRatio = 1.0;
  addTearDown(tester.view.reset);
}

Future<void> _tapByKey(WidgetTester tester, String key) async {
  await tester.tap(find.byKey(ValueKey<String>(key)));
  await tester.pump();
}

Widget _buildStageHost({Key? key, required PaperInkTokens tokens, required Widget child}) => WidgetsApp(
  key: key, color: tokens.primary, home: VerdorThemeScope(tokens: tokens, child: child),
  pageRouteBuilder: <T>(RouteSettings s, WidgetBuilder b) => PageRouteBuilder<T>(settings: s, pageBuilder: (c, _, _) => b(c)),
);

Future<void> _pumpHost(WidgetTester tester, PaperInkTokens tokens, {Key? key, required Widget child}) async {
  await tester.pumpWidget(_buildStageHost(key: key, tokens: tokens, child: child));
  await tester.pump();
}

Future<void> _pumpRigStage(WidgetTester tester, _LoopbackSessionRig rig, PaperInkTokens t, Widget child) async {
  await tester.pumpWidget(UncontrolledProviderScope(container: rig.container, child: _buildStageHost(tokens: t, child: child)));
  await tester.pump();
}

Future<void> _pumpUntil(WidgetTester tester, bool Function() predicate) async {
  for (var i = 0; i < 40 && !predicate(); i++) {
    await Future<void>.delayed(const Duration(milliseconds: 20));
    await tester.pump(const Duration(milliseconds: 30));
  }
  await tester.pump();
}

Future<void> _teardownRig(WidgetTester tester, _LoopbackSessionRig rig) async {
  await tester.pumpWidget(const SizedBox.shrink());
  await tester.pump();
  await rig.dispose();
}

void _expectZeroEngineeringJargon(WidgetTester tester) {
  for (final widget in tester.widgetList<Text>(find.byType(Text))) {
    for (final token in const <String>['AI_MANAGED', 'USER_TAKEN_OVER', 'SubSession', 'TakeoverSession', 'ReleaseSessionControl']) {
      expect(widget.data ?? '', isNot(contains(token)));
    }
  }
}

class _LoopbackSessionRig {
  _LoopbackSessionRig._(this.server, this.channel, this.service, this.container);
  final Server server;
  final ClientChannel channel;
  final _Wave1SessionService service;
  final ProviderContainer container;

  static Future<_LoopbackSessionRig> start(MobileWorkspaceState seedState) async {
    final service = _Wave1SessionService();
    final server = Server.create(services: <Service>[service]);
    await server.serve(address: InternetAddress.loopbackIPv4, port: 0);
    final channel = GrpcChannelFactory.createInsecureLoopbackChannel(port: server.port!);
    final repo = GrpcSessionRepository(channel);
    final container = ProviderContainer(overrides: [
      sessionRepositoryFactoryProvider.overrideWithValue((_) => repo),
      mobileWorkspaceProvider.overrideWith(() => _SeededLoopbackWorkspaceNotifier(seedState, repo)),
    ]);
    return _LoopbackSessionRig._(server, channel, service, container);
  }

  Future<void> dispose() async {
    container.dispose();
    try { await channel.terminate(); } catch (_) {}
    await server.shutdown().timeout(const Duration(milliseconds: 300), onTimeout: () {});
  }
}

class _SeededLoopbackWorkspaceNotifier extends MobileWorkspaceNotifier {
  _SeededLoopbackWorkspaceNotifier(this._seed, this._repo);
  final MobileWorkspaceState _seed;
  final GrpcSessionRepository _repo;

  @override
  MobileWorkspaceState build() => _seed;

  @override
  Future<void> loadOlderMessages({int limit = 40}) async {
    if (state.isLoadingOlderMessages || !state.hasMoreHistory || state.oldestMessageSeq <= 1) return;
    final cursorSeq = state.oldestMessageSeq;
    state = state.copyWith(isLoadingOlderMessages: true);
    final page = await _repo.listSessionMessages(sessionId: state.activeSessionId, beforeSeq: cursorSeq, limit: limit);
    state = state.copyWith(
      isLoadingOlderMessages: false,
      olderTimeline: TimelineReducer.merge(page.items, state.olderTimeline),
      hasMoreHistory: page.hasMore && page.oldestSeq > 1,
      oldestMessageSeq: page.oldestSeq,
    );
  }
}

class _Wave1SessionService extends sessionv1.SessionServiceBase {
  Completer<void>? holdOlderPage;
  final List<int> observedBeforeSeqs = <int>[];
  final List<int> observedExpectedSegmentIds = <int>[];
  final List<bool> takeoverInterruptFlags = <bool>[];
  final List<String> releaseHandbackNotes = <String>[];

  @override
  Future<sessionv1.ListSessionMessagesResponse> listSessionMessages(
    ServiceCall c, sessionv1.ListSessionMessagesRequest r,
  ) async {
    observedBeforeSeqs.add(r.beforeSeq.toInt());
    final hold = holdOlderPage;
    if (hold != null && !hold.isCompleted) await hold.future;
    return sessionv1.ListSessionMessagesResponse(
      hasMore: false, oldestSeq: Int64(9),
      messages: <sessionv1.StoredMessage>[_msg(9, '更早历史消息 #9'), _msg(10, '更早历史消息 #10')],
    );
  }

  @override
  Future<sessionv1.SendSessionCommandResponse> sendSessionCommand(
    ServiceCall c, sessionv1.SendSessionCommandRequest r,
  ) async {
    observedExpectedSegmentIds.add(r.expectedSegmentId.toInt());
    if (r.hasTakeoverSession()) takeoverInterruptFlags.add(r.takeoverSession.interruptActiveTurn);
    if (r.hasReleaseSessionControl()) releaseHandbackNotes.add(r.releaseSessionControl.handbackNote);
    return sessionv1.SendSessionCommandResponse(
      status: commonv1.CommandAckStatus.COMMAND_ACK_STATUS_ACCEPTED, seq: Int64(21),
    );
  }

  sessionv1.StoredMessage _msg(int seq, String text) => sessionv1.StoredMessage(
    messageId: 'm$seq', seq: Int64(seq),
    role: seq.isOdd ? sessionv1.MessageRole.MESSAGE_ROLE_USER : sessionv1.MessageRole.MESSAGE_ROLE_ASSISTANT,
    blocks: <sessionv1.ContentBlock>[sessionv1.ContentBlock(text: sessionv1.TextContentBlock(text: text))],
  );

  @override
  dynamic noSuchMethod(Invocation i) => super.noSuchMethod(i);
}
