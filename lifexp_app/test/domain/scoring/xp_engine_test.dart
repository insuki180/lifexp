import 'package:flutter_test/flutter_test.dart';
import 'package:lifexp_app/domain/scoring/semantic_dimensions.dart';

void main() {
  group('SemanticDimensions', () {
    test('clamps all semantic dimensions to the 0-10 range', () {
      final dimensions = SemanticDimensions.fromUntrusted(
        mentalEffort: 12,
        physicalEffort: -2,
        discipline: 8,
        careerValue: 7,
        healthValue: 3,
        creativity: 4,
        socialValue: 2,
        recoveryValue: 1,
        harmfulness: 11,
        meaning: 9,
        confidence: 1.4,
      );

      expect(dimensions.mentalEffort, 10);
      expect(dimensions.physicalEffort, 0);
      expect(dimensions.harmfulness, 10);
      expect(dimensions.confidence, 1);
    });
  });
}
