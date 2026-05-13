import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import '../activity/activity_controller.dart';

class HomeScreen extends ConsumerWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final activities = ref.watch(recentActivitiesProvider).valueOrNull ?? const [];
    final totalXp = activities.fold<int>(0, (sum, item) => sum + item.xpAwarded);

    return Scaffold(
      appBar: AppBar(title: const Text('LifeXP')),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          Text('Level 1', style: Theme.of(context).textTheme.headlineMedium),
          const SizedBox(height: 8),
          const LinearProgressIndicator(value: .18),
          const SizedBox(height: 16),
          const Text('Energy 70  |  Momentum 1.0x  |  Streak 0 days'),
          const SizedBox(height: 12),
          Text('Total logged XP $totalXp'),
          Text('Recent activities ${activities.length}'),
          const SizedBox(height: 24),
          FilledButton(
            onPressed: () => context.go('/add'),
            child: const Text('Log Activity'),
          ),
        ],
      ),
      bottomNavigationBar: NavigationBar(
        selectedIndex: 0,
        onDestinationSelected: (index) {
          switch (index) {
            case 1:
              context.go('/stats');
            case 2:
              context.go('/history');
          }
        },
        destinations: const [
          NavigationDestination(icon: Icon(Icons.dashboard), label: 'Home'),
          NavigationDestination(icon: Icon(Icons.insights), label: 'Stats'),
          NavigationDestination(icon: Icon(Icons.history), label: 'History'),
        ],
      ),
    );
  }
}
