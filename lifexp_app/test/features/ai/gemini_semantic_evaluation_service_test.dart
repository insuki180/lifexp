import 'package:flutter_test/flutter_test.dart';
import 'package:lifexp_app/features/ai/gemini_semantic_evaluation_service.dart';

void main() {
  test('parses bounded Gemini semantic evaluation JSON', () {
    const json = '''
    {
      "mentalEffort": 8,
      "physicalEffort": 0,
      "discipline": 7,
      "careerValue": 9,
      "healthValue": 1,
      "creativity": 4,
      "socialValue": 0,
      "recoveryValue": 0,
      "harmfulness": 0,
      "meaning": 8,
      "confidence": 0.91,
      "semanticCluster": "career.deep_work",
      "explanation": "Focused SQL optimization is meaningful career work."
    }
    ''';

    final evaluation = GeminiSemanticEvaluationParser.parse(json);

    expect(evaluation.dimensions.mentalEffort, 8);
    expect(evaluation.semanticCluster, 'career.deep_work');
    expect(evaluation.explanation, contains('SQL optimization'));
  });
}
