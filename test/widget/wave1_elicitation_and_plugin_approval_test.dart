/// 双轨交互问答、防钓鱼外链门禁与插件写操作审批双配色四态 Widget 测试。
///
/// 依据 `design/0083`、`design/0096`、`plan/0101`、`spec/0003` 与 `spec/0007`（单文件 <= 400 行，零 `.skip`）：
/// - 遍历「琴漆朱批 × 月下竹影 × 亮暗四态」（[PaperInkTokens] 四套标准预设），校验零布局溢出与零原始协议标识泄露；
/// - 验证 [DockedRimTray] 同时挂载阻塞多题问卷、轨道 B 非阻塞提问与插件写操作审批时的 `1 / 3` 翻页及结构化答案编码；
/// - 验证 ACP `elicitation_url` 防钓鱼主机名高亮与系统浏览器成功打开前置解锁门禁；
/// - 验证 [PluginApprovalCardRenderer] 中文动作标签、Unified Diff 折叠切换、批准/拒绝回调及 `expiresAtMs` 过期禁用。
library;

import 'dart:convert';

import 'package:flutter/widgets.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:verdor_mobile/domain/approval/approval_models.dart';
import 'package:verdor_mobile/domain/approval/plugin_approval_models.dart';
import 'package:verdor_mobile/ui/renderers/docked_rim_tray.dart';
import 'package:verdor_mobile/ui/renderers/elicitation_renderer.dart';
import 'package:verdor_mobile/ui/renderers/plugin_approval_card_renderer.dart';
import 'package:verdor_mobile/ui/theme/paper_ink_tokens.dart';

void main() {
  testWidgets('四态遍历：DockedRimTray 1/3 翻页、阻塞多题问卷编码与轨道 B 非阻塞问答提交', (
    tester,
  ) async {
    _configureViewport(tester);

    for (final (themeName, tokens) in _kAllFourStates) {
      String? resolvedId;
      EncodedApprovalResolution? resolvedPayload;
      PendingTurnAskQuestion? repliedQ;
      AskQuestionSubmission? repliedSub;

      await tester.pumpWidget(
        _wrapHost(
          key: ValueKey<String>('rim_$themeName'),
          tokens: tokens,
          child: DockedRimTray(
            tokens: tokens,
            pendingApprovals: <PendingApproval>[_buildBlockingQuestionnaire()],
            pendingTurnQuestion: _buildTurnAskQuestion(),
            pendingPluginApprovals: <PendingPluginApproval>[
              _buildPluginEditApproval(),
            ],
            onResolveStructuredApproval: (id, res) {
              resolvedId = id;
              resolvedPayload = res;
            },
            onReplyTurnQuestion: (q, sub) {
              repliedQ = q;
              repliedSub = sub;
            },
          ),
        ),
      );
      await tester.pump();
      _assertNoOverflowOrJargon(tester, themeName);

      // 1. 第 1 页（1 / 3）：阻塞式 AskUserQuestion 推荐项与多选项编码
      expect(find.text('1 / 3'), findsOneWidget);
      expect(find.text('推荐'), findsOneWidget);
      expect(find.text('Redis 集群'), findsOneWidget);
      expect(find.textContaining('Recommended'), findsNothing);

      await _tapVisible(tester, find.text('Redis 集群'));
      await _tapVisible(tester, find.text('命中率统计'));
      await _tapVisible(tester, find.text('慢查询追踪'));
      await _tapVisible(tester, _byKey('blocking_question_submit_appr-q-1'));

      expect(resolvedId, 'appr-q-1');
      expect(resolvedPayload?.allow, isTrue);
      final decoded =
          jsonDecode(resolvedPayload!.updatedInputJson) as Map<String, dynamic>;
      final answers = decoded['answers'] as Map<String, dynamic>;
      expect(answers['请选择缓存存储方案'], 'Redis 集群');
      expect(answers['需要同步开启哪些观测指标？'], '命中率统计、慢查询追踪');
      expect(decoded['questions'], isA<List<dynamic>>());

      // 2. 第 2 页（2 / 3）：轨道 B 非阻塞 ask_question 选项 + 自定义补充文本提交
      await _tapVisible(tester, _byKey('rim_decision_next'));
      expect(find.text('2 / 3'), findsOneWidget);
      _assertNoOverflowOrJargon(tester, themeName);

      await _tapVisible(tester, find.text('按机房分批'));
      await _tapVisible(tester, find.text('其他（自定义回答）'));
      await tester.enterText(
        find.descendant(
          of: _byKey('question_custom_input_q_0'),
          matching: find.byType(EditableText),
        ),
        '首日仅限内部灰度租户',
      );
      await tester.pump();

      await _tapVisible(tester, _byKey('turn_question_submit_call-turn-b1'));
      expect(repliedQ?.toolCallId, 'call-turn-b1');
      expect(repliedSub!.replyPrompt, startsWith('【问答确认】'));
      expect(repliedSub!.replyPrompt, contains('请确认灰度发布策略：按机房分批、首日仅限内部灰度租户'));

      // 3. 第 3 页（3 / 3）：插件写操作审批卡并验证回翻
      await _tapVisible(tester, _byKey('rim_decision_next'));
      expect(find.text('3 / 3'), findsOneWidget);
      expect(find.text('扩展确认 · 代码重构助手'), findsOneWidget);
      expect(find.text('修改工作区文件'), findsOneWidget);
      _assertNoOverflowOrJargon(tester, themeName);

      await _tapVisible(tester, _byKey('rim_decision_prev'));
      expect(find.text('2 / 3'), findsOneWidget);
    }
  });

  testWidgets('四态遍历：ACP elicitation_url 防钓鱼域名高亮与 openExternalUrl 前置解锁门禁', (
    tester,
  ) async {
    _configureViewport(tester);

    for (final (themeName, tokens) in _kAllFourStates) {
      final resolutions = <EncodedApprovalResolution>[];
      final openedUrls = <String>[];
      var nextBrowserResult = false;
      const authUrl = 'https://github.com/login/oauth/authorize?client_id=v1';

      await tester.pumpWidget(
        _wrapHost(
          key: ValueKey<String>('url_$themeName'),
          tokens: tokens,
          child: ElicitationCardRenderer.blockingApproval(
            tokens: tokens,
            approval: const PendingApproval(
              approvalId: 'appr-url-1',
              sessionId: 'sess-1',
              deviceName: 'MacBook Pro',
              projectName: '幽篁后端',
              title: '连接代码仓库访问授权',
              commandPreview: authUrl,
              reason: '请在系统浏览器核对目标域名后完成授权',
              interactionKind: 'elicitation_url',
              elicitationId: 'elic-url-1',
              elicitationUrl: authUrl,
              kind: MobileApprovalKind.elicitationUrl,
            ),
            onResolve: resolutions.add,
            onOpenExternalUrl: (url) async {
              openedUrls.add(url);
              return nextBrowserResult;
            },
          ),
        ),
      );
      await tester.pump();
      _assertNoOverflowOrJargon(tester, themeName);

      expect(find.text('github.com'), findsOneWidget);
      expect(find.text('HTTPS 加密链接'), findsOneWidget);

      final confirmBtn = _byKey('confirm_external_auth_appr-url-1');
      final openBtn = _byKey('open_external_auth_appr-url-1');

      await _tapVisible(tester, confirmBtn);
      expect(resolutions, isEmpty);

      nextBrowserResult = false;
      await _tapVisible(tester, openBtn);
      expect(openedUrls, hasLength(1));
      expect(find.text('未能调起系统浏览器，请重试「在浏览器打开授权页」或取消授权。'), findsOneWidget);
      await _tapVisible(tester, confirmBtn);
      expect(resolutions, isEmpty);

      nextBrowserResult = true;
      await _tapVisible(tester, openBtn);
      expect(openedUrls.last, authUrl);
      await _tapVisible(tester, confirmBtn);
      expect(resolutions, hasLength(1));
      expect(resolutions.single.allow, isTrue);
    }
  });

  testWidgets('四态遍历：PluginApprovalCardRenderer 中文动作标签、Diff 折叠、拍板回调与过期门禁', (
    tester,
  ) async {
    _configureViewport(tester);

    for (final (themeName, tokens) in _kAllFourStates) {
      final decisions = <({String id, bool approve})>[];
      final approval = _buildPluginEditApproval(expiresAtMs: 5000);

      await tester.pumpWidget(
        _wrapHost(
          key: ValueKey<String>('plug_ok_$themeName'),
          tokens: tokens,
          child: PluginApprovalCardRenderer(
            tokens: tokens,
            approval: approval,
            nowMs: 2000,
            onDecide: (id, {required approve, reason = ''}) {
              decisions.add((id: id, approve: approve));
            },
          ),
        ),
      );
      await tester.pump();
      _assertNoOverflowOrJargon(tester, themeName);

      expect(find.text('扩展请求 · 代码重构助手'), findsOneWidget);
      expect(find.text('修改工作区文件'), findsOneWidget);
      expect(find.text('请求修改工作区文件'), findsOneWidget);
      expect(find.text('+const nextPadding = 14.0;'), findsOneWidget);

      await _tapVisible(tester, find.text('收起变更预览'));
      expect(find.text('展开变更预览'), findsOneWidget);
      expect(find.text('+const nextPadding = 14.0;'), findsNothing);

      await _tapVisible(tester, find.text('展开变更预览'));
      expect(find.text('+const nextPadding = 14.0;'), findsOneWidget);

      await _tapVisible(tester, _byKey('plugin_approval_approve_plug-1'));
      await _tapVisible(tester, _byKey('plugin_approval_deny_plug-1'));
      expect(decisions, hasLength(2));
      expect(decisions[0], (id: 'plug-1', approve: true));
      expect(decisions[1], (id: 'plug-1', approve: false));

      await tester.pumpWidget(
        _wrapHost(
          key: ValueKey<String>('plug_exp_$themeName'),
          tokens: tokens,
          child: PluginApprovalCardRenderer(
            tokens: tokens,
            approval: approval,
            nowMs: 6000,
            onDecide: (id, {required approve, reason = ''}) {},
          ),
        ),
      );
      await tester.pump();
      _assertNoOverflowOrJargon(tester, themeName);

      expect(find.text('该审批请求已过期'), findsOneWidget);
      expect(find.text('批准执行'), findsNothing);
      expect(_byKey('plugin_approval_approve_plug-1'), findsNothing);
    }
  });
}

// ==============================
// 私有四态令牌矩阵、测试夹具与零黑话校验辅助
// ==============================

const List<(String, PaperInkTokens)> _kAllFourStates =
    <(String, PaperInkTokens)>[
      ('琴漆朱批·素笺', VerdorThemeTokens.qinqiLight),
      ('琴漆朱批·漆夜', VerdorThemeTokens.qinqiDark),
      ('月下竹影·月白', VerdorThemeTokens.moonLight),
      ('月下竹影·夜黛', VerdorThemeTokens.moonDark),
    ];

const List<String> _kDisallowedProtocolIdentifiers = <String>[
  'PendingApproval',
  'PendingPluginApproval',
  'PendingTurnAskQuestion',
  'elicitation_url',
  'elicitation_form',
  'workspace_edit',
  'AskUserQuestion',
  'ask_question',
];

Finder _byKey(String key) => find.byKey(ValueKey<String>(key));

void _configureViewport(WidgetTester tester) {
  tester.view.physicalSize = const Size(390, 844);
  tester.view.devicePixelRatio = 1.0;
  addTearDown(tester.view.reset);
}

Widget _wrapHost({
  required Key key,
  required PaperInkTokens tokens,
  required Widget child,
}) {
  return Directionality(
    key: key,
    textDirection: TextDirection.ltr,
    child: MediaQuery(
      data: const MediaQueryData(size: Size(390, 844)),
      child: VerdorThemeScope(
        tokens: tokens,
        child: Container(
          color: tokens.background,
          alignment: Alignment.topCenter,
          child: SingleChildScrollView(child: child),
        ),
      ),
    ),
  );
}

Future<void> _tapVisible(WidgetTester tester, Finder finder) async {
  await tester.ensureVisible(finder);
  await tester.pump();
  await tester.tap(finder);
  await tester.pump();
}

void _assertNoOverflowOrJargon(WidgetTester tester, String label) {
  expect(tester.takeException(), isNull, reason: '$label 出现渲染异常');
  for (final w in tester.widgetList<Text>(find.byType(Text))) {
    final text = w.data ?? w.textSpan?.toPlainText() ?? '';
    for (final raw in _kDisallowedProtocolIdentifiers) {
      expect(text.contains(raw), isFalse, reason: '$label 泄露协议标识 "$raw"');
    }
  }
}

PendingApproval _buildBlockingQuestionnaire() {
  final raw = jsonEncode(<String, Object?>{
    'questions': <Map<String, Object?>>[
      <String, Object?>{
        'header': '缓存层',
        'question': '请选择缓存存储方案',
        'multiSelect': false,
        'options': <String>['Redis 集群 (Recommended)', '本地内存 LRU'],
      },
      <String, Object?>{
        'header': '可观测性',
        'question': '需要同步开启哪些观测指标？',
        'multiSelect': true,
        'options': <String>['命中率统计', '慢查询追踪', '内存碎片告警'],
      },
    ],
  });
  return PendingApproval(
    approvalId: 'appr-q-1',
    sessionId: 'sess-1',
    deviceName: 'MacBook Pro',
    projectName: '幽篁后端',
    title: '请选择缓存与监控方案',
    commandPreview: '',
    toolName: 'AskUserQuestion',
    inputJson: raw,
    supportsRewrite: true,
    originHarnessKind: 'claude',
    kind: MobileApprovalKind.askUserQuestion,
    questionPayload: AskQuestionCodec.parseAskQuestionInput(
      'AskUserQuestion',
      raw,
    ),
  );
}

PendingTurnAskQuestion _buildTurnAskQuestion() {
  final raw = jsonEncode(<String, Object?>{
    'question': '请确认灰度发布策略',
    'multiSelect': true,
    'options': <String>['按机房分批', '按租户比例'],
  });
  return PendingTurnAskQuestion(
    sessionId: 'sess-1',
    turnId: 'turn-2',
    toolCallId: 'call-turn-b1',
    toolName: 'ask_question',
    rawInputJson: raw,
    payload: AskQuestionCodec.parseAskQuestionInput('ask_question', raw)!,
  );
}

PendingPluginApproval _buildPluginEditApproval({int expiresAtMs = 0}) {
  return PendingPluginApproval(
    approvalId: 'plug-1',
    pluginId: 'verdor-refactor',
    pluginDisplayName: '代码重构助手',
    actionKind: 'workspace_edit',
    targetSummary: 'lib/ui/shell/adaptive_shell.dart',
    reason: '统一收口同心圆角阶梯常量',
    previewDiff: '@@ -10,2 +10,2 @@\n-const prevPadding = 8.0;\n+const nextPadding = 14.0;',
    expiresAtMs: expiresAtMs,
  );
}
