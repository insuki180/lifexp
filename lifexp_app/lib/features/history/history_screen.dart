import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../app/app_tab_scaffold.dart';
import '../activity/activity_controller.dart';

class HistoryScreen extends ConsumerWidget {
  const HistoryScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final activities = ref.watch(recentActivitiesProvider).valueOrNull ?? const [];

    return AppTabScaffold(
      title: 'Activity History',
      selectedIndex: 2,
      body:
          activities.isEmpty
              ? const Center(child: Text('Logged activities appear here'))
              : ListView.separated(
                padding: const EdgeInsets.all(16),
                itemCount: activities.length,
                separatorBuilder: (_, _) => const SizedBox(height: 8),
                itemBuilder: (context, index) {
                  final result = activities[index];
                  return Card(
                    child: ListTile(
                      title: Text(result.activity.text),
                      subtitle: Text(
                        '${result.semanticCluster} · ${result.activity.syncStatus.name}',
                      ),
                      trailing: Text('+${result.xpAwarded} XP'),
                    ),
                  );
                },
              ),
    );
  }
}
