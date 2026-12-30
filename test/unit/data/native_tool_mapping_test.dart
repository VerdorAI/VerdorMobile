/// Proto `ToolInvocationMeta` 映射、高低信号分流、活跃轮重连水合与高危审批判定单测（`design/0093`，`spec/0003` <= 400 行）。
library;

import 'package:fixnum/fixnum.dart';
import 'package:test/test.dart';
import 'package:verdor_mobile/core/gen/verdor/core/v1/native_tool.pb.dart'
    as ntpb;
import 'package:verdor_mobile/core/gen/verdor/core/v1/session.pb.dart'
    as sessionv1;
import 'package:verdor_mobile/data/grpc_mobile_repositories.dart';
import 'package:verdor_mobile/data/native_tool_mapper.dart';
import 'package:verdor_mobile/domain/timeline/timeline_models.dart';

typedef _Dom = ntpb.NativeToolDomain;
typedef _Ph = ntpb.NativeToolPhase;
typedef _BrAct = ntpb.BrowserToolAction;
typedef _ArtAct = ntpb.ArtifactToolAction;

ntpb.ToolInvocationMeta _meta(
  _Dom domain,
  String action, {
  _Ph phase = _Ph.NATIVE_TOOL_PHASE_SUCCEEDED,
  String execId = '',
  ntpb.BrowserToolDetail? browser,
  ntpb.ArtifactToolDetail? artifact,
  ntpb.CommentToolDetail? comment,
  ntpb.ComputerToolDetail? computer,
  ntpb.SubsessionToolDetail? subsession,
  ntpb.WorkspaceMountToolDetail? workspaceMount,
  ntpb.AutomationToolDetail? automation,
  ntpb.SkillToolDetail? skill,
  ntpb.SessionMetaToolDetail? sessionMeta,
}) => ntpb.ToolInvocationMeta(
  origin: ntpb.ToolOrigin.TOOL_ORIGIN_VERDOR_NATIVE,
  nativeDomain: domain,
  nativeAction: action,
  nativeExecutionId: execId,
  phase: phase,
  browser: browser,
  artifact: artifact,
  comment: comment,
  computer: computer,
  subsession: subsession,
  workspaceMount: workspaceMount,
  automation: automation,
  skill: skill,
  sessionMeta: sessionMeta,
);

void main() {
  group('NativeToolMapper Proto 映射与高低信号分流', () {
    test('HARNESS_BUILTIN 返回 null，第一方产物元信息正确映射并清洗虚拟路径', () {
      final builtin = ntpb.ToolInvocationMeta(
        origin: ntpb.ToolOrigin.TOOL_ORIGIN_HARNESS_BUILTIN,
        canonicalName: 'read_file',
      );
      expect(NativeToolMapper.fromProto(builtin, toolCallId: 'tc-1'), isNull);

      final artMeta = _meta(
        _Dom.NATIVE_TOOL_DOMAIN_ARTIFACT,
        'create',
        execId: 'nt_art_1',
        phase: _Ph.NATIVE_TOOL_PHASE_PREPARING,
        artifact: ntpb.ArtifactToolDetail(
          action: _ArtAct.ARTIFACT_TOOL_ACTION_CREATE,
          title: '发布说明',
          typeName: 'document',
          linkedRelativePath: '.verdor/daemon/p/0123456789abcdef/secret.md',
        ),
      );
      final art = NativeToolMapper.fromProto(artMeta, toolCallId: 'tc_art_1')!
          as ArtifactNativeToolCard;
      expect(art.phase, NativeToolPhase.preparing);
      expect(art.title, '发布说明');
      expect(art.linkedRelativePath, isEmpty);
      expect(NativeToolMapper.shouldPromoteToNativeCard(art), isTrue);
    });

    test('高低信号分流防小屏刷屏，且 Computer 严格落实 C5 脱敏中文短句', () {
      final highMetas = <ntpb.ToolInvocationMeta>[
        _meta(
          _Dom.NATIVE_TOOL_DOMAIN_BROWSER,
          'open',
          browser: ntpb.BrowserToolDetail(action: _BrAct.BROWSER_TOOL_ACTION_OPEN, displayHost: 'docs.verdor.dev'),
        ),
        _meta(
          _Dom.NATIVE_TOOL_DOMAIN_BROWSER,
          'screenshot',
          browser: ntpb.BrowserToolDetail(action: _BrAct.BROWSER_TOOL_ACTION_SCREENSHOT, hasScreenshot: true),
        ),
        _meta(
          _Dom.NATIVE_TOOL_DOMAIN_BROWSER,
          'click',
          phase: _Ph.NATIVE_TOOL_PHASE_FAILED,
          browser: ntpb.BrowserToolDetail(action: _BrAct.BROWSER_TOOL_ACTION_CLICK),
        ),
        _meta(
          _Dom.NATIVE_TOOL_DOMAIN_COMMENT,
          'reply',
          comment: ntpb.CommentToolDetail(action: ntpb.CommentToolAction.COMMENT_TOOL_ACTION_REPLY),
        ),
        _meta(
          _Dom.NATIVE_TOOL_DOMAIN_SUBSESSION,
          'spawn',
          phase: _Ph.NATIVE_TOOL_PHASE_RUNNING,
          subsession: ntpb.SubsessionToolDetail(action: 'spawn', title: '并发子任务'),
        ),
      ];
      for (final m in highMetas) {
        expect(NativeToolMapper.shouldPromoteToNativeCard(NativeToolMapper.fromProto(m, toolCallId: 'tc_h')!), isTrue);
      }

      final browserClick = NativeToolMapper.fromProto(
        _meta(
          _Dom.NATIVE_TOOL_DOMAIN_BROWSER,
          'click',
          browser: ntpb.BrowserToolDetail(action: _BrAct.BROWSER_TOOL_ACTION_CLICK, targetLabel: '提交按钮'),
        ),
        toolCallId: 'tc_click',
      )!;
      expect(NativeToolMapper.shouldPromoteToNativeCard(browserClick), isFalse);
      expect(NativeToolMapper.formatLowSignalTraceStep(browserClick), '点击页面元素「提交按钮」');

      final artRead = NativeToolMapper.fromProto(
        _meta(
          _Dom.NATIVE_TOOL_DOMAIN_ARTIFACT,
          'read',
          artifact: ntpb.ArtifactToolDetail(action: _ArtAct.ARTIFACT_TOOL_ACTION_READ, title: '接口文档'),
        ),
        toolCallId: 'tc_read',
      )!;
      expect(NativeToolMapper.shouldPromoteToNativeCard(artRead), isFalse);
      expect(NativeToolMapper.formatLowSignalTraceStep(artRead), '读取产物「接口文档」');

      final computerAct = NativeToolMapper.fromProto(
        _meta(
          _Dom.NATIVE_TOOL_DOMAIN_COMPUTER,
          'act',
          computer: ntpb.ComputerToolDetail(
            action: ntpb.ComputerToolAction.COMPUTER_TOOL_ACTION_ACT,
            actCategory: 'type',
            appDisplayName: 'Xcode',
            redacted: false,
          ),
        ),
        toolCallId: 'tc_comp',
      )! as ComputerNativeToolCard;
      expect(computerAct.redacted, isTrue);
      expect(NativeToolMapper.shouldPromoteToNativeCard(computerAct), isFalse);
      expect(NativeToolMapper.formatLowSignalTraceStep(computerAct), '在应用「Xcode」执行输入操作（已脱敏）');

      final skillRead = NativeToolMapper.fromProto(
        _meta(
          _Dom.NATIVE_TOOL_DOMAIN_SKILL,
          'read',
          skill: ntpb.SkillToolDetail(action: 'read', skillName: 'flutter-doc'),
        ),
        toolCallId: 'tc_skill',
      )!;
      expect(NativeToolMapper.shouldPromoteToNativeCard(skillRead), isFalse);
      expect(NativeToolMapper.formatLowSignalTraceStep(skillRead), '读取技能说明 · 「flutter-doc」');
    });
  });

  group('快照水合（历史消息 + 活跃轮 recentEvents 重连恢复）', () {
    test('消费历史 toolMeta 并仅水合活跃轮主线 recentEvents（保留 WAITING_HUMAN 与隔离外部子代理）', () {
      final histRunning = _meta(
        _Dom.NATIVE_TOOL_DOMAIN_ARTIFACT,
        'create',
        phase: _Ph.NATIVE_TOOL_PHASE_RUNNING,
        artifact: ntpb.ArtifactToolDetail(action: _ArtAct.ARTIFACT_TOOL_ACTION_CREATE, title: '历史设计稿'),
      );
      final histDone = _meta(
        _Dom.NATIVE_TOOL_DOMAIN_ARTIFACT,
        'create',
        artifact: ntpb.ArtifactToolDetail(
          action: _ArtAct.ARTIFACT_TOOL_ACTION_CREATE,
          artifactId: 'art_hist_1',
          title: '历史设计稿',
          version: Int64(2),
        ),
      );
      final resp = sessionv1.GetSessionSnapshotResponse(
        session: sessionv1.SessionSummary(sessionId: 'sess-live', activeTurnId: 'turn-active'),
        latestSeq: Int64(25),
        messages: <sessionv1.StoredMessage>[
          sessionv1.StoredMessage(
            messageId: 'm-10',
            seq: Int64(10),
            role: sessionv1.MessageRole.MESSAGE_ROLE_ASSISTANT,
            blocks: <sessionv1.ContentBlock>[
              sessionv1.ContentBlock(
                toolUse: sessionv1.ToolUseContentBlock(toolCallId: 'tc_hist_art', toolName: 'call_mcp_tool', toolMeta: histRunning),
              ),
              sessionv1.ContentBlock(
                toolResult: sessionv1.ToolResultContentBlock(toolCallId: 'tc_hist_art', toolName: 'call_mcp_tool', toolMeta: histDone),
              ),
              sessionv1.ContentBlock(text: sessionv1.TextContentBlock(text: '已生成历史设计稿。')),
            ],
          ),
        ],
        recentEvents: <sessionv1.SessionServerFrame>[
          sessionv1.SessionServerFrame(
            sessionId: 'sess-live',
            turnId: 'turn-old',
            seq: Int64(15),
            nativeToolUpdated: ntpb.NativeToolUpdatedEvent(
              toolCallId: 'tc_old',
              toolMeta: _meta(
                _Dom.NATIVE_TOOL_DOMAIN_BROWSER,
                'open',
                phase: _Ph.NATIVE_TOOL_PHASE_RUNNING,
                browser: ntpb.BrowserToolDetail(action: _BrAct.BROWSER_TOOL_ACTION_OPEN, displayHost: 'old.example.com'),
              ),
            ),
          ),
          sessionv1.SessionServerFrame(
            sessionId: 'sess-live',
            turnId: 'turn-active',
            seq: Int64(21),
            nativeToolUpdated: ntpb.NativeToolUpdatedEvent(toolCallId: 'tc_sub_only', subagentId: 'sub-9', toolMeta: histRunning),
          ),
          sessionv1.SessionServerFrame(
            sessionId: 'sess-live',
            turnId: 'turn-active',
            seq: Int64(22),
            toolCallStarted: sessionv1.ToolCallStartedEvent(
              toolCallId: 'tc_human_1',
              toolName: 'verdor_browser_temporary_release',
              toolMeta: _meta(
                _Dom.NATIVE_TOOL_DOMAIN_BROWSER,
                'temporary_release',
                execId: 'nt_human_1',
                phase: _Ph.NATIVE_TOOL_PHASE_RUNNING,
                browser: ntpb.BrowserToolDetail(action: _BrAct.BROWSER_TOOL_ACTION_TEMPORARY_RELEASE, displayHost: 'sso.verdor.dev'),
              ),
            ),
          ),
          sessionv1.SessionServerFrame(
            sessionId: 'sess-live',
            turnId: 'turn-active',
            seq: Int64(23),
            nativeToolUpdated: ntpb.NativeToolUpdatedEvent(
              toolCallId: 'tc_human_1',
              nativeExecutionId: 'nt_human_1',
              toolMeta: _meta(
                _Dom.NATIVE_TOOL_DOMAIN_BROWSER,
                'temporary_release',
                execId: 'nt_human_1',
                phase: _Ph.NATIVE_TOOL_PHASE_WAITING_HUMAN,
                browser: ntpb.BrowserToolDetail(
                  action: _BrAct.BROWSER_TOOL_ACTION_TEMPORARY_RELEASE,
                  displayHost: 'sso.verdor.dev',
                  releaseReason: '请在电脑端完成扫码认证',
                ),
              ),
            ),
          ),
        ],
      );

      final hydrated = GrpcSessionRepository.hydrateSnapshotResponse(
        resp,
        deviceId: 'dev-1',
        deviceName: 'MacBook Pro',
      );
      final nativeCards = hydrated.timeline.whereType<NativeToolCardItem>().toList();
      expect(nativeCards, hasLength(2));

      final histIdx = hydrated.timeline.indexWhere((e) => e.id == 'native-tool-tc_hist_art');
      final textIdx = hydrated.timeline.indexWhere((e) => e.id == 'm-10');
      expect(histIdx, lessThan(textIdx));
      final histCard = (hydrated.timeline[histIdx] as NativeToolCardItem).card as ArtifactNativeToolCard;
      expect(histCard.phase, NativeToolPhase.succeeded);
      expect(histCard.artifactId, 'art_hist_1');
      expect(histCard.version, 2);

      final humanCard = nativeCards.singleWhere((c) => c.id == 'native-tool-tc_human_1').card as BrowserNativeToolCard;
      expect(humanCard.phase, NativeToolPhase.waitingHuman);
      expect(humanCard.releaseReason, '请在电脑端完成扫码认证');
      expect(hydrated.timeline.any((e) => e.id.contains('tc_sub_only')), isFalse);
      expect(hydrated.timeline.any((e) => e.id.contains('tc_old')), isFalse);
    });
  });

  group('mapPendingApproval 高危域判定与自然中文摘要', () {
    test('COMPUTER / WORKSPACE_MOUNT / AUTOMATION / request_archive 强制高危且禁始终允许', () {
      final strictCases = <({String id, String tool, String rawJson, ntpb.ToolInvocationMeta meta, String mustContain})>[
        (
          id: 'ap-comp',
          tool: 'call_mcp_tool',
          rawJson: '{"text":"SUPER_SECRET_PASSWORD"}',
          meta: _meta(
            _Dom.NATIVE_TOOL_DOMAIN_COMPUTER,
            'act',
            computer: ntpb.ComputerToolDetail(
              action: ntpb.ComputerToolAction.COMPUTER_TOOL_ACTION_ACT,
              actCategory: 'type',
              appDisplayName: 'Terminal',
              redacted: true,
            ),
          ),
          mustContain: '已脱敏',
        ),
        (
          id: 'ap-mount',
          tool: 'request_project_mount',
          rawJson: '',
          meta: _meta(
            _Dom.NATIVE_TOOL_DOMAIN_WORKSPACE_MOUNT,
            'attach',
            workspaceMount: ntpb.WorkspaceMountToolDetail(action: 'attach', repoDisplayNames: <String>['VerdorMobile']),
          ),
          mustContain: 'VerdorMobile',
        ),
        (
          id: 'ap-auto',
          tool: 'create_automation',
          rawJson: '',
          meta: _meta(
            _Dom.NATIVE_TOOL_DOMAIN_AUTOMATION,
            'create',
            automation: ntpb.AutomationToolDetail(action: 'create', title: '夜间回归', triggerKind: 'cron'),
          ),
          mustContain: '夜间回归',
        ),
        (
          id: 'ap-arch',
          tool: 'request_session_archive',
          rawJson: '',
          meta: _meta(
            _Dom.NATIVE_TOOL_DOMAIN_SESSION_META,
            'request_archive',
            sessionMeta: ntpb.SessionMetaToolDetail(action: 'request_archive', worktreeAction: 'remove'),
          ),
          mustContain: '清理独立工作目录',
        ),
      ];

      for (final c in strictCases) {
        final mapped = GrpcSessionRepository.mapPendingApproval(
          sessionv1.PendingApproval(
            approvalId: c.id,
            sessionId: 's1',
            toolName: c.tool,
            inputJson: c.rawJson,
            toolMeta: c.meta,
          ),
          deviceName: 'Mac',
          projectName: '幽篁',
        );
        expect(mapped.requiresBiometric, isTrue);
        expect(mapped.disallowAllowAlways, isTrue);
        expect(mapped.commandPreview, contains(c.mustContain));
        expect(mapped.commandPreview, isNot(contains('SUPER_SECRET_PASSWORD')));
      }

      final browserOpen = GrpcSessionRepository.mapPendingApproval(
        sessionv1.PendingApproval(
          approvalId: 'ap-br',
          sessionId: 's1',
          toolName: 'verdor_browser_open',
          toolMeta: _meta(
            _Dom.NATIVE_TOOL_DOMAIN_BROWSER,
            'open',
            browser: ntpb.BrowserToolDetail(action: _BrAct.BROWSER_TOOL_ACTION_OPEN, displayHost: 'verdor.dev'),
          ),
        ),
        deviceName: 'Mac',
        projectName: '幽篁',
      );
      expect(browserOpen.requiresBiometric, isFalse);
      expect(browserOpen.disallowAllowAlways, isFalse);
      expect(browserOpen.commandPreview, contains('verdor.dev'));

      final eagerSingleUnderscore = GrpcSessionRepository.mapPendingApproval(
        sessionv1.PendingApproval(
          approvalId: 'ap-eager-single',
          sessionId: 's1',
          toolName: 'mcp_verdor-core_verdor_read_skill',
        ),
        deviceName: 'Mac',
        projectName: '幽篁',
      );
      expect(eagerSingleUnderscore.commandPreview, isNot(contains('mcp_verdor-core')));
    });
  });
}
