import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../activity/activity_controller.dart';

class ResultsScreen extends ConsumerWidget {
  const ResultsScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final result = ref.watch(activityControllerProvider).valueOrNull;

    return Scaffold(
      appBar: AppBar(title: const Text('Activity Result')),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child:
            result == null
                ? const Text('No activity result yet')
                : Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      result.activity.text,
                      style: Theme.of(context).textTheme.titleLarge,
                    ),
                    const SizedBox(height: 12),
                    Text(
                      '+${result.xpAwarded} XP',
                      style: Theme.of(context).textTheme.headlineMedium,
                    ),
                    const SizedBox(height: 12),
                    Text(result.explanation),
                    const SizedBox(height: 12),
                    Text('Novelty ${(result.noveltyScore * 100).round()}%'),
                  ],
                ),
      ),
    );
  }
}
