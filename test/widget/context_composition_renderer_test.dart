/// 上下文窗口六色构成渲染器、手风琴明细翻译、四主题零撞色与流附着状态测试（`design/0095`，`spec/0003` <= 400 行）。
library;

import 'package:fixnum/fixnum.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:verdor_mobile/core/gen/verdor/core/v1/session.pb.dart'
    as sessionv1;
import 'package:verdor_mobile/domain/timeline/plan_extractor.dart';
import 'package:verdor_mobile/features/chat/conversation_stage_view.dart';
import 'package:verdor_mobile/features/workspace_state.dart';
import 'package:verdor_mobile/ui/renderers/context_composition_renderer.dart';
import 'package:verdor_mobile/ui/theme/paper_ink_tokens.dart';

class _SeededContextNotifier extends MobileWorkspaceNotifier {
  @override
  Future<void> syncLiveActivity({bool enabled = true}) async {}

  @override
  MobileWorkspaceState build() => const MobileWorkspaceState(
    isBootstrapping: false,
    activeDeviceId: 'dev-1',
    activeSessionId: 'sess-ctx',
  );
}

ContextBreakdownSubItem _sub(
  String k,
  int t, {
  String l = '',
  int n = 0,
  int a = 0,
}) => ContextBreakdownSubItem(
  kind: k,
  label: l,
  tokens: t,
  itemCount: n,
  activeCount: a,
);

ContextCategoryBreakdown _cat(
  ContextCategory c,
  int t, {
  ToolSchemaLoadMode m = ToolSchemaLoadMode.unspecified,
  int n = 0,
  int a = 0,
  List<ContextBreakdownSubItem> s = const <ContextBreakdownSubItem>[],
}) => ContextCategoryBreakdown(
  category: c,
  tokens: t,
  estimated: true,
  toolLoadMode: m,
  itemCount: n,
  activeCount: a,
  subItems: s,
);

ContextWindowSnapshot _richSnapshot({
  int used = 100000,
  int max = 200000,
  bool compacted = false,
}) => ContextWindowSnapshot(
  usedTokens: used,
  contextWindowTokens: max,
  inputTokens: 12000,
  outputTokens: 3200,
  thoughtTokens: 1800,
  cacheReadTokens: 83000,
  compacted: compacted,
  composition: ContextCompositionSnapshot(
    mode: ContextBreakdownMode.hybridAnchored,
    anchoredTotalTokens: used,
    rawEstimatedTokens: 82000,
    categories: <ContextCategoryBreakdown>[
      _cat(
        ContextCategory.systemInstructions,
        6000,
        s: <ContextBreakdownSubItem>[
          _sub('instruction', 3500),
          _sub('repos', 1500, n: 3),
          _sub('env_preamble', 1000),
        ],
      ),
      _cat(
        ContextCategory.skills,
        9000,
        n: 59,
        a: 1,
        s: <ContextBreakdownSubItem>[
          _sub('skill_index', 4200, n: 59, a: 1),
          _sub('skill_body', 4800, l: 'verdor-github-help'),
        ],
      ),
      _cat(
        ContextCategory.toolsAndMcp,
        15000,
        m: ToolSchemaLoadMode.lazy,
        n: 82,
        a: 3,
        s: <ContextBreakdownSubItem>[
          _sub('builtin_tools', 4000, n: 16, a: 2),
          _sub('plugin_tools', 6500, l: 'GitHub', n: 14, a: 1),
          _sub('external_mcp', 4500, l: 'stitch', n: 8),
        ],
      ),
      _cat(
        ContextCategory.conversation,
        38000,
        s: <ContextBreakdownSubItem>[
          _sub('messages', 34000, n: 12),
          _sub('summary', 4000),
        ],
      ),
      _cat(
        ContextCategory.toolActivity,
        14000,
        s: <ContextBreakdownSubItem>[
          _sub('tool_output', 8000, l: 'read_file', n: 4),
          _sub('tool_input', 2500, l: 'edit_file', n: 2),
          _sub('reasoning', 3500),
        ],
      ),
      _cat(ContextCategory.hostAndOther, 18000),
    ],
  ),
);

Widget _host(
  Widget child, [
  VerdorThemeTokens t = VerdorThemeTokens.qinqiLight,
]) {
  return VerdorThemeScope(
    tokens: t,
    child: Directionality(
      textDirection: TextDirection.ltr,
      child: MediaQuery(
        data: const MediaQueryData(size: Size(390, 844)),
        child: Align(
          alignment: Alignment.topLeft,
          child: SizedBox(width: 340, child: child),
        ),
      ),
    ),
  );
}

Finder _k(String key) => find.byKey(ValueKey<String>(key));

void main() {
  test('四套主题下六大分类语义色 100% 互不撞色且与设计令牌完全对齐', () {
    for (final t in const <VerdorThemeTokens>[
      VerdorThemeTokens.qinqiLight,
      VerdorThemeTokens.qinqiDark,
      VerdorThemeTokens.moonLight,
      VerdorThemeTokens.moonDark,
    ]) {
      final colors = ContextCategory.canonicalOrder
          .map((cat) => contextCategoryColor(t, cat))
          .toList(growable: false);
      expect(colors.map((c) => c.toARGB32()).toSet(), hasLength(6));
      expect(colors[0], t.plum);
      expect(colors[1], t.done);
      expect(colors[2], t.amber);
      expect(colors[3], t.primary);
      expect(colors[4], t.lapis);
      expect(colors[5], t.mutedForeground.withValues(alpha: 0.45));
    }
  });

  testWidgets('六色进度条、手风琴单开二级明细与结构性 kind 本地文案转译', (tester) async {
    await tester.pumpWidget(
      _host(
        ContextCompositionDetailsRenderer(
          tokens: VerdorThemeTokens.moonLight,
          snapshot: _richSnapshot(compacted: true),
        ),
        VerdorThemeTokens.moonLight,
      ),
    );
    await tester.pump();

    expect(find.text('对话上下文容量'), findsOneWidget);
    expect(find.text('已压缩'), findsOneWidget);
    expect(find.text('50%'), findsOneWidget);
    expect(_k('context_composition_bar'), findsOneWidget);
    for (final cat in ContextCategory.canonicalOrder) {
      expect(_k('context_bar_segment_${cat.name}'), findsOneWidget);
      expect(find.text(contextCategoryLabel(cat)), findsOneWidget);
    }
    expect(find.text('59 项 · 已读 1'), findsOneWidget);
    expect(find.text('82 项 · 已用 3 · 按需'), findsOneWidget);

    await tester.tap(_k('context_category_row_skills'));
    await tester.pump();
    expect(_k('context_category_detail_skills'), findsOneWidget);
    expect(find.text('技能目录索引（59 项 · 已读 1）'), findsOneWidget);
    expect(find.text('技能「verdor-github-help」'), findsOneWidget);
    expect(find.textContaining('skill_body'), findsNothing);

    await tester.tap(_k('context_category_row_toolsAndMcp'));
    await tester.pump();
    expect(_k('context_category_detail_skills'), findsNothing);
    expect(_k('context_category_detail_toolsAndMcp'), findsOneWidget);
    expect(find.text('幽篁内置工具（16 项 · 已用 2）'), findsOneWidget);
    expect(find.text('插件「GitHub」（14 项 · 已用 1）'), findsOneWidget);
    expect(find.text('MCP「stitch」（8 项）'), findsOneWidget);
    expect(find.textContaining('external_mcp'), findsNothing);
    expect(
      formatContextSubItemTitle(_sub('unknown_kind', 100, l: 'CustomItem')),
      'CustomItem',
    );
  });

  testWidgets('低占比光学保底、未识别上限、ESTIMATED_ONLY 与旧版无 composition 平滑回退', (
    tester,
  ) async {
    await tester.pumpWidget(
      _host(
        ContextCompositionDetailsRenderer(
          tokens: VerdorThemeTokens.qinqiDark,
          snapshot: _richSnapshot(used: 500, max: 500000),
        ),
        VerdorThemeTokens.qinqiDark,
      ),
    );
    await tester.pump();
    expect(
      tester.getSize(_k('context_composition_filled_bar')).width,
      greaterThanOrEqualTo(6.0),
    );

    await tester.pumpWidget(
      _host(
        ContextCompositionDetailsRenderer(
          tokens: VerdorThemeTokens.qinqiLight,
          snapshot: _richSnapshot(used: 42000, max: 0),
        ),
      ),
    );
    await tester.pump();
    expect(find.text('未识别上限'), findsOneWidget);
    expect(find.textContaining('200.0K'), findsNothing);
    expect(_k('context_composition_bar'), findsOneWidget);

    await tester.pumpWidget(
      _host(
        ContextCompositionDetailsRenderer(
          tokens: VerdorThemeTokens.moonDark,
          snapshot: ContextWindowSnapshot(
            usedTokens: 0,
            contextWindowTokens: 200000,
            composition: ContextCompositionSnapshot(
              mode: ContextBreakdownMode.estimatedOnly,
              rawEstimatedTokens: 4000,
              categories: <ContextCategoryBreakdown>[
                _cat(ContextCategory.systemInstructions, 2400),
                _cat(ContextCategory.skills, 1600, n: 12),
              ],
            ),
          ),
        ),
        VerdorThemeTokens.moonDark,
      ),
    );
    await tester.pump();
    expect(find.text('约 2%'), findsOneWidget);
    expect(find.textContaining('尚未开始对话轮次'), findsOneWidget);

    await tester.pumpWidget(
      _host(
        const ContextCompositionDetailsRenderer(
          tokens: VerdorThemeTokens.qinqiLight,
          snapshot: ContextWindowSnapshot(
            usedTokens: 50000,
            contextWindowTokens: 200000,
          ),
        ),
      ),
    );
    await tester.pump();
    expect(find.text('25%'), findsOneWidget);
    expect(_k('context_composition_bar'), findsNothing);
    expect(_k('context_legacy_bar'), findsOneWidget);
  });

  testWidgets(
    'WatchAttachedEvent.latestContextWindow 水合与 ConversationStageView 浮层点击联动',
    (tester) async {
      final container = ProviderContainer(
        overrides: [
          mobileWorkspaceProvider.overrideWith(_SeededContextNotifier.new),
        ],
      );
      addTearDown(container.dispose);

      final notifier = container.read(mobileWorkspaceProvider.notifier);
      notifier.applySessionFrameForTesting(
        'sess-ctx',
        sessionv1.SessionServerFrame(
          sessionId: 'sess-ctx',
          seq: Int64(2),
          watchAttached: sessionv1.WatchAttachedEvent(
            latestContextWindow: sessionv1.ContextWindowMetrics(
              usedTokens: Int64(48000),
              maxTokens: Int64(0),
              composition: sessionv1.ContextCompositionBreakdown(
                mode: sessionv1
                    .ContextBreakdownMode
                    .CONTEXT_BREAKDOWN_MODE_HYBRID_ANCHORED,
                anchoredTotalTokens: Int64(48000),
                categories: <sessionv1.ContextCategoryBreakdown>[
                  sessionv1.ContextCategoryBreakdown(
                    category: sessionv1.ContextCategory.CONTEXT_CATEGORY_SKILLS,
                    tokens: Int64(12000),
                    itemCount: 24,
                    activeCount: 1,
                    subItems: <sessionv1.ContextBreakdownSubItem>[
                      sessionv1.ContextBreakdownSubItem(
                        label: 'verdor-github-help',
                        kind: 'skill_body',
                        tokens: Int64(12000),
                      ),
                    ],
                  ),
                  sessionv1.ContextCategoryBreakdown(
                    category:
                        sessionv1.ContextCategory.CONTEXT_CATEGORY_CONVERSATION,
                    tokens: Int64(36000),
                  ),
                ],
              ),
            ),
          ),
        ),
      );

      final hydrated = container.read(mobileWorkspaceProvider).contextWindow;
      expect(hydrated?.usedTokens, 48000);
      expect(hydrated?.hasKnownWindow, isFalse);
      expect(hydrated?.hasComposition, isTrue);

      // 旧版无 latestContextWindow 的 WatchAttachedEvent 绝不清空既有水位
      notifier.applySessionFrameForTesting(
        'sess-ctx',
        sessionv1.SessionServerFrame(
          sessionId: 'sess-ctx',
          seq: Int64(3),
          watchAttached: sessionv1.WatchAttachedEvent(),
        ),
      );
      expect(container.read(mobileWorkspaceProvider).contextWindow, hydrated);

      tester.view.physicalSize = const Size(390, 844);
      tester.view.devicePixelRatio = 1.0;
      addTearDown(tester.view.reset);

      await tester.pumpWidget(
        UncontrolledProviderScope(
          container: container,
          child: VerdorThemeScope(
            tokens: VerdorThemeTokens.qinqiLight,
            child: WidgetsApp(
              color: VerdorThemeTokens.qinqiLight.primary,
              onGenerateRoute: (_) => PageRouteBuilder<void>(
                pageBuilder: (_, _, _) => ConversationStageView(
                  tokens: VerdorThemeTokens.qinqiLight,
                  sessionId: 'sess-ctx',
                  onOpenSidebar: () {},
                  onOpenWorkspace: () {},
                  onOpenWorkspaceFile: (_) {},
                  onStartWelcome: () {},
                ),
              ),
            ),
          ),
        ),
      );
      await tester.pumpAndSettle();

      await tester.tap(_k('chat_context_window_trigger'));
      await tester.pumpAndSettle();
      expect(find.text('对话上下文容量'), findsOneWidget);
      expect(find.text('未识别上限'), findsOneWidget);
      await tester.tap(_k('context_category_row_skills'));
      await tester.pump();
      expect(find.text('技能「verdor-github-help」'), findsOneWidget);
    },
  );
}
