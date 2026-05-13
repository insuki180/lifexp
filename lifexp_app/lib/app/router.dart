import 'package:go_router/go_router.dart';

import '../features/activity/add_activity_screen.dart';
import '../features/history/history_screen.dart';
import '../features/home/home_screen.dart';
import '../features/insights/insights_screen.dart';
import '../features/results/results_screen.dart';
import '../features/stats/stats_screen.dart';

final appRouter = GoRouter(
  routes: [
    GoRoute(path: '/', builder: (context, state) => const HomeScreen()),
    GoRoute(path: '/add', builder: (context, state) => const AddActivityScreen()),
    GoRoute(path: '/results', builder: (context, state) => const ResultsScreen()),
    GoRoute(path: '/stats', builder: (context, state) => const StatsScreen()),
    GoRoute(path: '/history', builder: (context, state) => const HistoryScreen()),
    GoRoute(path: '/insights', builder: (context, state) => const InsightsScreen()),
  ],
);
