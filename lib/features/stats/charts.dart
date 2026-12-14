import 'dart:math' as math;

import 'package:fl_chart/fl_chart.dart';
import 'package:flutter/material.dart';

import '../../core/format/format.dart';
import '../../core/ui/l10n.dart';

/// O'qdagi qisqa raqam: 1 250 000 → "1,3 mln", 12 000 → "12 ming".
String compactNumber(double v) {
  final a = v.abs();
  if (a >= 1e9) return '${Fmt.decimal(v / 1e9, maxDecimals: 1)} mlrd';
  if (a >= 1e6) return '${Fmt.decimal(v / 1e6, maxDecimals: 1)} mln';
  if (a >= 1e3) return '${Fmt.decimal(v / 1e3, maxDecimals: 0)} ming';
  return Fmt.decimal(v, maxDecimals: 1);
}

/// Grafik turkumlari uchun ranglar (rang yagona belgi emas — legenda va
/// tooltipda nom ham yoziladi).
const chartColors = [
  Color(0xFF1F5FAD),
  Color(0xFFE07B00),
  Color(0xFF2E7D32),
  Color(0xFF8E24AA),
  Color(0xFFC62828),
];

TextStyle _axisStyle(BuildContext context) => TextStyle(
      fontSize: 12,
      color: Theme.of(context).colorScheme.onSurfaceVariant,
    );

/// Kunlik chiziqli grafik. [labels] — `2026-12-14` ko'rinishidagi kunlar.
class DailyLineChart extends StatelessWidget {
  const DailyLineChart({
    super.key,
    required this.labels,
    required this.values,
    required this.unit,
    required this.format,
  });

  final List<String> labels;
  final List<double> values;

  /// O'q nomi: "dona" yoki "so'm".
  final String unit;
  final String Function(double) format;

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    if (values.isEmpty) return _NoData(text: l10n.noDataForPeriod);
    final color = Theme.of(context).colorScheme.primary;
    final maxY = values.fold<double>(0, math.max);
    final step = math.max(1, (labels.length / 6).ceil());
    String dayLabel(int i) {
      final d = DateTime.tryParse(labels[i]);
      return d == null ? labels[i] : '${d.day}.${d.month.toString().padLeft(2, '0')}';
    }

    return Semantics(
      label: '$unit: ${[for (var i = 0; i < values.length; i++) '${dayLabel(i)} ${format(values[i])}'].join(', ')}',
      excludeSemantics: true,
      child: SizedBox(
        height: 260,
        child: Padding(
          padding: const EdgeInsets.fromLTRB(0, 16, 16, 0),
          child: LineChart(
            LineChartData(
              minY: 0,
              maxY: maxY <= 0 ? 1 : maxY * 1.15,
              gridData: const FlGridData(drawVerticalLine: false),
              borderData: FlBorderData(show: false),
              titlesData: FlTitlesData(
                topTitles: const AxisTitles(),
                rightTitles: const AxisTitles(),
                leftTitles: AxisTitles(
                  axisNameWidget: Text(unit, style: _axisStyle(context)),
                  axisNameSize: 20,
                  sideTitles: SideTitles(
                    showTitles: true,
                    reservedSize: 56,
                    getTitlesWidget: (v, meta) =>
                        Text(compactNumber(v), style: _axisStyle(context)),
                  ),
                ),
                bottomTitles: AxisTitles(
                  axisNameWidget: Text(l10n.day, style: _axisStyle(context)),
                  axisNameSize: 20,
                  sideTitles: SideTitles(
                    showTitles: true,
                    interval: step.toDouble(),
                    reservedSize: 26,
                    getTitlesWidget: (v, meta) {
                      final i = v.round();
                      if (i < 0 || i >= labels.length || v != i.toDouble()) {
                        return const SizedBox.shrink();
                      }
                      return Padding(
                        padding: const EdgeInsets.only(top: 4),
                        child: Text(dayLabel(i), style: _axisStyle(context)),
                      );
                    },
                  ),
                ),
              ),
              lineTouchData: LineTouchData(
                touchTooltipData: LineTouchTooltipData(
                  getTooltipItems: (spots) => [
                    for (final s in spots)
                      LineTooltipItem(
                        '${dayLabel(s.x.round())}\n${format(s.y)}',
                        const TextStyle(color: Colors.white, fontWeight: FontWeight.w700),
                      ),
                  ],
                ),
              ),
              lineBarsData: [
                LineChartBarData(
                  spots: [
                    for (var i = 0; i < values.length; i++) FlSpot(i.toDouble(), values[i]),
                  ],
                  color: color,
                  barWidth: 3,
                  dotData: FlDotData(show: values.length <= 31),
                  belowBarData: BarAreaData(show: true, color: color.withValues(alpha: 0.12)),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}

/// Oddiy ustunli grafik (masalan, bosqichlarda kutayotgan dona).
class SimpleBarChart extends StatelessWidget {
  const SimpleBarChart({
    super.key,
    required this.labels,
    required this.values,
    required this.unit,
    required this.format,
    this.color,
  });

  final List<String> labels;
  final List<double> values;
  final String unit;
  final String Function(double) format;
  final Color? color;

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    if (values.every((v) => v == 0)) return _NoData(text: l10n.noDataForPeriod);
    final c = color ?? Theme.of(context).colorScheme.primary;
    final maxY = values.fold<double>(0, math.max);
    return Semantics(
      label: '$unit: ${[for (var i = 0; i < values.length; i++) '${labels[i]} ${format(values[i])}'].join(', ')}',
      excludeSemantics: true,
      child: SizedBox(
        height: 260,
        child: Padding(
          padding: const EdgeInsets.fromLTRB(0, 16, 16, 0),
          child: BarChart(
            BarChartData(
              maxY: maxY * 1.2,
              gridData: const FlGridData(drawVerticalLine: false),
              borderData: FlBorderData(show: false),
              titlesData: FlTitlesData(
                topTitles: const AxisTitles(),
                rightTitles: const AxisTitles(),
                leftTitles: AxisTitles(
                  axisNameWidget: Text(unit, style: _axisStyle(context)),
                  axisNameSize: 20,
                  sideTitles: SideTitles(
                    showTitles: true,
                    reservedSize: 48,
                    getTitlesWidget: (v, meta) =>
                        Text(compactNumber(v), style: _axisStyle(context)),
                  ),
                ),
                bottomTitles: AxisTitles(
                  sideTitles: SideTitles(
                    showTitles: true,
                    reservedSize: 30,
                    getTitlesWidget: (v, meta) {
                      final i = v.round();
                      if (i < 0 || i >= labels.length) return const SizedBox.shrink();
                      final text = labels[i];
                      return Padding(
                        padding: const EdgeInsets.only(top: 6),
                        child: Text(
                          text.length > 6 ? '${text.substring(0, 5)}.' : text,
                          style: _axisStyle(context),
                        ),
                      );
                    },
                  ),
                ),
              ),
              barTouchData: BarTouchData(
                touchTooltipData: BarTouchTooltipData(
                  getTooltipItem: (group, _, rod, _) => BarTooltipItem(
                    '${labels[group.x]}\n${format(rod.toY)}',
                    const TextStyle(color: Colors.white, fontWeight: FontWeight.w700),
                  ),
                ),
              ),
              barGroups: [
                for (var i = 0; i < values.length; i++)
                  BarChartGroupData(
                    x: i,
                    barRods: [
                      BarChartRodData(
                        toY: values[i],
                        color: c,
                        width: 22,
                        borderRadius: const BorderRadius.vertical(top: Radius.circular(4)),
                      ),
                    ],
                  ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}

/// Guruhli ustunli grafik (moliya: oylar kesimida bir nechta turkum).
class GroupedBarChart extends StatelessWidget {
  const GroupedBarChart({
    super.key,
    required this.groups,
    required this.seriesNames,
    required this.values,
    required this.unit,
  });

  /// X o'qidagi guruhlar (oylar).
  final List<String> groups;
  final List<String> seriesNames;

  /// `values[group][series]`.
  final List<List<double>> values;
  final String unit;

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final all = values.expand((e) => e);
    if (all.every((v) => v == 0)) return _NoData(text: l10n.noDataForPeriod);
    final maxY = all.fold<double>(0, math.max);
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Wrap(
          spacing: 16,
          runSpacing: 8,
          children: [
            for (var s = 0; s < seriesNames.length; s++)
              Row(
                mainAxisSize: MainAxisSize.min,
                children: [
                  Container(
                    width: 14,
                    height: 14,
                    decoration: BoxDecoration(
                      color: chartColors[s % chartColors.length],
                      borderRadius: BorderRadius.circular(3),
                    ),
                  ),
                  const SizedBox(width: 6),
                  Text(seriesNames[s], style: const TextStyle(fontSize: 14)),
                ],
              ),
          ],
        ),
        SizedBox(
          height: 300,
          child: Padding(
            padding: const EdgeInsets.fromLTRB(0, 16, 16, 0),
            child: BarChart(
              BarChartData(
                maxY: maxY * 1.15,
                gridData: const FlGridData(drawVerticalLine: false),
                borderData: FlBorderData(show: false),
                titlesData: FlTitlesData(
                  topTitles: const AxisTitles(),
                  rightTitles: const AxisTitles(),
                  leftTitles: AxisTitles(
                    axisNameWidget: Text(unit, style: _axisStyle(context)),
                    axisNameSize: 20,
                    sideTitles: SideTitles(
                      showTitles: true,
                      reservedSize: 56,
                      getTitlesWidget: (v, meta) =>
                          Text(compactNumber(v), style: _axisStyle(context)),
                    ),
                  ),
                  bottomTitles: AxisTitles(
                    sideTitles: SideTitles(
                      showTitles: true,
                      reservedSize: 28,
                      getTitlesWidget: (v, meta) {
                        final i = v.round();
                        if (i < 0 || i >= groups.length) return const SizedBox.shrink();
                        return Padding(
                          padding: const EdgeInsets.only(top: 6),
                          child: Text(groups[i], style: _axisStyle(context)),
                        );
                      },
                    ),
                  ),
                ),
                barTouchData: BarTouchData(
                  touchTooltipData: BarTouchTooltipData(
                    getTooltipItem: (group, _, rod, rodIndex) => BarTooltipItem(
                      '${groups[group.x]} · ${seriesNames[rodIndex]}\n${Fmt.uzs(rod.toY)}',
                      const TextStyle(color: Colors.white, fontWeight: FontWeight.w700),
                    ),
                  ),
                ),
                barGroups: [
                  for (var g = 0; g < groups.length; g++)
                    BarChartGroupData(
                      x: g,
                      barsSpace: 2,
                      barRods: [
                        for (var s = 0; s < seriesNames.length; s++)
                          BarChartRodData(
                            toY: values[g][s],
                            color: chartColors[s % chartColors.length],
                            width: 8,
                            borderRadius: const BorderRadius.vertical(top: Radius.circular(2)),
                          ),
                      ],
                    ),
                ],
              ),
            ),
          ),
        ),
      ],
    );
  }
}

class _NoData extends StatelessWidget {
  const _NoData({required this.text});

  final String text;

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      height: 120,
      child: Center(child: Text(text, style: const TextStyle(fontSize: 16))),
    );
  }
}
