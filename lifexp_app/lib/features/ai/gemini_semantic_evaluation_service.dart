import 'dart:convert';

import '../../domain/scoring/semantic_dimensions.dart';
import '../evaluation/evaluation_contracts.dart';

class GeminiSemanticEvaluationParser {
  static SemanticEvaluation parse(String body) {
    final decoded = jsonDecode(body) as Map<String, dynamic>;
    return SemanticEvaluation(
      dimensions: SemanticDimensions.fromUntrusted(
        mentalEffort: decoded['mentalEffort'] as num,
        physicalEffort: decoded['physicalEffort'] as num,
        discipline: decoded['discipline'] as num,
        careerValue: decoded['careerValue'] as num,
        healthValue: decoded['healthValue'] as num,
        creativity: decoded['creativity'] as num,
        socialValue: decoded['socialValue'] as num,
        recoveryValue: decoded['recoveryValue'] as num,
        harmfulness: decoded['harmfulness'] as num,
        meaning: decoded['meaning'] as num,
        confidence: decoded['confidence'] as num,
      ),
      semanticCluster: decoded['semanticCluster'] as String,
      explanation: decoded['explanation'] as String,
    );
  }
}

class GeminiSemanticEvaluationService implements SemanticEvaluationService {
  const GeminiSemanticEvaluationService({required this.generateJson});

  final Future<String> Function(String prompt) generateJson;

  @override
  Future<SemanticEvaluation> evaluate(String text) async {
    final json = await generateJson(_promptFor(text));
    return GeminiSemanticEvaluationParser.parse(json);
  }

  String _promptFor(String text) {
    return '''
Evaluate this completed real-life activity for LifeXP: "$text"

Return strict JSON only with:
mentalEffort, physicalEffort, discipline, careerValue, healthValue,
creativity, socialValue, recoveryValue, harmfulness, meaning,
confidence, semanticCluster, explanation.

All dimension values must be numbers from 0 to 10. Confidence must be 0 to 1.
Do not assign XP.
''';
  }
}
