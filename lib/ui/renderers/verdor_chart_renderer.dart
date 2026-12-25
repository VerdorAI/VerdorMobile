/// 移动端统一数据可视化图表渲染器（单点收口 `fl_chart`，仅向业务层暴露纯 `widgets.dart` 接口）。
///
/// 依据 `design/0018`、`design/0056`、`spec/0008` 与 `spec/0013`：
/// - 全仓仅允许本文件直接导入 `package:fl_chart/fl_chart.dart`，严禁向 `lib/features/` 泄漏；
/// - 100% 消费 [PaperInkTokens] 语义令牌与 [MobileRadii] 同心圆角阶梯，亮暗主题切换零闪烁；
/// - 同时支持平滑贝塞尔渐变面积图（[VerdorMobileChartMode.area]）与圆角胶囊柱状图
///   （[VerdorMobileChartMode.bar]），内置手指点按与横滑跟手探测（Scrubbing）及轻触觉反馈。
library;

import 'dart:async';
import 'dart:math' as math;

import 'package:fl_chart/fl_chart.dart';
import 'package:flutter/services.dart';
import 'package:flutter/widgets.dart';
import 'package:verdor_mobile/ui/theme/paper_ink_tokens.dart';

// ==============================
// 公开数据契约、枚举与紧凑数值格式化
// ==============================

/// 移动端趋势图可视化形态。
enum VerdorMobileChartMode {
  /// 平滑三次贝塞尔渐变面积曲线。
  area,

  /// 带柔和底槽的圆角胶囊柱状图。
  bar,
}

/// 趋势图单日/单槽位绘制数据点。
class VerdorChartDatum {
  /// 构造单个趋势图数据点。
  const VerdorChartDatum({
    required this.label,
    required this.value,
    this.tooltipHeader,
    this.tooltipDetail,
  });

  /// 横轴底部简短刻度名（如 `周一`、`12/25`）。
  final String label;

  /// 纵轴非负数值（如当日消耗 Token 数）。
  final double value;

  /// 悬浮/按压提示首行标题（为空时回退至 [label]）。
  final String? tooltipHeader;

  /// 悬浮/按压提示次行数值摘要（为空时回退至紧凑格式化后的 [value]）。
  final String? tooltipDetail;
}

/// 将大额 Token 或统计计数格式化为紧凑可读文案（如 `48.6M`、`84.2k`、`320`）。
String formatCompactChartValue(num raw) {
  if (!raw.isFinite || raw <= 0) {
    return '0';
  }
  final v = raw.toDouble();
  if (v >= 1000000) {
    final m = v / 1000000.0;
    return m >= 100 ? '${m.round()}M' : '${m.toStringAsFixed(1)}M';
  }
  if (v >= 1000) {
    final k = v / 1000.0;
    return k >= 100 ? '${k.round()}k' : '${k.toStringAsFixed(1)}k';
  }
  return v.round().toString();
}

/// 跨三端（iOS / Android / HarmonyOS NEXT Impeller）一致的双模趋势图表组件。
class VerdorTrendChartRenderer extends StatelessWidget {
  /// 构造幽篁移动端双模趋势图渲染器。
  const VerdorTrendChartRenderer({
    super.key,
    required this.tokens,
    required this.data,
    required this.selectedIndex,
    required this.onSelectIndex,
    this.mode = VerdorMobileChartMode.area,
    this.height = 156,
    this.showAverageLine = true,
  });

  /// 当前激活的纸墨轩语义主题令牌。
  final PaperInkTokens tokens;

  /// 按时间顺序排列的趋势数据列表。
  final List<VerdorChartDatum> data;

  /// 当前选中的类目索引（越界时自动夹紧至末尾项）。
  final int selectedIndex;

  /// 用户点按或横滑切换类目索引时的回调。
  final ValueChanged<int> onSelectIndex;

  /// 图表渲染形态（默认平滑渐变面积图）。
  final VerdorMobileChartMode mode;

  /// 图表绘图区总高度（逻辑像素，默认 `156`）。
  final double height;

  /// 是否在有效均值大于 `0` 时绘制水平虚线均值参考线。
  final bool showAverageLine;

  @override
  Widget build(BuildContext context) {
    if (data.isEmpty) {
      return SizedBox(height: height);
    }

    final safeIdx = (selectedIndex >= 0 && selectedIndex < data.length)
        ? selectedIndex
        : data.length - 1;
    final cleanValues = data
        .map((d) => d.value.isFinite && d.value > 0 ? d.value : 0.0)
        .toList(growable: false);
    final peak = cleanValues.fold<double>(0, math.max);
    final effectiveMaxY = peak > 0 ? peak * 1.18 : 10.0;
    final yInterval = effectiveMaxY / 3.0;
    final sum = cleanValues.fold<double>(0, (acc, v) => acc + v);
    final avg = cleanValues.isNotEmpty ? sum / cleanValues.length : 0.0;

    return SizedBox(
      height: height,
      child: Padding(
        padding: const EdgeInsets.only(top: 8, right: 6),
        child: mode == VerdorMobileChartMode.area
            ? _buildAreaChart(
                cleanValues: cleanValues,
                safeIdx: safeIdx,
                effectiveMaxY: effectiveMaxY,
                yInterval: yInterval,
                averageY: avg,
              )
            : _buildBarChart(
                cleanValues: cleanValues,
                safeIdx: safeIdx,
                effectiveMaxY: effectiveMaxY,
                yInterval: yInterval,
                averageY: avg,
              ),
      ),
    );
  }

  // ==============================
  // 私有面积图、胶囊柱图与坐标触摸构建辅助
  // ==============================

  void _emitSelectionIfChanged(int nextIdx, int currentSafeIdx) {
    if (nextIdx < 0 || nextIdx >= data.length || nextIdx == currentSafeIdx) {
      return;
    }
    unawaited(HapticFeedback.selectionClick());
    onSelectIndex(nextIdx);
  }

  FlTitlesData _buildTitlesData({
    required int safeIdx,
    required double effectiveMaxY,
    required double yInterval,
  }) {
    return FlTitlesData(
      topTitles: const AxisTitles(),
      rightTitles: const AxisTitles(),
      leftTitles: AxisTitles(
        sideTitles: SideTitles(
          showTitles: true,
          reservedSize: 40,
          interval: yInterval,
          minIncluded: false,
          maxIncluded: false,
          getTitlesWidget: (value, meta) {
            if (value <= 0 || value >= effectiveMaxY * 0.98) {
              return const SizedBox.shrink();
            }
            return SideTitleWidget(
              meta: meta,
              space: 6,
              child: Text(
                formatCompactChartValue(value),
                maxLines: 1,
                style: TextStyle(
                  fontSize: 10,
                  fontFamily: 'monospace',
                  color: tokens.mutedForeground,
                ),
              ),
            );
          },
        ),
      ),
      bottomTitles: AxisTitles(
        sideTitles: SideTitles(
          showTitles: true,
          reservedSize: 24,
          interval: 1,
          getTitlesWidget: (value, meta) {
            final idx = value.round();
            if ((value - idx).abs() > 0.05 || idx < 0 || idx >= data.length) {
              return const SizedBox.shrink();
            }
            final active = idx == safeIdx;
            return SideTitleWidget(
              meta: meta,
              space: 7,
              child: Text(
                data[idx].label,
                maxLines: 1,
                overflow: TextOverflow.ellipsis,
                style: TextStyle(
                  fontSize: 10.5,
                  fontWeight: active ? FontWeight.w600 : FontWeight.w400,
                  color: active ? tokens.emphasis : tokens.mutedForeground,
                ),
              ),
            );
          },
        ),
      ),
    );
  }

  FlGridData _buildGridData(double yInterval) {
    return FlGridData(
      drawVerticalLine: false,
      horizontalInterval: yInterval,
      getDrawingHorizontalLine: (_) => FlLine(
        color: tokens.border.withValues(alpha: 0.65),
        strokeWidth: 0.8,
      ),
    );
  }

  List<HorizontalLine> _buildAverageHorizontalLines(double averageY) {
    if (!showAverageLine || averageY <= 0) {
      return const <HorizontalLine>[];
    }
    return <HorizontalLine>[
      HorizontalLine(
        y: averageY,
        color: tokens.emphasis.withValues(alpha: 0.34),
        strokeWidth: 1,
        dashArray: <int>[4, 4],
      ),
    ];
  }

  Widget _buildAreaChart({
    required List<double> cleanValues,
    required int safeIdx,
    required double effectiveMaxY,
    required double yInterval,
    required double averageY,
  }) {
    final spots = List<FlSpot>.generate(
      cleanValues.length,
      (index) => FlSpot(index.toDouble(), cleanValues[index]),
      growable: false,
    );
    final maxX = cleanValues.length > 1 ? (cleanValues.length - 1).toDouble() : 1.0;

    return LineChart(
      LineChartData(
        minX: 0,
        maxX: maxX,
        minY: 0,
        maxY: effectiveMaxY,
        clipData: const FlClipData.none(),
        borderData: FlBorderData(show: false),
        gridData: _buildGridData(yInterval),
        titlesData: _buildTitlesData(
          safeIdx: safeIdx,
          effectiveMaxY: effectiveMaxY,
          yInterval: yInterval,
        ),
        extraLinesData: ExtraLinesData(
          horizontalLines: _buildAverageHorizontalLines(averageY),
          verticalLines: <VerticalLine>[
            VerticalLine(
              x: safeIdx.toDouble(),
              color: tokens.emphasis.withValues(alpha: 0.38),
              strokeWidth: 1.1,
              dashArray: <int>[3, 3],
            ),
          ],
        ),
        lineTouchData: LineTouchData(
          touchSpotThreshold: 28,
          touchCallback: (event, response) {
            if (!event.isInterestedForInteractions) {
              return;
            }
            final hit = response?.lineBarSpots;
            if (hit != null && hit.isNotEmpty) {
              _emitSelectionIfChanged(hit.first.spotIndex, safeIdx);
            }
          },
          getTouchedSpotIndicator: (_, spotIndexes) {
            return spotIndexes
                .map(
                  (_) => TouchedSpotIndicatorData(
                    FlLine(
                      color: tokens.emphasis.withValues(alpha: 0.45),
                      strokeWidth: 1.2,
                      dashArray: <int>[3, 3],
                    ),
                    FlDotData(
                      getDotPainter: (_, _, _, _) => FlDotCirclePainter(
                        radius: 4.6,
                        color: tokens.card,
                        strokeWidth: 2.3,
                        strokeColor: tokens.emphasis,
                      ),
                    ),
                  ),
                )
                .toList(growable: false);
          },
          touchTooltipData: LineTouchTooltipData(
            fitInsideHorizontally: true,
            fitInsideVertically: true,
            tooltipMargin: 10,
            tooltipBorderRadius: BorderRadius.circular(MobileRadii.ctrl),
            tooltipPadding: const EdgeInsets.symmetric(
              horizontal: 10,
              vertical: 6,
            ),
            tooltipBorder: BorderSide(color: tokens.border),
            getTooltipColor: (_) => tokens.popover,
            getTooltipItems: (touchedSpots) {
              return touchedSpots.map((spot) {
                final idx = spot.spotIndex;
                if (idx < 0 || idx >= data.length) {
                  return null;
                }
                final item = data[idx];
                final header = item.tooltipHeader ?? item.label;
                final detail =
                    item.tooltipDetail ?? formatCompactChartValue(item.value);
                return LineTooltipItem(
                  '$header\n',
                  TextStyle(
                    fontSize: 10.5,
                    fontWeight: FontWeight.w500,
                    color: tokens.mutedForeground,
                  ),
                  children: <TextSpan>[
                    TextSpan(
                      text: detail,
                      style: TextStyle(
                        fontSize: 12,
                        fontFamily: 'monospace',
                        fontWeight: FontWeight.w700,
                        color: tokens.foreground,
                      ),
                    ),
                  ],
                );
              }).toList(growable: false);
            },
          ),
        ),
        lineBarsData: <LineChartBarData>[
          LineChartBarData(
            spots: spots,
            isCurved: cleanValues.length > 2,
            curveSmoothness: 0.34,
            preventCurveOverShooting: true,
            isStrokeCapRound: true,
            isStrokeJoinRound: true,
            barWidth: 2.2,
            color: tokens.emphasis,
            dotData: FlDotData(
              checkToShowDot: (spot, _) =>
                  cleanValues.length <= 1 || spot.x.round() == safeIdx,
              getDotPainter: (_, _, _, _) => FlDotCirclePainter(
                radius: 4.2,
                color: tokens.card,
                strokeWidth: 2.2,
                strokeColor: tokens.emphasis,
              ),
            ),
            belowBarData: BarAreaData(
              show: true,
              gradient: LinearGradient(
                begin: Alignment.topCenter,
                end: Alignment.bottomCenter,
                colors: <Color>[
                  tokens.emphasis.withValues(alpha: 0.26),
                  tokens.emphasis.withValues(alpha: 0.02),
                ],
              ),
            ),
          ),
        ],
      ),
      duration: const Duration(milliseconds: 240),
      curve: Curves.easeOutCubic,
    );
  }

  Widget _buildBarChart({
    required List<double> cleanValues,
    required int safeIdx,
    required double effectiveMaxY,
    required double yInterval,
    required double averageY,
  }) {
    final barWidth = data.length <= 7 ? 19.0 : 12.0;

    return BarChart(
      BarChartData(
        minY: 0,
        maxY: effectiveMaxY,
        alignment: BarChartAlignment.spaceAround,
        borderData: FlBorderData(show: false),
        gridData: _buildGridData(yInterval),
        titlesData: _buildTitlesData(
          safeIdx: safeIdx,
          effectiveMaxY: effectiveMaxY,
          yInterval: yInterval,
        ),
        extraLinesData: ExtraLinesData(
          horizontalLines: _buildAverageHorizontalLines(averageY),
        ),
        barTouchData: BarTouchData(
          allowTouchBarBackDraw: true,
          touchExtraThreshold: const EdgeInsets.symmetric(
            horizontal: 8,
            vertical: 12,
          ),
          touchCallback: (event, response) {
            if (!event.isInterestedForInteractions) {
              return;
            }
            final hitIdx = response?.spot?.touchedBarGroupIndex;
            if (hitIdx != null) {
              _emitSelectionIfChanged(hitIdx, safeIdx);
            }
          },
          touchTooltipData: BarTouchTooltipData(
            fitInsideHorizontally: true,
            fitInsideVertically: true,
            tooltipMargin: 8,
            tooltipBorderRadius: BorderRadius.circular(MobileRadii.ctrl),
            tooltipPadding: const EdgeInsets.symmetric(
              horizontal: 10,
              vertical: 6,
            ),
            tooltipBorder: BorderSide(color: tokens.border),
            getTooltipColor: (_) => tokens.popover,
            getTooltipItem: (group, groupIndex, _, _) {
              if (groupIndex < 0 || groupIndex >= data.length) {
                return null;
              }
              final item = data[groupIndex];
              final header = item.tooltipHeader ?? item.label;
              final detail =
                  item.tooltipDetail ?? formatCompactChartValue(item.value);
              return BarTooltipItem(
                '$header\n',
                TextStyle(
                  fontSize: 10.5,
                  fontWeight: FontWeight.w500,
                  color: tokens.mutedForeground,
                ),
                children: <TextSpan>[
                  TextSpan(
                    text: detail,
                    style: TextStyle(
                      fontSize: 12,
                      fontFamily: 'monospace',
                      fontWeight: FontWeight.w700,
                      color: tokens.foreground,
                    ),
                  ),
                ],
              );
            },
          ),
        ),
        barGroups: List<BarChartGroupData>.generate(cleanValues.length, (idx) {
          final active = idx == safeIdx;
          final rawY = cleanValues[idx];
          // 为极低非零值提供最小视觉可见高度，零值保持贴底
          final displayY = rawY > 0
              ? math.max(rawY, effectiveMaxY * 0.045)
              : 0.0;
          return BarChartGroupData(
            x: idx,
            barRods: <BarChartRodData>[
              BarChartRodData(
                toY: displayY,
                width: barWidth,
                color: active
                    ? tokens.emphasis
                    : tokens.emphasis.withValues(alpha: 0.30),
                borderRadius: const BorderRadius.vertical(
                  top: Radius.circular(6),
                  bottom: Radius.circular(3),
                ),
                backDrawRodData: BackgroundBarChartRodData(
                  show: true,
                  toY: effectiveMaxY,
                  color: tokens.secondary.withValues(alpha: 0.42),
                ),
              ),
            ],
          );
        }, growable: false),
      ),
      duration: const Duration(milliseconds: 220),
      curve: Curves.easeOutCubic,
    );
  }
}
