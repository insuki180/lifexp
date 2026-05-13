import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:fl_chart/fl_chart.dart';

import '../../app/app_tab_scaffold.dart';
import '../../domain/activity/activity_models.dart';
import '../activity/activity_controller.dart';

class StatsScreen extends ConsumerWidget {
  const StatsScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final activities = ref.watch(recentActivitiesProvider).valueOrNull ?? const [];
    final totals = <LifeStat, double>{
      for (final stat in LifeStat.values) stat: 0,
    };
    for (final activity in activities) {
      for (final entry in activity.statDeltas.entries) {
        totals[entry.key] = (totals[entry.key] ?? 0) + entry.value;
      }
    }

    return AppTabScaffold(
      title: 'Stats & Skills',
      selectedIndex: 1,
      body:
          activities.isEmpty
              ? const Center(child: Text('Skill growth appears here'))
              : ListView(
                padding: const EdgeInsets.all(16),
                children: [
                  SizedBox(
                    height: 220,
                    child: BarChart(
                      BarChartData(
                        borderData: FlBorderData(show: false),
                        gridData: const FlGridData(show: false),
                        titlesData: const FlTitlesData(show: false),
                        barGroups:
                            totals.entries.toList().asMap().entries.map((
                              indexed,
                            ) {
                              return BarChartGroupData(
                                x: indexed.key,
                                barRods: [
                                  BarChartRodData(
                                    toY: indexed.value.value,
                                    width: 16,
                                    color: Theme.of(context).colorScheme.primary,
                                    borderRadius: BorderRadius.circular(4),
                                  ),
                                ],
                              );
                            }).toList(),
                      ),
                    ),
                  ),
                  const SizedBox(height: 16),
                  ...totals.entries.map(
                    (entry) => ListTile(
                      title: Text(entry.key.name),
                      trailing: Text(entry.value.toStringAsFixed(1)),
                    ),
                  ),
                ],
              ),
    );
  }
}
