/// 上下文窗口六大分类构成纯 Dart 领域模型与 gRPC 快照映射单测（`design/0095`，`spec/0003` <= 400 行）。
library;

import 'package:fixnum/fixnum.dart';
import 'package:test/test.dart';
import 'package:verdor_mobile/core/gen/verdor/core/v1/session.pb.dart'
    as sessionv1;
import 'package:verdor_mobile/data/grpc_mobile_repositories.dart';
import 'package:verdor_mobile/domain/timeline/plan_extractor.dart';

void main() {
  group('ContextWindowSnapshot 与 ContextCompositionSnapshot 纯 Dart 领域契约', () {
    test('保持旧构造向后兼容并在总容量未知时不捏造分母', () {
      const legacy = ContextWindowSnapshot(
        usedTokens: 42000,
        contextWindowTokens: 200000,
      );
      expect(legacy.composition, isNull);
      expect(legacy.hasComposition, isFalse);
      expect(legacy.hasKnownWindow, isTrue);
      expect(legacy.effectiveUsedTokens, 42000);
      expect(legacy.ratio, closeTo(0.21, 1e-9));
      expect(legacy.percent, 21);
      expect(legacy.compacted, isFalse);

      const unknown = ContextWindowSnapshot(
        usedTokens: 18500,
        contextWindowTokens: 0,
      );
      expect(unknown.hasKnownWindow, isFalse);
      expect(unknown.ratio, isNull);
      expect(unknown.percent, isNull);
      expect(unknown.hasVisibleContext, isTrue);
    });

    test('nonEmptyCategories 过滤零值/未指定项并严格按六大分类规范排序', () {
      const comp = ContextCompositionSnapshot(
        mode: ContextBreakdownMode.hybridAnchored,
        anchoredTotalTokens: 100000,
        rawEstimatedTokens: 78000,
        categories: <ContextCategoryBreakdown>[
          ContextCategoryBreakdown(
            category: ContextCategory.hostAndOther,
            tokens: 22000,
          ),
          ContextCategoryBreakdown(
            category: ContextCategory.unspecified,
            tokens: 9999,
          ),
          ContextCategoryBreakdown(
            category: ContextCategory.conversation,
            tokens: 45000,
          ),
          ContextCategoryBreakdown(category: ContextCategory.skills, tokens: 0),
          ContextCategoryBreakdown(
            category: ContextCategory.toolsAndMcp,
            tokens: 18000,
            toolLoadMode: ToolSchemaLoadMode.lazy,
            itemCount: 82,
            activeCount: 3,
          ),
          ContextCategoryBreakdown(
            category: ContextCategory.systemInstructions,
            tokens: 5000,
          ),
          ContextCategoryBreakdown(
            category: ContextCategory.toolActivity,
            tokens: 10000,
          ),
        ],
      );

      final visible = comp.nonEmptyCategories;
      expect(visible.map((c) => c.category).toList(), <ContextCategory>[
        ContextCategory.systemInstructions,
        ContextCategory.toolsAndMcp,
        ContextCategory.conversation,
        ContextCategory.toolActivity,
        ContextCategory.hostAndOther,
      ]);
      expect(comp.totalCategoryTokens, 100000);
      expect(comp.effectiveTotalTokens, 100000);
      expect(comp.hasVisibleBreakdown, isTrue);
      expect(comp.shareOf(visible[2]), closeTo(0.45, 1e-9));
      expect(visible[1].isLazyTools, isTrue);
      expect(visible[0].isLazyTools, isFalse);
    });

    test('ESTIMATED_ONLY 零轮次静态预估态自动回落至构成估算总量并支持值相等比较', () {
      const sub = ContextBreakdownSubItem(
        key: 'skill:verdor-github-help',
        label: 'verdor-github-help',
        kind: 'skill_body',
        tokens: 1800,
      );
      const compA = ContextCompositionSnapshot(
        mode: ContextBreakdownMode.estimatedOnly,
        rawEstimatedTokens: 4000,
        categories: <ContextCategoryBreakdown>[
          ContextCategoryBreakdown(
            category: ContextCategory.systemInstructions,
            tokens: 2200,
            estimated: true,
          ),
          ContextCategoryBreakdown(
            category: ContextCategory.skills,
            tokens: 1800,
            estimated: true,
            itemCount: 59,
            activeCount: 1,
            subItems: <ContextBreakdownSubItem>[sub],
          ),
        ],
      );
      const compB = ContextCompositionSnapshot(
        mode: ContextBreakdownMode.estimatedOnly,
        rawEstimatedTokens: 4000,
        categories: <ContextCategoryBreakdown>[
          ContextCategoryBreakdown(
            category: ContextCategory.systemInstructions,
            tokens: 2200,
            estimated: true,
          ),
          ContextCategoryBreakdown(
            category: ContextCategory.skills,
            tokens: 1800,
            estimated: true,
            itemCount: 59,
            activeCount: 1,
            subItems: <ContextBreakdownSubItem>[sub],
          ),
        ],
      );

      expect(compA, equals(compB));
      expect(compA.hashCode, equals(compB.hashCode));
      expect(compA.isEstimatedOnly, isTrue);

      const preTurn = ContextWindowSnapshot(
        usedTokens: 0,
        contextWindowTokens: 200000,
        composition: compA,
      );
      expect(preTurn.effectiveUsedTokens, 4000);
      expect(preTurn.ratio, closeTo(0.02, 1e-9));
      expect(preTurn.percent, 2);
      expect(preTurn.hasComposition, isTrue);

      const nonEstimatedZero = ContextWindowSnapshot(
        usedTokens: 0,
        contextWindowTokens: 200000,
        composition: ContextCompositionSnapshot(
          mode: ContextBreakdownMode.hybridAnchored,
        ),
      );
      expect(nonEstimatedZero.effectiveUsedTokens, 0);
      expect(nonEstimatedZero.hasComposition, isFalse);
    });
  });

  group('GrpcSessionRepository Protobuf 映射与快照权威透传', () {
    test('mapContextWindow 完整映射六大分类、全部模式、工具加载策略与二级明细，旧版平滑置空', () {
      final legacyProto = sessionv1.ContextWindowMetrics(
        usedTokens: Int64(32000),
        maxTokens: Int64(128000),
        inputTokens: Int64(24000),
        outputTokens: Int64(8000),
      );
      final legacyMapped = GrpcSessionRepository.mapContextWindow(legacyProto);
      expect(legacyMapped.usedTokens, 32000);
      expect(legacyMapped.contextWindowTokens, 128000);
      expect(legacyMapped.inputTokens, 24000);
      expect(legacyMapped.outputTokens, 8000);
      expect(legacyMapped.composition, isNull);

      final richProto = sessionv1.ContextWindowMetrics(
        usedTokens: Int64(84000),
        maxTokens: Int64(200000),
        inputTokens: Int64(12000),
        outputTokens: Int64(3500),
        thoughtTokens: Int64(2500),
        cacheReadTokens: Int64(66000),
        cacheWriteTokens: Int64(1000),
        compacted: true,
        composition: sessionv1.ContextCompositionBreakdown(
          mode: sessionv1
              .ContextBreakdownMode
              .CONTEXT_BREAKDOWN_MODE_HYBRID_ANCHORED,
          anchoredTotalTokens: Int64(84000),
          rawEstimatedTokens: Int64(70000),
          categories: <sessionv1.ContextCategoryBreakdown>[
            sessionv1.ContextCategoryBreakdown(
              category: sessionv1
                  .ContextCategory
                  .CONTEXT_CATEGORY_SYSTEM_INSTRUCTIONS,
              tokens: Int64(4000),
              estimated: true,
              subItems: <sessionv1.ContextBreakdownSubItem>[
                sessionv1.ContextBreakdownSubItem(
                  key: 'sys:instruction',
                  kind: 'instruction',
                  tokens: Int64(4000),
                ),
              ],
            ),
            sessionv1.ContextCategoryBreakdown(
              category: sessionv1.ContextCategory.CONTEXT_CATEGORY_SKILLS,
              tokens: Int64(6000),
              estimated: true,
              itemCount: 59,
              activeCount: 1,
              subItems: <sessionv1.ContextBreakdownSubItem>[
                sessionv1.ContextBreakdownSubItem(
                  key: 'skill:verdor-github-help',
                  label: 'verdor-github-help',
                  kind: 'skill_body',
                  tokens: Int64(3200),
                ),
              ],
            ),
            sessionv1.ContextCategoryBreakdown(
              category:
                  sessionv1.ContextCategory.CONTEXT_CATEGORY_TOOLS_AND_MCP,
              tokens: Int64(12000),
              estimated: true,
              toolLoadMode:
                  sessionv1.ToolSchemaLoadMode.TOOL_SCHEMA_LOAD_MODE_LAZY,
              itemCount: 82,
              activeCount: 4,
              subItems: <sessionv1.ContextBreakdownSubItem>[
                sessionv1.ContextBreakdownSubItem(
                  key: 'plugin:verdor-github',
                  label: 'GitHub',
                  kind: 'plugin_tools',
                  tokens: Int64(5400),
                  itemCount: 12,
                  activeCount: 2,
                ),
              ],
            ),
            sessionv1.ContextCategoryBreakdown(
              category: sessionv1.ContextCategory.CONTEXT_CATEGORY_CONVERSATION,
              tokens: Int64(32000),
              estimated: true,
              itemCount: 14,
            ),
            sessionv1.ContextCategoryBreakdown(
              category:
                  sessionv1.ContextCategory.CONTEXT_CATEGORY_TOOL_ACTIVITY,
              tokens: Int64(16000),
              estimated: true,
            ),
            sessionv1.ContextCategoryBreakdown(
              category:
                  sessionv1.ContextCategory.CONTEXT_CATEGORY_HOST_AND_OTHER,
              tokens: Int64(14000),
              estimated: true,
            ),
          ],
        ),
      );

      final mapped = GrpcSessionRepository.mapContextWindow(richProto);
      expect(mapped.compacted, isTrue);
      expect(mapped.cacheReadTokens, 66000);
      expect(mapped.thoughtTokens, 2500);
      final comp = mapped.composition!;
      expect(comp.mode, ContextBreakdownMode.hybridAnchored);
      expect(comp.anchoredTotalTokens, 84000);
      expect(comp.rawEstimatedTokens, 70000);
      expect(comp.nonEmptyCategories, hasLength(6));
      expect(comp.nonEmptyCategories[1].itemCount, 59);
      expect(comp.nonEmptyCategories[1].activeCount, 1);
      expect(
        comp.nonEmptyCategories[1].subItems.single.label,
        'verdor-github-help',
      );
      expect(comp.nonEmptyCategories[2].toolLoadMode, ToolSchemaLoadMode.lazy);
      expect(comp.nonEmptyCategories[2].subItems.single.label, 'GitHub');

      expect(
        GrpcSessionRepository.mapContextBreakdownMode(
          sessionv1
              .ContextBreakdownMode
              .CONTEXT_BREAKDOWN_MODE_TRANSPARENT_CALIBRATED,
        ),
        ContextBreakdownMode.transparentCalibrated,
      );
      expect(
        GrpcSessionRepository.mapContextBreakdownMode(
          sessionv1.ContextBreakdownMode.CONTEXT_BREAKDOWN_MODE_SCALED_TO_TOTAL,
        ),
        ContextBreakdownMode.scaledToTotal,
      );
      expect(
        GrpcSessionRepository.mapToolSchemaLoadMode(
          sessionv1.ToolSchemaLoadMode.TOOL_SCHEMA_LOAD_MODE_EAGER,
        ),
        ToolSchemaLoadMode.eager,
      );
    });

    test(
      'hydrateSnapshotResponse 优先采用权威 latestContextWindow，旧版平滑回退 recentEvents',
      () {
        final authoritativeResp = sessionv1.GetSessionSnapshotResponse(
          session: sessionv1.SessionSummary(sessionId: 'sess-auth'),
          latestSeq: Int64(320),
          latestContextWindow: sessionv1.ContextWindowMetrics(
            usedTokens: Int64(24000),
            maxTokens: Int64(200000),
            composition: sessionv1.ContextCompositionBreakdown(
              mode: sessionv1
                  .ContextBreakdownMode
                  .CONTEXT_BREAKDOWN_MODE_HYBRID_ANCHORED,
              anchoredTotalTokens: Int64(24000),
              categories: <sessionv1.ContextCategoryBreakdown>[
                sessionv1.ContextCategoryBreakdown(
                  category:
                      sessionv1.ContextCategory.CONTEXT_CATEGORY_CONVERSATION,
                  tokens: Int64(24000),
                ),
              ],
            ),
          ),
          recentEvents: <sessionv1.SessionServerFrame>[
            sessionv1.SessionServerFrame(
              sessionId: 'sess-auth',
              seq: Int64(310),
              usageUpdated: sessionv1.UsageUpdatedEvent(
                contextWindow: sessionv1.ContextWindowMetrics(
                  usedTokens: Int64(99000),
                  maxTokens: Int64(200000),
                ),
              ),
            ),
          ],
        );

        final authHydrated = GrpcSessionRepository.hydrateSnapshotResponse(
          authoritativeResp,
          deviceName: 'MacBook',
        );
        expect(authHydrated.contextWindow?.usedTokens, 24000);
        expect(authHydrated.contextWindow?.hasComposition, isTrue);

        final legacyResp = sessionv1.GetSessionSnapshotResponse(
          session: sessionv1.SessionSummary(sessionId: 'sess-legacy'),
          latestSeq: Int64(12),
          recentEvents: <sessionv1.SessionServerFrame>[
            sessionv1.SessionServerFrame(
              sessionId: 'sess-legacy',
              seq: Int64(11),
              turnSettled: sessionv1.TurnSettledEvent(
                contextWindow: sessionv1.ContextWindowMetrics(
                  usedTokens: Int64(15000),
                  maxTokens: Int64(100000),
                ),
              ),
            ),
          ],
        );

        final legacyHydrated = GrpcSessionRepository.hydrateSnapshotResponse(
          legacyResp,
          deviceName: 'MacBook',
        );
        expect(legacyHydrated.contextWindow?.usedTokens, 15000);
        expect(legacyHydrated.contextWindow?.contextWindowTokens, 100000);
        expect(legacyHydrated.contextWindow?.composition, isNull);
      },
    );
  });
}
