import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:lifexp_app/app/lifexp_app.dart';

void main() {
  testWidgets('logs an activity and shows a result', (tester) async {
    await tester.pumpWidget(const LifeXpApp());

    await tester.tap(find.text('Log Activity'));
    await tester.pumpAndSettle();
    await tester.enterText(find.byType(TextField), 'Meditated for 20 minutes');
    await tester.tap(find.text('Evaluate'));
    await tester.pumpAndSettle();

    expect(find.textContaining('Meditated for 20 minutes'), findsOneWidget);
    expect(find.textContaining('XP'), findsWidgets);
  });
}
