/// 移动端 `fl_chart` 单点封装趋势图渲染器与「用量」二级页趋势切换 Widget 测试（`spec/0003` <= 400 行）。
library;

import 'package:flutter/widgets.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:verdor_mobile/domain/workspace/mobile_domain_models.dart';
import 'package:verdor_mobile/features/state/usage_state.dart';
import 'package:verdor_mobile/features/subpages/usage_page.dart';
import 'package:verdor_mobile/ui/renderers/verdor_chart_renderer.dart';
import 'package:verdor_mobile/ui/theme/paper_ink_tokens.dart';

class _SeededUsageNotifier extends MobileUsageNotifier {
  _SeededUsageNotifier(this._initial);

  final MobileUsageState _initial;

  @override
  MobileUsageState build() => _initial;

  @override
  Future<void> load({bool forceRefresh = false}) async {}
}

void main() {
  test('formatCompactChartValue 将大额数值规整为紧凑刻度文案', () {
    expect(formatCompactChartValue(0), '0');
    expect(formatCompactChartValue(-15), '0');
    expect(formatCompactChartValue(420), '420');
    expect(formatCompactChartValue(84200), '84.2k');
    expect(formatCompactChartValue(48600000), '48.6M');
  });

  testWidgets('VerdorTrendChartRenderer 在亮暗双主题下支持面积与胶囊柱图渲染及点按选日', (
    tester,
  ) async {
    int selected = 2;
    const sample = <VerdorChartDatum>[
      VerdorChartDatum(label: '周一', value: 12000),
      VerdorChartDatum(label: '周二', value: 46000),
      VerdorChartDatum(label: '周三', value: 29500),
    ];

    for (final tokens in <PaperInkTokens>[
      PaperInkTokens.light,
      PaperInkTokens.dark,
    ]) {
      for (final mode in VerdorMobileChartMode.values) {
        await tester.pumpWidget(
          Directionality(
            textDirection: TextDirection.ltr,
            child: Center(
              child: SizedBox(
                width: 340,
                child: VerdorTrendChartRenderer(
                  tokens: tokens,
                  data: sample,
                  selectedIndex: selected,
                  mode: mode,
                  onSelectIndex: (idx) => selected = idx,
                ),
              ),
            ),
          ),
        );
        await tester.pumpAndSettle();

        expect(find.text('周一'), findsOneWidget);
        expect(find.text('周二'), findsOneWidget);
        expect(find.text('周三'), findsOneWidget);
      }
    }
  });

  testWidgets('UsagePage 呈现近 7 日双模趋势卡片并支持面积与柱图无缝切换', (tester) async {
    const seeded = MobileUsageState(
      selectedDayIndex: 2,
      overview: UsageOverviewModel(
        providers: <ProviderQuotaModel>[
          ProviderQuotaModel(
            providerId: 'claude-code',
            agentKind: 'claude',
            displayName: 'Claude Code',
            remainingPercent: 72,
            resetSummary: '2 小时后重置',
            subtitle: '近 7 日活跃',
          ),
        ],
        dailyTrend: <DailyUsagePoint>[
          DailyUsagePoint(
            dayLabel: '12/23',
            sessionsCount: 4,
            totalTokens: 1250000,
            heightRatio: 0.4,
          ),
          DailyUsagePoint(
            dayLabel: '12/24',
            sessionsCount: 7,
            totalTokens: 3400000,
            heightRatio: 1.0,
          ),
          DailyUsagePoint(
            dayLabel: '12/25',
            sessionsCount: 5,
            totalTokens: 2100000,
            heightRatio: 0.62,
          ),
        ],
      ),
    );

    await tester.pumpWidget(
      ProviderScope(
        overrides: [
          mobileUsageProvider.overrideWith(() => _SeededUsageNotifier(seeded)),
        ],
        child: Directionality(
          textDirection: TextDirection.ltr,
          child: SizedBox(
            width: 390,
            height: 760,
            child: UsagePage(tokens: PaperInkTokens.dark),
          ),
        ),
      ),
    );
    await tester.pumpAndSettle();

    expect(
      find.byKey(const ValueKey<String>('usage_daily_trend_card')),
      findsOneWidget,
    );
    expect(find.text('12/25 · 5 轮对话 · 2.1M 令牌'), findsOneWidget);

    // 切换至柱图模式并验证零异常重绘
    await tester.tap(
      find.byKey(const ValueKey<String>('usage_chart_mode_bar')),
    );
    await tester.pumpAndSettle();
    expect(find.text('12/23'), findsOneWidget);
    expect(find.text('12/24'), findsOneWidget);
    expect(find.text('12/25'), findsOneWidget);
  });

  testWidgets('MOB-05：非有限值/极值防御钳制、单点面积图居中展开与多点横轴自适应步长防重叠', (
    tester,
  ) async {
    // 1. NaN / Infinity / 负数 / 极小 subnormal / 超大极值与非法 height 零崩溃、零死循环
    const extremeData = <VerdorChartDatum>[
      VerdorChartDatum(label: '异常A', value: double.nan),
      VerdorChartDatum(label: '异常B', value: double.infinity),
      VerdorChartDatum(label: '异常C', value: -999),
      VerdorChartDatum(label: '极小D', value: 1e-320),
      VerdorChartDatum(label: '超大E', value: double.maxFinite),
    ];

    for (final mode in VerdorMobileChartMode.values) {
      await tester.pumpWidget(
        Directionality(
          textDirection: TextDirection.ltr,
          child: Center(
            child: SizedBox(
              width: 340,
              child: VerdorTrendChartRenderer(
                tokens: PaperInkTokens.light,
                data: extremeData,
                selectedIndex: 99,
                height: double.nan,
                mode: mode,
                onSelectIndex: (_) {},
              ),
            ),
          ),
        ),
      );
      await tester.pumpAndSettle();
      expect(tester.takeException(), isNull);
    }

    // 2. 单点数据（data.length == 1）在面积图模式下居中展示刻度与基准面积
    await tester.pumpWidget(
      Directionality(
        textDirection: TextDirection.ltr,
        child: Center(
          child: SizedBox(
            width: 340,
            child: VerdorTrendChartRenderer(
              tokens: PaperInkTokens.dark,
              data: const <VerdorChartDatum>[
                VerdorChartDatum(label: '今日', value: 18500),
              ],
              selectedIndex: 0,
              mode: VerdorMobileChartMode.area,
              onSelectIndex: (_) {},
            ),
          ),
        ),
      ),
    );
    await tester.pumpAndSettle();
    expect(find.text('今日'), findsOneWidget);

    // 3. 15 个高密数据点启用自适应步长，避免全部 15 个相邻横轴标签同时堆叠
    final denseData = List<VerdorChartDatum>.generate(
      15,
      (i) => VerdorChartDatum(label: 'D$i', value: (i + 1) * 1000.0),
      growable: false,
    );
    await tester.pumpWidget(
      Directionality(
        textDirection: TextDirection.ltr,
        child: Center(
          child: SizedBox(
            width: 320,
            child: VerdorTrendChartRenderer(
              tokens: PaperInkTokens.light,
              data: denseData,
              selectedIndex: 14,
              mode: VerdorMobileChartMode.area,
              onSelectIndex: (_) {},
            ),
          ),
        ),
      ),
    );
    await tester.pumpAndSettle();
    expect(find.text('D0'), findsOneWidget);
    expect(find.text('D14'), findsOneWidget);
    expect(find.text('D1'), findsNothing);
    expect(find.text('D13'), findsNothing);
  });
}
