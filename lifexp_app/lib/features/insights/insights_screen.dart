import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../activity/activity_controller.dart';

class InsightsScreen extends ConsumerWidget {
  const InsightsScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final activities = ref.watch(recentActivitiesProvider).valueOrNull ?? const [];
    final clusterCounts = <String, int>{};
    for (final activity in activities) {
      clusterCounts.update(
        activity.semanticCluster,
        (value) => value + 1,
        ifAbsent: () => 1,
      );
    }
    final strongestCluster =
        clusterCounts.entries.toList()
          ..sort((a, b) => b.value.compareTo(a.value));

    return Scaffold(
      appBar: AppBar(title: const Text('Insights')),
      body:
          activities.isEmpty
              ? const Center(child: Text('Identity drift insights appear here'))
              : ListView(
                padding: const EdgeInsets.all(16),
                children: [
                  Text(
                    'Strongest pattern: ${strongestCluster.first.key}',
                    style: Theme.of(context).textTheme.titleLarge,
                  ),
                  const SizedBox(height: 12),
                  Text('Logged activities: ${activities.length}'),
                  const SizedBox(height: 12),
                  Text(
                    clusterCounts.length == 1
                        ? 'Balance warning: your recent growth is concentrated in one area.'
                        : 'Your recent activity is spread across ${clusterCounts.length} areas.',
                  ),
                ],
              ),
    );
  }
}
