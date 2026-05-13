import 'package:flutter/material.dart';

import 'router.dart';
import 'theme.dart';

class LifeXpApp extends StatelessWidget {
  const LifeXpApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp.router(
      title: 'LifeXP',
      theme: buildLifeXpTheme(),
      routerConfig: appRouter,
    );
  }
}
