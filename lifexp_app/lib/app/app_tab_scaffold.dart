import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

class AppTabScaffold extends StatelessWidget {
  const AppTabScaffold({
    required this.title,
    required this.selectedIndex,
    required this.body,
    super.key,
  });

  final String title;
  final int selectedIndex;
  final Widget body;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text(title)),
      body: body,
      bottomNavigationBar: NavigationBar(
        selectedIndex: selectedIndex,
        onDestinationSelected: (index) {
          switch (index) {
            case 0:
              context.go('/');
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
