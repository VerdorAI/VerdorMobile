/// Wave 1 双轨交互式提问、多模态附件配额与双车道队列领域单测（纯 Dart，零 Flutter 依赖）。
///
/// 依据 `design/0096`、`spec/0003` 与 `spec/0007`：
/// - 覆盖 Claude Code `AskUserQuestion`、OpenAI Codex `requestUserInput`、Pi 四态提示、
///   ACP `elicitation_form` 六类强类型字段（原生布尔/整数/浮点/字符串数组 JSON）、
///   `elicitation_url` 防钓鱼主机解析与 `ApprovalCoordinator.upsertIncoming` 骨架原位升级；
/// - 验证轨道 B 非阻塞 `ask_question` 从快照尾轮提取与用户回复/阻塞审批消解；
/// - 验证附件体积与归档包硬门禁、`@`/`/` 词法触发、建会阶段中文文案及队列幂等对账。
library;

import 'dart:convert';
import 'dart:typed_data';

import 'package:fixnum/fixnum.dart';
import 'package:test/test.dart';
import 'package:verdor_mobile/core/gen/verdor/core/v1/session.pb.dart' as sessionv1;
import 'package:verdor_mobile/data/grpc_mobile_repositories.dart';
import 'package:verdor_mobile/domain/approval/approval_models.dart';
import 'package:verdor_mobile/domain/session/delivery_queue_models.dart';

void main() {
  group('A01–A05 多引擎阻塞式交互问答与 ACP Elicitation 编码矩阵', () {
    test('A01 Claude Code AskUserQuestion：3 题单选/多选/推荐剥离/自定义输入并完整保留原 input_json', () {
      final rawInput = jsonEncode(<String, Object?>{
        'questions': <Map<String, Object?>>[
          <String, Object?>{
            'header': '部署集群', 'question': '请选择目标灰度环境？', 'multiSelect': false,
            'options': <Map<String, Object?>>[
              <String, Object?>{'label': '香港生产灰度 (Recommended)'},
              <String, Object?>{'label': '新加坡全量集群'},
            ],
          },
          <String, Object?>{
            'header': '观测诊断', 'question': '需要开启哪些采集探针？', 'multiSelect': true,
            'options': <String>['火焰图采样', '慢查询追踪', '全量请求载荷'],
          },
          <String, Object?>{
            'header': '熔断策略', 'question': '异常回滚触发阈值是什么？', 'multiSelect': false,
            'options': <String>['500ms', '1000ms'],
          },
        ],
        'caller_trace': 'deploy_orchestrator_v2',
        'timeout_sec': 120,
      });

      final payload = AskQuestionCodec.parseAskQuestionInput('AskUserQuestion', rawInput)!;
      expect(payload.sourceFormat, 'AskUserQuestion');
      expect(payload.questions, hasLength(3));
      expect(payload.questions[0].options.first.recommended, isTrue);
      expect(payload.questions[0].options.first.label, '香港生产灰度');
      expect(payload.questions[1].multiSelect, isTrue);

      final submission = AskQuestionCodec.buildSubmission(
        payload: payload,
        rawInputJson: rawInput,
        drafts: <String, AskQuestionAnswerDraft>{
          payload.questions[0].id: const AskQuestionAnswerDraft(selectedOptionIds: <String>['opt_0']),
          payload.questions[1].id: const AskQuestionAnswerDraft(selectedOptionIds: <String>['opt_0', 'opt_1']),
          payload.questions[2].id: const AskQuestionAnswerDraft(customEnabled: true, customText: '连续 3 次超时 750ms 自动回退'),
        },
      );
      final res = AskQuestionCodec.encodeBlockingQuestionResolution(
        originHarnessKind: 'claude', payload: payload, supportsRewrite: true, submission: submission,
      );
      expect(res.allow, isTrue);

      final decoded = jsonDecode(res.updatedInputJson) as Map<String, Object?>;
      expect(decoded['caller_trace'], 'deploy_orchestrator_v2');
      expect(decoded['timeout_sec'], 120);
      expect(decoded['questions'] as List<Object?>, hasLength(3));
      expect(decoded['answers'], <String, Object?>{
        '请选择目标灰度环境？': '香港生产灰度',
        '需要开启哪些采集探针？': '火焰图采样、慢查询追踪',
        '异常回滚触发阈值是什么？': '连续 3 次超时 750ms 自动回退',
      });
    });

    test('A02 OpenAI Codex requestUserInput：无下划线工具名识别且多题优先以 explicitId 为键', () {
      expect(AskQuestionCodec.isAskUserQuestionToolName('requestuserinput'), isTrue);
      expect(AskQuestionCodec.isAskUserQuestionToolName('codex__requestUserInput'), isTrue);
      final rawInput = jsonEncode(<String, Object?>{
        'questions': <Map<String, Object?>>[
          <String, Object?>{'id': 'env_target', 'question': '部署到哪个环境？', 'options': <String>['staging-hk', 'prod-sg']},
          <String, Object?>{'id': 'db_mode', 'question': '数据库迁移执行模式？', 'options': <String>['online_ddl', 'shadow_table']},
        ],
        'request_token': 'req-codex-77',
      });
      expect(
        AskQuestionCodec.classifyApprovalKind(
          toolName: 'requestUserInput', interactionKind: '', inputJson: rawInput,
          options: const <String>[], elicitationId: '', elicitationUrl: '',
        ),
        MobileApprovalKind.askUserQuestion,
      );

      final payload = AskQuestionCodec.parseAskQuestionInput('requestUserInput', rawInput)!;
      final submission = AskQuestionCodec.buildSubmission(
        payload: payload,
        rawInputJson: rawInput,
        drafts: const <String, AskQuestionAnswerDraft>{
          'env_target': AskQuestionAnswerDraft(selectedOptionIds: <String>['opt_0']),
          'db_mode': AskQuestionAnswerDraft(selectedOptionIds: <String>['opt_1']),
        },
      );
      final res = AskQuestionCodec.encodeBlockingQuestionResolution(
        originHarnessKind: 'codex', payload: payload, supportsRewrite: true, submission: submission,
      );
      expect(res.allow, isTrue);
      final decoded = jsonDecode(res.updatedInputJson) as Map<String, Object?>;
      expect(decoded['request_token'], 'req-codex-77');
      expect(decoded['answers'], <String, Object?>{'env_target': 'staging-hk', 'db_mode': 'shadow_table'});
    });

    test('A03 Pi 交互提示：confirm / select / input / editor 批准与取消精确编码', () {
      const cases = <({String wire, MobileApprovalKind kind, String input, String expected})>[
        (wire: 'confirm', kind: MobileApprovalKind.confirm, input: '忽略', expected: ''),
        (wire: 'select', kind: MobileApprovalKind.select, input: '保留独立工作树', expected: '保留独立工作树'),
        (wire: 'input', kind: MobileApprovalKind.input, input: '  release/v2.1.0  ', expected: 'release/v2.1.0'),
        (wire: 'editor', kind: MobileApprovalKind.editor, input: 'feat(pay): 补齐幂等锁\n- 唯一索引', expected: 'feat(pay): 补齐幂等锁\n- 唯一索引'),
      ];
      for (final c in cases) {
        final kind = AskQuestionCodec.classifyApprovalKind(
          toolName: 'pi_ui_prompt', interactionKind: c.wire, inputJson: '{}',
          options: const <String>['保留独立工作树'], elicitationId: '', elicitationUrl: '',
        );
        expect(kind, c.kind);
        final allowed = AskQuestionCodec.encodePiPromptResolution(kind: kind, allow: true, selectedOrEnteredText: c.input);
        expect(allowed.allow, isTrue);
        expect(allowed.selectedValue, c.expected);
        final cancelled = AskQuestionCodec.encodePiPromptResolution(kind: kind, allow: false, selectedOrEnteredText: c.input);
        expect(cancelled.allow, isFalse);
        expect(cancelled.selectedValue, isEmpty);
      }
    });

    test('A04 ACP elicitation_form：解析六类强类型字段并产出原生 bool/int/double/List<String> 扁平 JSON', () {
      final rawSchema = jsonEncode(<String, Object?>{
        'title': '补充云端部署参数',
        'requestedSchema': <String, Object?>{
          'type': 'object',
          'required': <String>['service_name', 'replica_count', 'region', 'tags'],
          'properties': <String, Object?>{
            'service_name': <String, Object?>{'type': 'string', 'title': '服务标识', 'default': 'order-core'},
            'enable_canary': <String, Object?>{'type': 'boolean', 'title': '开启金丝雀校验', 'default': true},
            'replica_count': <String, Object?>{'type': 'integer', 'title': '副本数', 'default': 3},
            'traffic_ratio': <String, Object?>{'type': 'number', 'title': '灰度比例', 'default': 0.25},
            'region': <String, Object?>{'type': 'string', 'title': '可用区', 'enum': <String>['ap-hongkong', 'ap-singapore']},
            'tags': <String, Object?>{
              'type': 'array', 'title': '灰度标签',
              'items': <String, Object?>{'type': 'string', 'enum': <String>['vip', 'internal']},
              'default': <String>['internal'],
            },
          },
        },
      });

      final spec = AskQuestionCodec.parseElicitationForm(
        elicitationId: 'elic-form-1', fallbackTitle: '默认标题', rawInputJson: rawSchema,
      )!;
      expect(spec.title, '补充云端部署参数');
      expect(spec.fields.map((f) => f.type).toList(), <ElicitationFieldType>[
        ElicitationFieldType.text, ElicitationFieldType.boolean, ElicitationFieldType.integer,
        ElicitationFieldType.number, ElicitationFieldType.enumeration, ElicitationFieldType.stringArray,
      ]);
      expect(spec.fields[0].required, isTrue);
      expect(spec.fields[1].defaultValue, isTrue);
      expect(spec.fields[2].defaultValue, 3);
      expect(spec.fields[3].defaultValue, 0.25);
      expect(spec.fields[5].options.map((o) => o.value).toList(), <String>['vip', 'internal']);
      expect(spec.fields[5].defaultValue, <String>['internal']);

      final encoded = AskQuestionCodec.encodeElicitationFormResolution(
        accept: true,
        values: const <String, Object?>{
          'service_name': 'payment-core', 'enable_canary': true, 'skip_backup': false,
          'replica_count': 5, 'traffic_ratio': 0.75, 'region': 'ap-hongkong',
          'tags': <String>['vip', 'internal'],
        },
      );
      expect(encoded.allow, isTrue);
      final flat = jsonDecode(encoded.updatedInputJson) as Map<String, Object?>;
      expect(flat.containsKey('answers'), isFalse);
      expect(flat['service_name'], 'payment-core');
      expect(flat['region'], 'ap-hongkong');
      expect(flat['enable_canary'], isA<bool>());
      expect(flat['enable_canary'], isTrue);
      expect(flat['skip_backup'], isA<bool>());
      expect(flat['skip_backup'], isFalse);
      expect(flat['replica_count'], isA<int>());
      expect(flat['replica_count'], 5);
      expect(flat['traffic_ratio'], isA<double>());
      expect(flat['traffic_ratio'], 0.75);
      expect(flat['tags'], <Object?>['vip', 'internal']);
    });

    test('A05 ACP elicitation_url：防钓鱼主机名与安全协议判定', () {
      const cases = <({String url, String host, bool isHttps, bool isValidHttp})>[
        (url: 'https://github.com/login/oauth?client_id=verdor', host: 'github.com', isHttps: true, isValidHttp: true),
        (url: 'http://10.0.0.8:8080/auth', host: '10.0.0.8:8080', isHttps: false, isValidHttp: true),
        (url: 'javascript:alert(1)', host: '', isHttps: false, isValidHttp: false),
        (url: '', host: '', isHttps: false, isValidHttp: false),
      ];
      for (final c in cases) {
        final parsed = AskQuestionCodec.parseElicitationUrl(c.url);
        expect(parsed.host, c.host, reason: 'URL=${c.url}');
        expect(parsed.isHttps, c.isHttps, reason: 'URL=${c.url}');
        expect(parsed.isValidHttp, c.isValidHttp, reason: 'URL=${c.url}');
      }

      const skeleton = PendingApproval(
        approvalId: 'appr-up-1', sessionId: 'sess-1', deviceName: 'Mac Studio', projectName: '幽篁后端',
        title: '待确认操作', commandPreview: 'requestUserInput', isLightweightNotice: true,
      );
      const hydrated = PendingApproval(
        approvalId: 'appr-up-1', sessionId: 'sess-1', deviceName: 'Mac Studio', projectName: '幽篁后端',
        title: '请选择灰度集群', commandPreview: '', requiresBiometric: true,
        kind: MobileApprovalKind.askUserQuestion, inputJson: '{"question":"灰度集群？"}',
      );
      var queue = ApprovalCoordinator.upsertIncoming(const <PendingApproval>[], skeleton);
      expect(queue.single.isLightweightNotice, isTrue);
      queue = ApprovalCoordinator.upsertIncoming(queue, hydrated);
      expect(queue.single.isLightweightNotice, isFalse);
      expect(queue.single.kind, MobileApprovalKind.askUserQuestion);
      expect(ApprovalCoordinator.upsertIncoming(queue, skeleton).single.isLightweightNotice, isFalse);
      final decided = ApprovalCoordinator.applyLocalDecision(queue, approvalId: 'appr-up-1', allow: false);
      expect(ApprovalCoordinator.upsertIncoming(decided, hydrated).single.state, ApprovalDecisionState.denied);
    });
  });

  group('A06 轨道 B 非阻塞 ask_question 快照提取与自动消解', () {
    test('尾轮含 pending 占位 ToolResult 时提取 pendingTurnQuestion，后续回复或同 ID 阻塞审批自动消解', () {
      final askInput = jsonEncode(<String, Object?>{
        'question': '是否同步刷新数据库索引缓存？', 'options': <String>['立即刷新', '仅后台预热'],
      });
      final assistantAskMsg = sessionv1.StoredMessage(
        messageId: 'm-ask-1', sessionId: 'sess-track-b', turnId: 'turn-8', seq: Int64(8),
        role: sessionv1.MessageRole.MESSAGE_ROLE_ASSISTANT,
        blocks: <sessionv1.ContentBlock>[
          sessionv1.ContentBlock(toolUse: sessionv1.ToolUseContentBlock(
            toolCallId: 'call-ask-88', toolName: 'mcp__verdor__ask_question', inputJson: askInput,
          )),
          sessionv1.ContentBlock(toolResult: sessionv1.ToolResultContentBlock(
            toolCallId: 'call-ask-88', toolName: 'mcp__verdor__ask_question', output: '{"status":"pending","answers":{}}',
          )),
        ],
      );
      HydratedSessionSnapshot hydrate(
        List<sessionv1.StoredMessage> msgs, [
        List<sessionv1.PendingApproval> approvals = const <sessionv1.PendingApproval>[],
      ]) => GrpcSessionRepository.hydrateSnapshotResponse(
        sessionv1.GetSessionSnapshotResponse(
          session: sessionv1.SessionSummary(sessionId: 'sess-track-b'),
          latestSeq: Int64(msgs.length + 7),
          messages: msgs,
          pendingApprovals: approvals,
        ),
        deviceName: 'Mac Studio',
      );

      final pendingSnap = hydrate(<sessionv1.StoredMessage>[assistantAskMsg]);
      expect(pendingSnap.pendingTurnQuestion?.toolCallId, 'call-ask-88');

      final sub = AskQuestionCodec.buildSubmission(
        payload: pendingSnap.pendingTurnQuestion!.payload,
        rawInputJson: askInput,
        drafts: const <String, AskQuestionAnswerDraft>{'q_0': AskQuestionAnswerDraft(selectedOptionIds: <String>['opt_0'])},
      );
      expect(sub.replyPrompt, contains('【问答确认】'));
      expect(AskQuestionCodec.isAskQuestionReplyText(sub.replyPrompt), isTrue);

      final userReplyMsg = sessionv1.StoredMessage(
        messageId: 'm-user-9', seq: Int64(9), role: sessionv1.MessageRole.MESSAGE_ROLE_USER,
        blocks: <sessionv1.ContentBlock>[sessionv1.ContentBlock(text: sessionv1.TextContentBlock(text: sub.replyPrompt))],
      );
      expect(hydrate(<sessionv1.StoredMessage>[assistantAskMsg, userReplyMsg]).pendingTurnQuestion, isNull);

      final dedupedSnap = hydrate(<sessionv1.StoredMessage>[assistantAskMsg], <sessionv1.PendingApproval>[
        sessionv1.PendingApproval(
          approvalId: 'appr-dup-88', sessionId: 'sess-track-b', toolCallId: 'call-ask-88',
          toolName: 'AskUserQuestion', inputJson: askInput,
        ),
      ]);
      expect(dedupedSnap.pendingTurnQuestion, isNull);
      expect(dedupedSnap.approvals.single.toolCallId, 'call-ask-88');
    });
  });

  group('M01–M03 & Q01–Q04 附件配额、触发器、冷启文案与双车道队列对账', () {
    test('M01–M03 附件数量/单文件/总体积边界与压缩包拦截、@ 与 / 触发替换及冷启零黑话文案', () {
      const mib = 1024 * 1024;
      ComposerAttachmentDraft mk(String id, int size, MobileAttachmentKind k) => ComposerAttachmentDraft(
        id: id, name: '$id.bin', mimeType: k == MobileAttachmentKind.image ? 'image/png' : 'text/plain',
        kind: k, bytes: Uint8List(size),
      );
      String? check(List<ComposerAttachmentDraft> cur, String name, MobileAttachmentKind k, int bytes) =>
          AttachmentQuotaValidator.validateAddition(existing: cur, fileName: name, kind: k, byteLength: bytes);

      final fifteen = List<ComposerAttachmentDraft>.generate(15, (i) => mk('a$i', 1024, MobileAttachmentKind.inlineFile));
      expect(check(fifteen, 'ok16.md', MobileAttachmentKind.inlineFile, 4 * mib), isNull);
      expect(check(<ComposerAttachmentDraft>[...fifteen, mk('a15', 1024, MobileAttachmentKind.inlineFile)], '17.md', MobileAttachmentKind.inlineFile, 64), isNotNull);
      expect(check(const <ComposerAttachmentDraft>[], 'ok10m.png', MobileAttachmentKind.image, 10 * mib), isNull);
      expect(check(const <ComposerAttachmentDraft>[], 'gt10m.png', MobileAttachmentKind.image, 10 * mib + 1), isNotNull);
      expect(check(const <ComposerAttachmentDraft>[], 'gt4m.json', MobileAttachmentKind.inlineFile, 4 * mib + 1), isNotNull);

      final sixteenMib = <ComposerAttachmentDraft>[mk('i1', 8 * mib, MobileAttachmentKind.image), mk('i2', 8 * mib, MobileAttachmentKind.image)];
      expect(check(sixteenMib, 'exact20m.pdf', MobileAttachmentKind.inlineFile, 4 * mib), isNull);
      expect(check(sixteenMib, 'over20m.png', MobileAttachmentKind.image, 4 * mib + 1), isNotNull);
      for (final archive in const <String>['logs.zip', 'bundle.tar.gz', 'dump.7z']) {
        expect(check(const <ComposerAttachmentDraft>[], archive, MobileAttachmentKind.inlineFile, 512), isNotNull);
      }

      const mentionInput = '联系 dev@verdor.dev 核查 @lib/domain/ask';
      final mentionTrig = ComposerTriggerDetector.detect(mentionInput, mentionInput.length)!;
      expect(mentionTrig.kind, ComposerTriggerKind.mention);
      expect(mentionTrig.query, 'lib/domain/ask');
      final replaced = ComposerTriggerDetector.applyReplacement(
        text: mentionInput, trigger: mentionTrig, replacementToken: '@lib/domain/approval/ask_question_models.dart',
      );
      expect(replaced.text, '联系 dev@verdor.dev 核查 @lib/domain/approval/ask_question_models.dart ');

      final slashTrig = ComposerTriggerDetector.detect('  /comp', 7)!;
      expect(slashTrig.kind, ComposerTriggerKind.slash);
      expect(slashTrig.query, 'comp');
      expect(ComposerTriggerDetector.detect('路径 /tmp/test', 12), isNull);

      for (final phase in const <String>[
        'validate_workspace', 'project_mount', 'create_worktree', 'inject_skills',
        'mcp_bridge', 'open_harness', 'persist', 'unrecognized_internal_phase',
      ]) {
        final copy = formatBootstrapPhaseCopy(phase);
        expect(copy, startsWith('正在'));
        expect(RegExp(r'[A-Za-z_]').hasMatch(copy), isFalse);
      }
    });

    test('Q01–Q04 双车道队列前缀 ID 对齐、异常保留与 GetSessionCommandResult 失败态严格判定', () {
      const prevIssues = <MobileDeliveryIssue>[
        MobileDeliveryIssue(deliveryId: 'd-err-1', text: '前置构建未通过', state: 'blocked'),
      ];
      final partialIdsSnap = DeliveryQueueReducer.fromWireFields(
        steeringPrompts: const <String>['宿主插队纠偏', '引擎内生自检项'],
        steeringIds: const <String>['d-steer-1'],
        followUpPrompts: const <String>['排队补充单测'],
        followUpIds: const <String>['d-follow-1'],
        paused: true,
        queueRevision: 9,
        issuesComplete: false,
        previousIssues: prevIssues,
      );
      expect(partialIdsSnap.steering[0].isHostManaged, isTrue);
      expect(partialIdsSnap.steering[1].isHostManaged, isFalse);
      expect(partialIdsSnap.steering[1].deliveryId, isNull);
      expect(partialIdsSnap.issues.single.deliveryId, 'd-err-1');

      final emptyIdsSnap = DeliveryQueueReducer.fromWireFields(
        steeringPrompts: const <String>['内生项 A', '内生项 B'],
        steeringIds: const <String>[],
        followUpPrompts: const <String>[],
        followUpIds: const <String>[],
        paused: false,
        queueRevision: 10,
        issuesComplete: true,
      );
      expect(emptyIdsSnap.steering.every((e) => !e.isHostManaged), isTrue);
      expect(emptyIdsSnap.issues, isEmpty);

      const cmdCases = <({bool found, bool rej, MobileCommandOpState op, CommandReconcileOutcome expected})>[
        (found: true, rej: false, op: MobileCommandOpState.failed, expected: CommandReconcileOutcome.failedOrRejected),
        (found: true, rej: true, op: MobileCommandOpState.completed, expected: CommandReconcileOutcome.failedOrRejected),
        (found: true, rej: false, op: MobileCommandOpState.running, expected: CommandReconcileOutcome.stillRunning),
        (found: true, rej: false, op: MobileCommandOpState.completed, expected: CommandReconcileOutcome.acceptedOrCompleted),
        (found: false, rej: false, op: MobileCommandOpState.unspecified, expected: CommandReconcileOutcome.notFound),
      ];
      for (final c in cmdCases) {
        expect(
          DeliveryQueueReducer.evaluateCommandResult(found: c.found, ackRejected: c.rej, operationState: c.op),
          c.expected,
        );
      }
    });
  });
}
