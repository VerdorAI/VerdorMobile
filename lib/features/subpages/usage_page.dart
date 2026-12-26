/// 移动端「用量」独立二级页（订阅配额余量与近 7 日消耗趋势）。
///
/// 依据 `design/0018`、`design/0056`、`design/0083`、`spec/0007` 与 `spec/0013`：
/// 消费 [mobileUsageProvider] 展示各已登录智能体引擎的配额窗口，并经共享渲染器
/// [VerdorTrendChartRenderer]（单点收口 `fl_chart`）呈现支持按住横滑跟手的近 7 日双模（面积/柱图）趋势；
/// 当远端电脑服务版本尚未支持用量接口时，以温和双配色四态卡片提示升级。
library;

import 'dart:async';

import 'package:flutter/widgets.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:verdor_mobile/domain/workspace/mobile_domain_models.dart';
import 'package:verdor_mobile/features/state/usage_state.dart';
import 'package:verdor_mobile/ui/icons/verdor_icons.dart';
import 'package:verdor_mobile/ui/renderers/verdor_chart_renderer.dart';
import 'package:verdor_mobile/ui/theme/paper_ink_tokens.dart';

/// 订阅配额与 7 日用量二级页面组件。
///
/// 需位于 [ProviderScope] 祖先树中，挂载后自动拉取活跃电脑的配额总览。
class UsagePage extends ConsumerStatefulWidget {
  /// 构造用量二级页面。
  const UsagePage({super.key, required this.tokens});

  /// 当前双配色四态（`design/0083`）主题令牌。
  final PaperInkTokens tokens;

  @override
  ConsumerState<UsagePage> createState() => _UsagePageState();
}

// ==============================
// 私有状态与配额/趋势卡片构建
// ==============================

class _UsagePageState extends ConsumerState<UsagePage> {
  VerdorMobileChartMode _chartMode = VerdorMobileChartMode.area;

  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) {
      if (mounted) {
        unawaited(ref.read(mobileUsageProvider.notifier).load());
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    final t = widget.tokens;
    final usageState = ref.watch(mobileUsageProvider);
    final notifier = ref.read(mobileUsageProvider.notifier);
    final overview = usageState.overview;
    final bottomInset = MediaQuery.paddingOf(context).bottom;

    return ListView(
      padding: EdgeInsets.fromLTRB(16, 4, 16, bottomInset + 28),
      children: <Widget>[
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: <Widget>[
            Text(
              '订阅配额与近 7 日消耗',
              style: TextStyle(
                fontSize: 12.5,
                fontWeight: FontWeight.w600,
                color: t.mutedForeground,
              ),
            ),
            GestureDetector(
              behavior: HitTestBehavior.opaque,
              onTap: usageState.loading
                  ? null
                  : () => unawaited(notifier.load(forceRefresh: true)),
              child: Container(
                height: 28,
                padding: const EdgeInsets.symmetric(horizontal: 10),
                decoration: BoxDecoration(
                  color: usageState.loading ? t.emphasisSoft : t.secondary,
                  borderRadius: BorderRadius.circular(MobileRadii.pill),
                ),
                child: Row(
                  mainAxisSize: MainAxisSize.min,
                  children: <Widget>[
                    VerdorIcon(
                      VerdorIconKind.rollback,
                      size: 13,
                      color: usageState.loading
                          ? t.emphasis
                          : t.mutedForeground,
                    ),
                    const SizedBox(width: 5),
                    Text(
                      usageState.loading ? '正在刷新' : '刷新配额',
                      style: TextStyle(
                        fontSize: 11.5,
                        fontWeight: FontWeight.w500,
                        color: usageState.loading ? t.emphasis : t.foreground,
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ],
        ),
        const SizedBox(height: 10),
        if (overview.unsupportedByDaemon)
          _buildNoticeCard(
            t,
            icon: VerdorIconKind.pie,
            title: '需要更新电脑端服务',
            message: '当前连接的电脑服务版本暂不支持用量总览，请升级电脑端后重试。',
          )
        else if (overview.errorMessage != null)
          _buildNoticeCard(
            t,
            icon: VerdorIconKind.pie,
            title: '暂未获取到用量数据',
            message: overview.errorMessage!,
            actionLabel: '重新加载',
            onAction: () => unawaited(notifier.load(forceRefresh: true)),
          )
        else if (usageState.loading &&
            overview.providers.isEmpty &&
            overview.dailyTrend.isEmpty)
          _buildNoticeCard(
            t,
            icon: VerdorIconKind.pie,
            title: '正在汇总配额与用量',
            message: '正在从当前连接的电脑同步各引擎配额余量与近 7 日统计。',
          )
        else if (overview.providers.isEmpty && overview.dailyTrend.isEmpty)
          _buildNoticeCard(
            t,
            icon: VerdorIconKind.pie,
            title: '暂无配额与用量记录',
            message: '在已连接电脑上登录智能体并开始对话后，这里将展示配额余量与 7 日活跃趋势。',
          )
        else ...<Widget>[
          for (final provider in overview.providers) ...<Widget>[
            _buildProviderCard(t, provider),
            const SizedBox(height: 10),
          ],
          if (overview.dailyTrend.isNotEmpty)
            _buildDailyTrendCard(
              t,
              points: overview.dailyTrend,
              selectedIndex: usageState.selectedDayIndex,
              onSelectDay: notifier.selectDay,
            ),
        ],
      ],
    );
  }

  Widget _buildProviderCard(PaperInkTokens t, ProviderQuotaModel provider) {
    final hasPercent = provider.remainingPercent >= 0;
    final pct = provider.remainingPercent.clamp(0, 100);
    final healthy = pct >= 30;
    final badgeFg = healthy ? t.emphasis : t.amber;
    final badgeBg = healthy ? t.emphasisSoft : t.amberSoft;
    final barFillColor = healthy ? t.primary : t.amber;

    return Container(
      padding: const EdgeInsets.all(14),
      decoration: BoxDecoration(
        color: t.card,
        borderRadius: BorderRadius.circular(MobileRadii.card),
        border: Border.all(color: t.border),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: <Widget>[
          Row(
            children: <Widget>[
              VerdorBrandBadge(kind: provider.agentKind, size: 22),
              const SizedBox(width: 10),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: <Widget>[
                    Text(
                      provider.displayName,
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                      style: TextStyle(
                        fontSize: 14,
                        fontWeight: FontWeight.w600,
                        color: t.foreground,
                      ),
                    ),
                    const SizedBox(height: 2),
                    Text(
                      provider.resetSummary,
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                      style: TextStyle(
                        fontSize: 11.5,
                        color: t.mutedForeground,
                      ),
                    ),
                  ],
                ),
              ),
              const SizedBox(width: 8),
              Container(
                padding: const EdgeInsets.symmetric(horizontal: 9, vertical: 4),
                decoration: BoxDecoration(
                  color: hasPercent ? badgeBg : t.secondary,
                  borderRadius: BorderRadius.circular(MobileRadii.pill),
                ),
                child: Text(
                  hasPercent ? '$pct% 剩余' : '本地统计',
                  style: TextStyle(
                    fontSize: 12,
                    fontWeight: FontWeight.w700,
                    color: hasPercent ? badgeFg : t.mutedForeground,
                  ),
                ),
              ),
            ],
          ),
          if (hasPercent) ...<Widget>[
            const SizedBox(height: 10),
            ClipRRect(
              borderRadius: BorderRadius.circular(MobileRadii.pill),
              child: SizedBox(
                height: 6,
                child: Stack(
                  fit: StackFit.expand,
                  children: <Widget>[
                    ColoredBox(color: t.secondary),
                    Align(
                      alignment: Alignment.centerLeft,
                      child: FractionallySizedBox(
                        widthFactor: pct / 100.0,
                        child: ColoredBox(color: barFillColor),
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ],
          if (provider.subtitle.isNotEmpty) ...<Widget>[
            const SizedBox(height: 9),
            Text(
              provider.subtitle,
              style: TextStyle(fontSize: 12, color: t.mutedForeground),
            ),
          ],
          if (provider.windows.isNotEmpty) ...<Widget>[
            const SizedBox(height: 10),
            Container(height: 1, color: t.borderSubtle),
            const SizedBox(height: 8),
            ...provider.windows.map((window) {
              final wPct = window.remainingPercent.clamp(0, 100);
              final wColor = wPct >= 30 ? t.emphasis : t.amber;
              return Padding(
                padding: const EdgeInsets.symmetric(vertical: 4),
                child: Row(
                  children: <Widget>[
                    Expanded(
                      child: Text(
                        window.label,
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
                        style: TextStyle(
                          fontSize: 12,
                          fontWeight: FontWeight.w500,
                          color: t.foreground,
                        ),
                      ),
                    ),
                    const SizedBox(width: 8),
                    Text(
                      window.resetLabel,
                      style: TextStyle(fontSize: 11, color: t.mutedForeground),
                    ),
                    const SizedBox(width: 10),
                    SizedBox(
                      width: 38,
                      child: Text(
                        '$wPct%',
                        textAlign: TextAlign.right,
                        style: TextStyle(
                          fontSize: 12,
                          fontFamily: 'monospace',
                          fontWeight: FontWeight.w700,
                          color: wColor,
                        ),
                      ),
                    ),
                  ],
                ),
              );
            }),
          ],
        ],
      ),
    );
  }

  Widget _buildDailyTrendCard(
    PaperInkTokens t, {
    required List<DailyUsagePoint> points,
    required int selectedIndex,
    required ValueChanged<int> onSelectDay,
  }) {
    final safeIdx = (selectedIndex >= 0 && selectedIndex < points.length)
        ? selectedIndex
        : points.length - 1;
    final selectedPoint = points[safeIdx];
    final compactSelectedTokens = formatCompactChartValue(
      selectedPoint.totalTokens,
    );
    final chartData = points
        .map(
          (pt) => VerdorChartDatum(
            label: pt.dayLabel,
            value: pt.totalTokens.toDouble(),
            tooltipHeader: '${pt.dayLabel} · ${pt.sessionsCount} 轮对话',
            tooltipDetail: '${formatCompactChartValue(pt.totalTokens)} 令牌',
          ),
        )
        .toList(growable: false);

    return Container(
      key: const ValueKey<String>('usage_daily_trend_card'),
      padding: const EdgeInsets.all(14),
      decoration: BoxDecoration(
        color: t.card,
        borderRadius: BorderRadius.circular(MobileRadii.card),
        border: Border.all(color: t.border),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: <Widget>[
          Row(
            children: <Widget>[
              Expanded(
                child: Text(
                  '近 7 日活跃消耗',
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                  style: TextStyle(
                    fontSize: 13.5,
                    fontWeight: FontWeight.w600,
                    color: t.foreground,
                  ),
                ),
              ),
              const SizedBox(width: 8),
              _buildModeSegmentedToggle(t),
            ],
          ),
          const SizedBox(height: 10),
          Align(
            alignment: Alignment.centerLeft,
            child: Container(
              key: const ValueKey<String>('usage_selected_day_summary'),
              padding: const EdgeInsets.symmetric(horizontal: 9, vertical: 4),
              decoration: BoxDecoration(
                color: t.emphasisSoft,
                borderRadius: BorderRadius.circular(MobileRadii.pill),
              ),
              child: Text(
                '${selectedPoint.dayLabel} · ${selectedPoint.sessionsCount} 轮对话 · $compactSelectedTokens 令牌',
                maxLines: 1,
                overflow: TextOverflow.ellipsis,
                style: TextStyle(
                  fontSize: 11,
                  fontWeight: FontWeight.w600,
                  color: t.emphasis,
                ),
              ),
            ),
          ),
          const SizedBox(height: 10),
          VerdorTrendChartRenderer(
            tokens: t,
            data: chartData,
            selectedIndex: safeIdx,
            onSelectIndex: onSelectDay,
            mode: _chartMode,
            height: 156,
          ),
        ],
      ),
    );
  }

  Widget _buildModeSegmentedToggle(PaperInkTokens t) {
    Widget buildSegment({
      required Key key,
      required String label,
      required VerdorMobileChartMode mode,
    }) {
      final active = _chartMode == mode;
      return GestureDetector(
        key: key,
        behavior: HitTestBehavior.opaque,
        onTap: () {
          if (_chartMode != mode) {
            setState(() => _chartMode = mode);
          }
        },
        child: Container(
          padding: const EdgeInsets.symmetric(horizontal: 9, vertical: 4),
          decoration: BoxDecoration(
            color: active ? t.segThumb : const Color(0x00000000),
            borderRadius: BorderRadius.circular(MobileRadii.micro + 2),
          ),
          child: Text(
            label,
            style: TextStyle(
              fontSize: 11,
              fontWeight: active ? FontWeight.w600 : FontWeight.w500,
              color: active ? t.foreground : t.mutedForeground,
            ),
          ),
        ),
      );
    }

    return Container(
      padding: const EdgeInsets.all(2),
      decoration: BoxDecoration(
        color: t.segTrack,
        borderRadius: BorderRadius.circular(MobileRadii.micro + 4),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: <Widget>[
          buildSegment(
            key: const ValueKey<String>('usage_chart_mode_area'),
            label: '面积',
            mode: VerdorMobileChartMode.area,
          ),
          buildSegment(
            key: const ValueKey<String>('usage_chart_mode_bar'),
            label: '柱图',
            mode: VerdorMobileChartMode.bar,
          ),
        ],
      ),
    );
  }

  Widget _buildNoticeCard(
    PaperInkTokens t, {
    required VerdorIconKind icon,
    required String title,
    required String message,
    String? actionLabel,
    VoidCallback? onAction,
  }) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 18, vertical: 24),
      decoration: BoxDecoration(
        color: t.card,
        borderRadius: BorderRadius.circular(MobileRadii.card),
        border: Border.all(color: t.border),
      ),
      child: Column(
        children: <Widget>[
          Container(
            width: 40,
            height: 40,
            alignment: Alignment.center,
            decoration: BoxDecoration(
              color: t.secondary,
              borderRadius: BorderRadius.circular(MobileRadii.pill),
            ),
            child: VerdorIcon(icon, size: 19, color: t.mutedForeground),
          ),
          const SizedBox(height: 12),
          Text(
            title,
            textAlign: TextAlign.center,
            style: TextStyle(
              fontSize: 14.5,
              fontWeight: FontWeight.w600,
              color: t.foreground,
            ),
          ),
          const SizedBox(height: 6),
          Text(
            message,
            textAlign: TextAlign.center,
            style: TextStyle(
              fontSize: 12.5,
              height: 1.55,
              color: t.mutedForeground,
            ),
          ),
          if (actionLabel != null && onAction != null) ...<Widget>[
            const SizedBox(height: 14),
            GestureDetector(
              behavior: HitTestBehavior.opaque,
              onTap: onAction,
              child: Container(
                height: 34,
                padding: const EdgeInsets.symmetric(horizontal: 16),
                alignment: Alignment.center,
                decoration: BoxDecoration(
                  color: t.secondary,
                  borderRadius: BorderRadius.circular(MobileRadii.pill),
                ),
                child: Text(
                  actionLabel,
                  style: TextStyle(
                    fontSize: 12.5,
                    fontWeight: FontWeight.w600,
                    color: t.foreground,
                  ),
                ),
              ),
            ),
          ],
        ],
      ),
    );
  }
}
