import 'package:flutter_test/flutter_test.dart';
import 'package:lifexp_app/app/lifexp_app.dart';

void main() {
  testWidgets('starts on the LifeXP dashboard', (tester) async {
    await tester.pumpWidget(const LifeXpApp());

    expect(find.text('LifeXP'), findsOneWidget);
    expect(find.text('Log Activity'), findsOneWidget);
  });
}
