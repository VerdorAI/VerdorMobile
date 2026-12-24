/// 进程内 gRPC 用量、技能、元数据更新与旧 Daemon 优雅降级集成测试（`<= 400` 行）。
library;

import 'dart:io';

import 'package:fixnum/fixnum.dart';
import 'package:grpc/grpc.dart';
import 'package:test/test.dart';
import 'package:verdor_mobile/core/gen/verdor/core/v1/common.pb.dart'
    as commonpb;
import 'package:verdor_mobile/core/gen/verdor/core/v1/common.pbenum.dart'
    as commonv1;
import 'package:verdor_mobile/core/gen/verdor/core/v1/session.pbgrpc.dart'
    as sessionv1;
import 'package:verdor_mobile/core/gen/verdor/core/v1/usage.pbgrpc.dart'
    as usagev1;
import 'package:verdor_mobile/core/gen/verdor/core/v1/workspace.pbgrpc.dart'
    as wsv1;
import 'package:verdor_mobile/data/grpc_mobile_repositories.dart';
import 'package:verdor_mobile/transport/grpc_channel_factory.dart';

void main() {
  test('旧版 Daemon 未实现 UsageService 时 GrpcUsageRepository 温和降级', () async {
    final legacyServer = Server.create(services: <Service>[]);
    await legacyServer.serve(address: InternetAddress.loopbackIPv4, port: 0);
    final ch = GrpcChannelFactory.createInsecureLoopbackChannel(
      port: legacyServer.port!,
    );

    final overview = await GrpcUsageRepository(ch).getUsageOverview();
    expect(overview.unsupportedByDaemon, isTrue);
    expect(overview.providers, isEmpty);

    await ch.shutdown();
    await legacyServer.shutdown();
  });

  test('新版 Daemon 完整返回 Usage、Skills 与 SessionMetadata/Archive', () async {
    final server = Server.create(
      services: <Service>[
        _MockUsageService(),
        _MockExtendedSessionService(),
        _MockExtendedWorkspaceService(),
      ],
    );
    await server.serve(address: InternetAddress.loopbackIPv4, port: 0);
    final ch = GrpcChannelFactory.createInsecureLoopbackChannel(
      port: server.port!,
    );

    final overview = await GrpcUsageRepository(ch).getUsageOverview();
    expect(overview.unsupportedByDaemon, isFalse);
    expect(overview.providers, hasLength(1));
    expect(overview.providers.first.displayName, 'Claude Code');
    expect(overview.providers.first.remainingPercent, 72);
    expect(overview.dailyTrend, hasLength(2));

    final sessionRepo = GrpcSessionRepository(ch);
    final updated = await sessionRepo.updateSessionMetadata(
      deviceId: 'dev-1',
      sessionId: 'sess-9',
      title: '已重命名对话',
      pinned: true,
      lastReadSeq: 42,
    );
    expect(updated.title, '已重命名对话');
    expect(updated.pinned, isTrue);
    expect(updated.lastReadSeq, 42);

    await sessionRepo.archiveSession('sess-9');
    final cfgAck = await sessionRepo.setConfigOption(
      sessionId: 'sess-9',
      clientCmdId: 'cfg-1',
      optionId: 'model',
      value: 'claude-sonnet',
    );
    expect(cfgAck.status, commonv1.CommandAckStatus.COMMAND_ACK_STATUS_ACCEPTED);

    final wsRepo = GrpcWorkspaceRepository(ch);
    final skills = await wsRepo.listSkills(workspaceRoot: '/repo');
    expect(skills.single.name, 'flutter-doc');
    await wsRepo.updateSessionSkills(
      sessionId: 'sess-9',
      enabledSkillNames: const <String>['flutter-doc'],
    );

    await ch.shutdown();
    await server.shutdown();
  });
}

class _MockUsageService extends usagev1.UsageServiceBase {
  @override
  Future<usagev1.GetUsageOverviewResponse> getUsageOverview(
    ServiceCall call,
    usagev1.GetUsageOverviewRequest request,
  ) async {
    return usagev1.GetUsageOverviewResponse(
      providers: <usagev1.ProviderQuotaSnapshot>[
        usagev1.ProviderQuotaSnapshot(
          providerId: 'claude',
          displayName: 'Claude Code',
          harnessKind: commonv1.HarnessKind.HARNESS_KIND_CLAUDE_CODE,
          planLabel: 'Max',
          rangeTurnCount: 12,
          windows: <usagev1.QuotaWindow>[
            usagev1.QuotaWindow(
              windowId: '5h',
              label: '5 小时窗口',
              usedPercent: 28,
              isPrimary: true,
            ),
          ],
        ),
      ],
      dailyBuckets: <usagev1.UsageDailyBucket>[
        usagev1.UsageDailyBucket(
          dayKey: '2026-12-23',
          turnCount: 4,
          total: commonpb.UsageMetrics(
            inputTokens: Int64(30000),
            outputTokens: Int64(12000),
          ),
        ),
        usagev1.UsageDailyBucket(
          dayKey: '2026-12-24',
          turnCount: 8,
          total: commonpb.UsageMetrics(
            inputTokens: Int64(100000),
            outputTokens: Int64(43000),
          ),
        ),
      ],
    );
  }

  @override
  dynamic noSuchMethod(Invocation invocation) => super.noSuchMethod(invocation);
}

class _MockExtendedSessionService extends sessionv1.SessionServiceBase {
  @override
  Future<sessionv1.UpdateSessionMetadataResponse> updateSessionMetadata(
    ServiceCall call,
    sessionv1.UpdateSessionMetadataRequest request,
  ) async {
    return sessionv1.UpdateSessionMetadataResponse(
      session: sessionv1.SessionSummary(
        sessionId: request.sessionId,
        title: request.title,
        pinned: request.pinned,
        lastReadSeq: request.lastReadSeq,
        latestSeq: request.lastReadSeq,
      ),
    );
  }

  @override
  Future<sessionv1.ArchiveSessionResponse> archiveSession(
    ServiceCall call,
    sessionv1.ArchiveSessionRequest request,
  ) async => sessionv1.ArchiveSessionResponse();

  @override
  Future<sessionv1.SendSessionCommandResponse> sendSessionCommand(
    ServiceCall call,
    sessionv1.SendSessionCommandRequest request,
  ) async => sessionv1.SendSessionCommandResponse(
    status: commonv1.CommandAckStatus.COMMAND_ACK_STATUS_ACCEPTED,
    seq: Int64(43),
  );

  @override
  dynamic noSuchMethod(Invocation invocation) => super.noSuchMethod(invocation);
}

class _MockExtendedWorkspaceService extends wsv1.WorkspaceServiceBase {
  @override
  Future<wsv1.ListSkillsResponse> listSkills(
    ServiceCall call,
    wsv1.ListSkillsRequest request,
  ) async => wsv1.ListSkillsResponse(
    skills: <wsv1.SkillInfo>[
      wsv1.SkillInfo(name: 'flutter-doc', description: 'Dartdoc 注释规范'),
    ],
  );

  @override
  Future<wsv1.UpdateSessionSkillsResponse> updateSessionSkills(
    ServiceCall call,
    wsv1.UpdateSessionSkillsRequest request,
  ) async => wsv1.UpdateSessionSkillsResponse();

  @override
  dynamic noSuchMethod(Invocation invocation) => super.noSuchMethod(invocation);
}
