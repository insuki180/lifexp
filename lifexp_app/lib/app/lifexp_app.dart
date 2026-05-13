import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import 'router.dart';
import 'theme.dart';

class LifeXpApp extends StatelessWidget {
  const LifeXpApp({super.key});

  @override
  Widget build(BuildContext context) {
    return ProviderScope(
      child: MaterialApp.router(
        title: 'LifeXP',
        theme: buildLifeXpTheme(),
        routerConfig: appRouter,
      ),
    );
  }
}
