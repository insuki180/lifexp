import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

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

    return Scaffold(
      appBar: AppBar(title: const Text('Stats & Skills')),
      body:
          activities.isEmpty
              ? const Center(child: Text('Skill growth appears here'))
              : ListView(
                padding: const EdgeInsets.all(16),
                children:
                    totals.entries
                        .map(
                          (entry) => ListTile(
                            title: Text(entry.key.name),
                            trailing: Text(entry.value.toStringAsFixed(1)),
                          ),
                        )
                        .toList(),
              ),
    );
  }
}
