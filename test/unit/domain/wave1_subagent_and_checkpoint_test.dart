/// Wave 1 外部子代理独立轨迹归约、`SubSession` 控制权/插件审批归并与检查点分页去重领域单测。
///
/// 依据 `design/0096`、`plan/0101`、`spec/0003` 与 `spec/0007`：
/// - 验证快照 `recentEvents` 与实时增量流中携带 `subagentId` 的帧对称隔离至 `subagentThreads`，
///   主对话时间线零子代理输出混入且 `ProcessTraceGroupItem.linkedSubagentIds` 完整关联；
/// - 验证 `SubSession` 三态控制模式映射与 `PluginApprovalCoordinator` 过期/会话过滤及中文标签；
/// - 验证多挂载检查点同名 `README.md` 区分与分页历史消息经 `TimelineReducer.merge` 有序零重合并。
library;

import 'package:fixnum/fixnum.dart';
import 'package:test/test.dart';
import 'package:verdor_mobile/core/gen/verdor/core/v1/common.pbenum.dart' as commonv1;
import 'package:verdor_mobile/core/gen/verdor/core/v1/session.pb.dart' as sessionv1;
import 'package:verdor_mobile/data/grpc_mobile_repositories.dart';
import 'package:verdor_mobile/domain/approval/plugin_approval_models.dart';
import 'package:verdor_mobile/domain/session/checkpoint_diff_models.dart';
import 'package:verdor_mobile/domain/session/subagent_models.dart';
import 'package:verdor_mobile/domain/timeline/timeline_models.dart';

void main() {
  group('S01 外部子代理快照水合与实时流对称隔离归约', () {
    test('recentEvents 子代理帧零污染主时间线，完整恢复 subagentThreads 并绑定 linkedSubagentIds', () {
      final resp = sessionv1.GetSessionSnapshotResponse(
        session: sessionv1.SessionSummary(
          sessionId: 'sess-parent-1',
          activeTurnId: 'turn-active-5',
          turnStatus: commonv1.TurnStatus.TURN_STATUS_RUNNING,
        ),
        latestSeq: Int64(16),
        messages: <sessionv1.StoredMessage>[
          _textMsg('m-user-1', 1, sessionv1.MessageRole.MESSAGE_ROLE_USER, '并行审查支付幂等与回滚脚本'),
          _textMsg('m-asst-2', 2, sessionv1.MessageRole.MESSAGE_ROLE_ASSISTANT, '已委派子代理执行专项审计。'),
        ],
        recentEvents: <sessionv1.SessionServerFrame>[
          sessionv1.SessionServerFrame(
            sessionId: 'sess-parent-1',
            turnId: 'turn-active-5',
            seq: Int64(11),
            toolCallStarted: sessionv1.ToolCallStartedEvent(
              toolCallId: 'tc-main-spawn',
              toolName: 'invoke_subagent',
              linkedSubagentId: 'sub-1',
            ),
          ),
          sessionv1.SessionServerFrame(
            sessionId: 'sess-parent-1',
            turnId: 'turn-active-5',
            seq: Int64(12),
            subagentUpdated: sessionv1.SubagentUpdatedEvent(
              subagent: sessionv1.ExternalSubagentSnapshot(
                subagentId: 'sub-1',
                parentToolCallId: 'tc-main-spawn',
                title: '支付契约审查员',
                description: '核对回调唯一键与幂等状态机',
                state: 'running',
                canCancel: true,
                modelId: 'claude-sonnet-4-6',
                updatedUnixMs: Int64(1735450000000),
              ),
            ),
          ),
          sessionv1.SessionServerFrame(
            sessionId: 'sess-parent-1',
            turnId: 'turn-active-5',
            seq: Int64(13),
            thinkingDelta: sessionv1.ThinkingDeltaEvent(
              itemId: 'th-sub-1',
              subagentId: 'sub-1',
              delta: '正在检索订单流水唯一约束定义',
            ),
          ),
          sessionv1.SessionServerFrame(
            sessionId: 'sess-parent-1',
            turnId: 'turn-active-5',
            seq: Int64(14),
            toolCallStarted: sessionv1.ToolCallStartedEvent(
              toolCallId: 'tc-sub-grep',
              toolName: 'grep_search',
              subagentId: 'sub-1',
            ),
          ),
          sessionv1.SessionServerFrame(
            sessionId: 'sess-parent-1',
            turnId: 'turn-active-5',
            seq: Int64(15),
            textDelta: sessionv1.TextDeltaEvent(
              itemId: 'msg-sub-1',
              subagentId: 'sub-1',
              delta: '子代理结论：callback_log 缺少复合唯一索引',
            ),
          ),
          sessionv1.SessionServerFrame(
            sessionId: 'sess-parent-1',
            turnId: 'turn-active-5',
            seq: Int64(16),
            subagentMessage: sessionv1.SubagentMessageEvent(
              messageId: 'smsg-1',
              senderSubagentId: 'sub-1',
              recipientSubagentId: 'main',
              content: '已回传索引修复建议清单',
              isChunk: false,
            ),
          ),
        ],
      );

      final snapshot = GrpcSessionRepository.hydrateSnapshotResponse(resp, deviceName: 'MacBook Pro');
      for (final item in snapshot.timeline) {
        if (item is AssistantMarkdownItem) {
          expect(item.markdown, isNot(contains('callback_log')));
        }
        if (item is ProcessTraceGroupItem) {
          expect(item.steps.join(' '), isNot(contains('grep_search')));
        }
      }

      final mainTrace = snapshot.timeline
          .whereType<ProcessTraceGroupItem>()
          .singleWhere((g) => g.id == 'trace-turn-active-5');
      expect(mainTrace.linkedSubagentIds, <String>['sub-1']);

      final subThread = snapshot.subagentThreads['sub-1']!;
      expect(subThread.displayTitle, '支付契约审查员');
      expect(subThread.statusLabel, '执行中');
      expect(subThread.isRunning, isTrue);
      expect(subThread.canCancel, isTrue);
      expect(subThread.parentToolCallId, 'tc-main-spawn');
      expect(subThread.modelLabel, 'claude-sonnet-4-6');
      expect(subThread.thinkingPreview, contains('正在检索订单流水唯一约束定义'));
      expect(subThread.items.whereType<ProcessTraceGroupItem>().single.steps, contains('执行 grep_search'));
      expect(
        subThread.items.whereType<AssistantMarkdownItem>().single.markdown,
        '子代理结论：callback_log 缺少复合唯一索引',
      );
      expect(subThread.messages.single.content, '已回传索引修复建议清单');

      // 验证实时流重连收到已归约的旧 seq 时幂等跳过，新 seq 正常增量追加
      final afterDup = SubagentThreadReducer.appendTextDelta(
        snapshot.subagentThreads,
        subagentId: 'sub-1',
        seq: 15,
        itemId: 'msg-sub-1',
        delta: '（重复重放帧不应拼接）',
      );
      final afterFresh = SubagentThreadReducer.appendTextDelta(
        afterDup,
        subagentId: 'sub-1',
        seq: 17,
        itemId: 'msg-sub-1',
        delta: '，建议补充迁移脚本。',
      );
      expect(
        afterFresh['sub-1']!.items.whereType<AssistantMarkdownItem>().single.markdown,
        '子代理结论：callback_log 缺少复合唯一索引，建议补充迁移脚本。',
      );
    });
  });

  group('S02 SubSession 控制权三态映射与插件宿主写操作审批归并', () {
    test('mapControlMode 三态映射及横幅可见性不变量', () {
      expect(
        GrpcSessionRepository.mapControlMode(commonv1.SessionControlMode.SESSION_CONTROL_MODE_USER_STANDARD),
        MobileSessionControlMode.userStandard,
      );
      expect(
        GrpcSessionRepository.mapControlMode(commonv1.SessionControlMode.SESSION_CONTROL_MODE_AI_MANAGED),
        MobileSessionControlMode.aiManaged,
      );
      expect(
        GrpcSessionRepository.mapControlMode(commonv1.SessionControlMode.SESSION_CONTROL_MODE_USER_TAKEN_OVER),
        MobileSessionControlMode.userTakenOver,
      );

      const standardBanner = SessionControlBannerState();
      expect(standardBanner.shouldShowBanner, isFalse);
      final aiBanner = standardBanner.copyWith(
        mode: MobileSessionControlMode.aiManaged,
        parentSessionId: 'sess-root',
        spawnPurpose: '独立验证迁移回归',
      );
      expect(aiBanner.isAiManaged, isTrue);
      expect(aiBanner.shouldShowBanner, isTrue);
    });

    test('PluginApprovalCoordinator：upsert、reconcilePending、过期判定、会话过滤与自然中文标签', () {
      const aSession = PendingPluginApproval(
        approvalId: 'pa-1',
        pluginId: 'verdor-github',
        pluginDisplayName: 'GitHub 协作',
        actionKind: 'workspace_edit',
        targetSummary: 'lib/main.dart',
        previewDiff: '@@ -1 +1 @@\n-old\n+new',
        projectId: 'proj-alpha',
        sessionId: 'sess-1',
        createdAtMs: 1000,
        expiresAtMs: 5000,
      );
      const aProjectWide = PendingPluginApproval(
        approvalId: 'pa-2',
        pluginId: 'verdor-git',
        pluginDisplayName: 'Git 助手',
        actionKind: 'git_commit',
        targetSummary: '提交 3 个文件',
        projectId: 'proj-alpha',
        createdAtMs: 2000,
        expiresAtMs: 8000,
      );
      const aOtherSession = PendingPluginApproval(
        approvalId: 'pa-3',
        pluginId: 'verdor-git',
        pluginDisplayName: 'Git 助手',
        actionKind: 'git_worktree_create',
        targetSummary: 'feat/isolation',
        projectId: 'proj-alpha',
        sessionId: 'sess-other',
        createdAtMs: 3000,
      );
      const aLocalResolved = PendingPluginApproval(
        approvalId: 'pa-0',
        pluginId: 'verdor-bot',
        pluginDisplayName: '自动化助手',
        actionKind: 'session_deliver',
        targetSummary: '投递验收结论',
        lifecycle: PluginApprovalLifecycle.approved,
        createdAtMs: 500,
        resolvedAtMs: 900,
      );

      var list = PluginApprovalCoordinator.upsert(const <PendingPluginApproval>[aLocalResolved], aSession);
      list = PluginApprovalCoordinator.upsert(list, aSession.copyWith(reason: '更新说明'));
      expect(list.where((e) => e.approvalId == 'pa-1'), hasLength(1));
      expect(list.firstWhere((e) => e.approvalId == 'pa-1').reason, '更新说明');

      final reconciled = PluginApprovalCoordinator.reconcilePending(
        <PendingPluginApproval>[
          ...list,
          const PendingPluginApproval(
            approvalId: 'pa-stale-pending',
            pluginId: 'p',
            pluginDisplayName: '旧待决',
            actionKind: 'git_stage',
            targetSummary: 'a.dart',
            createdAtMs: 1500,
          ),
        ],
        <PendingPluginApproval>[aSession, aProjectWide, aOtherSession],
      );
      expect(reconciled.map((e) => e.approvalId).toList(), <String>['pa-3', 'pa-2', 'pa-1', 'pa-0']);
      expect(aSession.hasPreviewDiff, isTrue);
      expect(aSession.isActionableAt(nowMs: 4999), isTrue);
      expect(aSession.isActionableAt(nowMs: 5000), isFalse);

      final forSess1At6000 = PluginApprovalCoordinator.pendingForSession(
        reconciled,
        sessionId: 'sess-1',
        projectId: 'proj-alpha',
        nowMs: 6000,
      );
      expect(forSess1At6000.map((e) => e.approvalId).toList(), <String>['pa-2']);

      const expectedLabels = <String, String>{
        'workspace_edit': '修改工作区文件',
        'git_stage': '暂存代码改动',
        'git_commit': '创建代码提交',
        'git_worktree_create': '新建分支工作树',
        'session_deliver': '向对话投递消息',
        'custom_extension_op': '执行扩展写操作',
      };
      for (final entry in expectedLabels.entries) {
        final item = PendingPluginApproval(
          approvalId: 'k-${entry.key}',
          pluginId: 'plg',
          pluginDisplayName: '插件',
          actionKind: entry.key,
          targetSummary: 'target',
        );
        expect(item.actionKindLabel, entry.value);
      }
    });
  });

  group('R01–R02 检查点多挂载同名文件区分与历史消息分页去重合并', () {
    test('R01 CheckpointFileChangeItem.displayPath 精确区分多挂载同名 README.md 与主挂载单仓', () {
      const docsReadme = CheckpointFileChangeItem(
        mountKey: 'docs', mountAlias: 'VerdorDocument', path: 'README.md', additions: 12,
      );
      const daemonReadme = CheckpointFileChangeItem(
        mountKey: 'daemon', mountAlias: 'VerdorDaemon', path: 'README.md', additions: 5,
      );
      const primaryReadme = CheckpointFileChangeItem(
        mountKey: 'primary', mountAlias: 'primary', path: 'README.md', additions: 3,
      );

      expect(docsReadme.mountKey, isNot(equals(daemonReadme.mountKey)));
      expect(docsReadme.displayPath, 'VerdorDocument/README.md');
      expect(daemonReadme.displayPath, 'VerdorDaemon/README.md');
      expect(primaryReadme.displayPath, 'README.md');
    });

    test('R02 分页旧消息经 TimelineReducer.merge 与主时间线按 seq/subOrder 稳定合并且边界零重复', () {
      final currentWindow = GrpcSessionRepository.mapStoredMessages(<sessionv1.StoredMessage>[
        _textMsg('msg-20', 20, sessionv1.MessageRole.MESSAGE_ROLE_USER, '第 20 序边界用户消息'),
        _textMsg('msg-21', 21, sessionv1.MessageRole.MESSAGE_ROLE_ASSISTANT, '第 21 序最新回复'),
      ]).items;

      final olderPage = GrpcSessionRepository.mapStoredMessages(<sessionv1.StoredMessage>[
        _textMsg('msg-18', 18, sessionv1.MessageRole.MESSAGE_ROLE_USER, '第 18 序更早提问'),
        sessionv1.StoredMessage(
          messageId: 'msg-19',
          seq: Int64(19),
          role: sessionv1.MessageRole.MESSAGE_ROLE_ASSISTANT,
          blocks: <sessionv1.ContentBlock>[
            sessionv1.ContentBlock(
              toolUse: sessionv1.ToolUseContentBlock(toolCallId: 'tc-19', toolName: 'read_file'),
            ),
            sessionv1.ContentBlock(text: sessionv1.TextContentBlock(text: '第 19 序历史分析')),
          ],
        ),
        _textMsg('msg-20', 20, sessionv1.MessageRole.MESSAGE_ROLE_USER, '第 20 序边界用户消息'),
      ]).items;

      final merged = TimelineReducer.merge(currentWindow, olderPage);
      expect(merged.map((e) => e.id).toList(), <String>['msg-18', 'msg-19-trace', 'msg-19', 'msg-20', 'msg-21']);
      expect(merged.map((e) => e.seq).toList(), <int>[18, 19, 19, 20, 21]);
    });
  });
}

// ==============================
// 私有测试消息构造辅助
// ==============================

sessionv1.StoredMessage _textMsg(String id, int seq, sessionv1.MessageRole role, String text) {
  return sessionv1.StoredMessage(
    messageId: id,
    seq: Int64(seq),
    role: role,
    blocks: <sessionv1.ContentBlock>[
      sessionv1.ContentBlock(text: sessionv1.TextContentBlock(text: text)),
    ],
  );
}
