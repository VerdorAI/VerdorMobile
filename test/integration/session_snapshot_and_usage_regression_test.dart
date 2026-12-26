/// `[MOB-02 & MOB-05]` 会话快照不伪造 `seq + 1`、SYSTEM/TOOL 角色隔离、
/// 隐藏 `proj_...` 与 `p/<hash>` 投影哈希、用量 NaN 防护与缓存 Token 汇总集成测试（`<= 400` 行）。
library;

import 'dart:io';

import 'package:fixnum/fixnum.dart';
import 'package:grpc/grpc.dart';
import 'package:test/test.dart';
import 'package:verdor_mobile/core/gen/verdor/core/v1/common.pb.dart'
    as commonpb;
import 'package:verdor_mobile/core/gen/verdor/core/v1/project.pb.dart'
    as projv1;
import 'package:verdor_mobile/core/gen/verdor/core/v1/session.pbgrpc.dart'
    as sessionv1;
import 'package:verdor_mobile/core/gen/verdor/core/v1/usage.pb.dart'
    as usagev1;
import 'package:verdor_mobile/data/grpc_mobile_repositories.dart';
import 'package:verdor_mobile/domain/timeline/timeline_models.dart';
import 'package:verdor_mobile/transport/grpc_channel_factory.dart';

void main() {
  test('MOB-02：快照保留同 seq 过程轨与助手正文、隔离 SYSTEM/TOOL 角色并隐藏 proj_ 与投影目录哈希', () async {
    final server = Server.create(services: <Service>[_SnapshotRegressionService()]);
    await server.serve(address: InternetAddress.loopbackIPv4, port: 0);
    final ch = GrpcChannelFactory.createInsecureLoopbackChannel(
      port: server.port!,
    );

    try {
      final repo = GrpcSessionRepository(ch);
      final summaries = await repo.listSessions(deviceId: 'dev-1');
      expect(summaries, hasLength(3));

      // 1. 无挂载且 workspaceRoot 为 ~/.verdor/daemon/p/<16hex> 且 projectId 为 proj_... -> 「自由对话」
      expect(summaries[0].projectName, '自由对话');
      expect(summaries[0].subtitle, '自由对话');
      expect(summaries[0].projectName, isNot(contains('proj_')));
      expect(summaries[0].projectName, isNot(contains('027ff7b8902ba9d0')));

      // 2. 单仓挂载 -> 提取可读仓库名
      expect(summaries[1].projectName, 'VerdorDaemon');

      // 3. 多仓挂载 -> RepoA 等 N 项
      expect(summaries[2].projectName, 'VerdorMobile 等 2 项');

      // 4. getSessionSnapshot：助手消息(seq 11)含 toolUse + text，后接 TOOL(seq 12) 与 SYSTEM(seq 13)
      final snap = await repo.getSessionSnapshot(
        sessionId: 'sess-seq-1',
        deviceId: 'dev-1',
        deviceName: 'Mac',
      );
      final assistantItems = snap.timeline
          .whereType<AssistantMarkdownItem>()
          .toList();
      expect(assistantItems, hasLength(1));
      expect(assistantItems.single.seq, 11);
      expect(assistantItems.single.markdown, '根因已定位并修复完毕。');

      // 确认同一条助手消息拆分出的 ProcessTraceGroupItem 排在对应 AssistantMarkdownItem 之前
      final idxTrace = snap.timeline.indexWhere((e) => e.id == 'm-11-trace');
      final idxReply = snap.timeline.indexWhere((e) => e.id == 'm-11');
      expect(idxTrace, greaterThanOrEqualTo(0));
      expect(idxReply, greaterThan(idxTrace));
      expect(snap.approvals.single.projectName, '自由对话');
    } finally {
      await ch.shutdown();
      await server.shutdown();
    }
  });

  test('MOB-05：用量映射防御 NaN/Infinity 崩溃、补齐缓存读写 Token 并精确按本地今日匹配 dayKey', () {
    final overview = GrpcUsageRepository.mapOverviewResponse(
      usagev1.GetUsageOverviewResponse(
        providers: <usagev1.ProviderQuotaSnapshot>[
          usagev1.ProviderQuotaSnapshot(
            providerId: 'claude',
            displayName: 'Claude',
            windows: <usagev1.QuotaWindow>[
              usagev1.QuotaWindow(
                windowId: '5h',
                usedPercent: double.nan,
                isPrimary: true,
              ),
              usagev1.QuotaWindow(
                windowId: '7d',
                usedPercent: double.infinity,
              ),
            ],
          ),
        ],
        dailyBuckets: <usagev1.UsageDailyBucket>[
          usagev1.UsageDailyBucket(
            dayKey: '2026-12-24',
            turnCount: 3,
            total: commonpb.UsageMetrics(
              inputTokens: Int64(100),
              outputTokens: Int64(50),
              thoughtTokens: Int64(25),
              cacheReadTokens: Int64(800),
              cacheWriteTokens: Int64(225),
            ),
          ),
          usagev1.UsageDailyBucket(
            dayKey: '2026-12-26',
            turnCount: 6,
            total: commonpb.UsageMetrics(inputTokens: Int64(500)),
          ),
        ],
      ),
      now: DateTime(2026, 12, 26, 15, 30),
    );

    expect(overview.providers.single.remainingPercent, -1);
    expect(overview.providers.single.windows, hasLength(2));
    expect(overview.providers.single.windows[0].remainingPercent, 0);
    expect(overview.providers.single.windows[1].remainingPercent, 0);
    expect(overview.dailyTrend[0].dayLabel, '12-24');
    expect(overview.dailyTrend[0].totalTokens, 1200);
    expect(overview.dailyTrend[1].dayLabel, '今日');
  });
}

class _SnapshotRegressionService extends sessionv1.SessionServiceBase {
  @override
  Future<sessionv1.ListSessionsResponse> listSessions(
    ServiceCall call,
    sessionv1.ListSessionsRequest request,
  ) async {
    return sessionv1.ListSessionsResponse(
      sessions: <sessionv1.SessionSummary>[
        sessionv1.SessionSummary(
          sessionId: 's-free',
          projectId: 'proj_01jf9a8b7c6d5e4f',
          workspaceRoot: '/Users/dev/.verdor/daemon/p/027ff7b8902ba9d0',
          title: '临时构思',
        ),
        sessionv1.SessionSummary(
          sessionId: 's-single',
          projectId: '550e8400-e29b-41d4-a716-446655440000',
          workspaceRoot: '/Users/dev/.verdor/daemon/p/027ff7b8902ba9d0',
          mountedRepos: <projv1.ProjectMount>[
            projv1.ProjectMount(originRootPath: '/Users/dev/VerdorDaemon'),
          ],
          title: '单仓会话',
        ),
        sessionv1.SessionSummary(
          sessionId: 's-multi',
          projectId: 'proj_multi_99',
          mountedRepos: <projv1.ProjectMount>[
            projv1.ProjectMount(mountAlias: 'VerdorMobile'),
            projv1.ProjectMount(originRootPath: '/Users/dev/VerdorDesktop'),
          ],
          title: '多仓联调',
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
        projectId: 'proj_01jf9a8b7c6d5e4f',
        workspaceRoot: '/Users/dev/.verdor/daemon/p/027ff7b8902ba9d0',
      ),
      latestSeq: Int64(14),
      messages: <sessionv1.StoredMessage>[
        sessionv1.StoredMessage(
          messageId: 'm-10',
          seq: Int64(10),
          role: sessionv1.MessageRole.MESSAGE_ROLE_USER,
          blocks: <sessionv1.ContentBlock>[
            sessionv1.ContentBlock(text: sessionv1.TextContentBlock(text: '定位问题')),
          ],
        ),
        sessionv1.StoredMessage(
          messageId: 'm-11',
          seq: Int64(11),
          role: sessionv1.MessageRole.MESSAGE_ROLE_ASSISTANT,
          blocks: <sessionv1.ContentBlock>[
            sessionv1.ContentBlock(
              toolUse: sessionv1.ToolUseContentBlock(
                toolCallId: 'tc-1',
                toolName: 'read_file',
              ),
            ),
            sessionv1.ContentBlock(
              text: sessionv1.TextContentBlock(text: '根因已定位并修复完毕。'),
            ),
          ],
        ),
        sessionv1.StoredMessage(
          messageId: 'm-12',
          seq: Int64(12),
          role: sessionv1.MessageRole.MESSAGE_ROLE_TOOL,
          blocks: <sessionv1.ContentBlock>[
            sessionv1.ContentBlock(
              toolResult: sessionv1.ToolResultContentBlock(
                toolCallId: 'tc-1',
                toolName: 'read_file',
                output: 'raw file body',
              ),
            ),
            sessionv1.ContentBlock(
              text: sessionv1.TextContentBlock(text: '工具原始文本不得渲染为助手气泡'),
            ),
          ],
        ),
        sessionv1.StoredMessage(
          messageId: 'm-13',
          seq: Int64(13),
          role: sessionv1.MessageRole.MESSAGE_ROLE_SYSTEM,
          blocks: <sessionv1.ContentBlock>[
            sessionv1.ContentBlock(
              text: sessionv1.TextContentBlock(text: '系统消息不得渲染为助手气泡'),
            ),
          ],
        ),
        sessionv1.StoredMessage(
          messageId: 'm-14',
          seq: Int64(14),
          role: sessionv1.MessageRole.MESSAGE_ROLE_USER,
          blocks: <sessionv1.ContentBlock>[
            sessionv1.ContentBlock(text: sessionv1.TextContentBlock(text: '收到')),
          ],
        ),
      ],
      pendingApprovals: <sessionv1.PendingApproval>[
        sessionv1.PendingApproval(
          approvalId: 'ap-1',
          sessionId: request.sessionId,
          toolName: 'read_file',
          reason: '读取配置',
        ),
      ],
    );
  }

  @override
  dynamic noSuchMethod(Invocation invocation) => super.noSuchMethod(invocation);
}
