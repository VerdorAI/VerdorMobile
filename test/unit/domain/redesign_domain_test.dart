/// 移动端纯 Dart 领域模型、魔术链白名单与双配色正交枚举单测（`design/0018`、`design/0047`、`design/0083`）。
library;

import 'package:test/test.dart';
import 'package:verdor_mobile/data/mobile_repositories.dart';
import 'package:verdor_mobile/domain/recovery/magic_link_parser.dart';
import 'package:verdor_mobile/domain/timeline/plan_extractor.dart';
import 'package:verdor_mobile/domain/workspace/mobile_domain_models.dart';

void main() {
  group('extractSessionPlanEntries 计划归约与 M06 清空语义', () {
    test('支持 update_steps 5 态映射与多工具别名', () {
      final events = <PlanToolEvent>[
        const PlanToolEvent(
          toolName: 'update_steps',
          inputJson: '''
          {
            "steps": [
              {"title": "同步 15 份 Proto 契约", "status": "done"},
              {"title": "落地双配色四态主题与手势全屏壳层", "status": "in_progress"},
              {"title": "加固三端原生安全桥接", "status": "pending"},
              {"title": "旧版实验项", "status": "skipped"},
              {"title": "异常检测项", "status": "failed"}
            ]
          }
          ''',
        ),
      ];

      final steps = extractSessionPlanEntries(events);
      expect(steps, hasLength(5));
      expect(steps[0].status, PlanStepStatus.completed);
      expect(steps[1].status, PlanStepStatus.inProgress);
      expect(steps[2].status, PlanStepStatus.pending);
      expect(steps[3].status, PlanStepStatus.skipped);
      expect(steps[4].status, PlanStepStatus.failed);
    });

    test('支持 todo_write 字符串数组并遵守 M06 空数组清空', () {
      final events = <PlanToolEvent>[
        const PlanToolEvent(
          toolName: 'todo_write',
          inputJson: '{"todos": ["编写测试", "执行验证"]}',
        ),
        const PlanToolEvent(
          toolName: 'update_plan',
          inputJson: '{"steps": []}',
        ),
      ];

      final steps = extractSessionPlanEntries(events);
      expect(steps, isEmpty);
    });

    test('非计划类工具调用不影响既有计划列表', () {
      final events = <PlanToolEvent>[
        const PlanToolEvent(
          toolName: 'write_todos',
          inputJson: '{"items": [{"content": "核对 Diff", "status": "active"}]}',
        ),
        const PlanToolEvent(
          toolName: 'bash',
          inputJson: '{"command": "go test ./..."}',
        ),
      ];

      final steps = extractSessionPlanEntries(events);
      expect(steps, hasLength(1));
      expect(steps.first.title, '核对 Diff');
      expect(steps.first.status, PlanStepStatus.inProgress);
    });
  });

  group('VerdorMagicLinkParser 白名单校验（design/0047）', () {
    test('允许 verdor://oauth/callback、connect?mode=direct 与 hub/login', () {
      final oauth = VerdorMagicLinkParser.parse(
        'verdor://oauth/callback?code=vhuba_123&state=abc',
      );
      expect(oauth, isA<OAuthCallbackMagicLink>());

      final direct = VerdorMagicLinkParser.parse(
        'verdor://connect?mode=direct&endpoint=192.168.1.20:4820&fingerprint=abcdef1234567890&label=MacBook',
      );
      expect(direct, isA<DirectConnectMagicLink>());
      final dc = direct as DirectConnectMagicLink;
      expect(dc.endpoint, '192.168.1.20:4820');
      expect(dc.fingerprint, 'abcdef1234567890');
      expect(dc.label, 'MacBook');

      final login = VerdorMagicLinkParser.parse(
        'verdor://hub/login?hub=https://hub.verdor.dev',
      );
      expect(login, isA<HubLoginMagicLink>());
      expect((login as HubLoginMagicLink).hubUrl, 'https://hub.verdor.dev');
    });

    test('显式拦截 verdor://hub/pair 防误销一次性节点配对码', () {
      final blocked = VerdorMagicLinkParser.parse(
        'verdor://hub/pair?code=vhubn_secret_once',
      );
      expect(blocked, isA<BlockedHubPairMagicLink>());
      expect(
        (blocked as BlockedHubPairMagicLink).reason,
        contains('电脑端'),
      );
    });

    test('拒绝超长 > 2048B 链接、非法协议与未知路径', () {
      final oversized = 'verdor://hub/login?hub=https://hub.verdor.dev&x=${'a' * 2048}';
      expect(VerdorMagicLinkParser.parse(oversized), isA<InvalidMagicLink>());
      expect(
        VerdorMagicLinkParser.parse('https://evil.example/pair'),
        isA<InvalidMagicLink>(),
      );
      expect(
        VerdorMagicLinkParser.parse('verdor://pair?foo=bar'),
        isA<InvalidMagicLink>(),
      );
    });
  });

  group('四态语义书脊、复合已审阅键与多机缓存', () {
    test('SessionSummary 四态书脊严格遵循 需处理 > 运行中 > 新完成 > 空闲', () {
      const base = SessionSummary(
        sessionId: 's1',
        projectName: 'VerdorDaemon',
        branchName: 'main',
        deviceId: 'dev-1',
        title: '重构支付锁',
        subtitle: '',
        timeLabel: '刚刚',
      );

      expect(base.spineKind, SessionSpineKind.idle);
      expect(
        base.copyWith(latestSeq: 20, lastReadSeq: 12).spineKind,
        SessionSpineKind.newlyCompleted,
      );
      expect(
        base.copyWith(latestSeq: 20, lastReadSeq: 20).spineKind,
        SessionSpineKind.idle,
      );
      expect(
        base.copyWith(isRunning: true, latestSeq: 20, lastReadSeq: 12).spineKind,
        SessionSpineKind.running,
      );
      expect(
        base.copyWith(hasPendingApproval: true, isRunning: true).spineKind,
        SessionSpineKind.actionRequired,
      );
    });

    test('ReviewedFileKey 变更 Diff 内容后复合键自动失效', () {
      final hashA = ReviewedFileKey.hashDiffContent('+line1\n-line0');
      final hashB = ReviewedFileKey.hashDiffContent('+line1\n+line2');
      final keyA = ReviewedFileKey(
        daemonId: 'd1',
        workspaceRoot: '/repo',
        relativePath: 'a.go',
        diffContentHash: hashA,
      );
      final keyB = ReviewedFileKey(
        daemonId: 'd1',
        workspaceRoot: '/repo',
        relativePath: 'a.go',
        diffContentHash: hashB,
      );
      expect(keyA.toStorageKey(), isNot(equals(keyB.toStorageKey())));
    });

    test('DeviceSummaryCacheEntry JSON 往返序列化无损保留多机摘要', () {
      const entry = DeviceSummaryCacheEntry(
        daemonId: 'mac-pro',
        latencyMs: 18,
        projectCount: 4,
        runningSessionCount: 1,
        updatedAtMs: 1735000000000,
        recentSessionTitles: <CachedSessionDigest>[
          CachedSessionDigest(
            sessionId: 'sess-1',
            daemonId: 'mac-pro',
            deviceName: 'MacBook Pro',
            projectName: 'VerdorDaemon',
            title: '修复回调幂等锁',
            timeLabel: '运行中',
            agentKind: 'claude',
            spineKind: SessionSpineKind.running,
            pinned: true,
          ),
        ],
      );

      final json = entry.toJson();
      expect(json.containsKey('latencyMs'), isFalse);
      final restored = DeviceSummaryCacheEntry.fromJson(json);
      expect(restored.daemonId, 'mac-pro');
      // BUG 0184：瞬时往返延迟严禁落盘永久冻结，恢复后应为空等待实时采样刷新。
      expect(restored.latencyMs, isNull);
      expect(restored.projectCount, 4);
      expect(restored.recentSessionTitles, hasLength(1));
      expect(restored.recentSessionTitles.first.spineKind, SessionSpineKind.running);
      expect(restored.recentSessionTitles.first.pinned, isTrue);
    });
  });

  group('ColorPalette 与 ThemePreference 正交枚举契约（design/0083）', () {
    test('ColorPalette 枚举顺序锁定默认琴漆朱批首位与月下竹影次位且名称稳定', () {
      expect(
        ColorPalette.values,
        equals(<ColorPalette>[ColorPalette.qinqi, ColorPalette.moon]),
      );
      expect(ColorPalette.qinqi.name, 'qinqi');
      expect(ColorPalette.moon.name, 'moon');
    });

    test('ThemePreference 与 MotionPreference 与双配色保持正交枚举定义', () {
      expect(
        ThemePreference.values,
        equals(<ThemePreference>[
          ThemePreference.light,
          ThemePreference.dark,
          ThemePreference.system,
        ]),
      );
      expect(
        MotionPreference.values,
        equals(<MotionPreference>[
          MotionPreference.standard,
          MotionPreference.reduced,
        ]),
      );
    });
  });
}
