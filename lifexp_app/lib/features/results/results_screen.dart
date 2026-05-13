import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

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
                    if (result.similarityScore > .75)
                      const Text('Repeated pattern: novelty XP was reduced.'),
                    const SizedBox(height: 12),
                    Text(
                      'Momentum ${_signed(result.momentumDelta)}  |  '
                      'Energy ${_signed(result.energyDelta)}  |  '
                      'Entropy ${_signed(result.entropyDelta)}',
                    ),
                    const SizedBox(height: 16),
                    Text(
                      'Top stat gains',
                      style: Theme.of(context).textTheme.titleMedium,
                    ),
                    const SizedBox(height: 8),
                    ...result.statDeltas.entries
                        .where((entry) => entry.value > 0)
                        .map(
                          (entry) => Text(
                            '${entry.key.name}: +${entry.value.toStringAsFixed(1)}',
                          ),
                        ),
                    const SizedBox(height: 24),
                    FilledButton(
                      onPressed: () => context.go('/'),
                      child: const Text('Home'),
                    ),
                    const SizedBox(height: 8),
                    OutlinedButton(
                      onPressed: () => context.go('/history'),
                      child: const Text('View History'),
                    ),
                  ],
                ),
      ),
    );
  }

  String _signed(double value) {
    final sign = value >= 0 ? '+' : '';
    return '$sign${value.toStringAsFixed(1)}';
  }
}
