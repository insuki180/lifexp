import '../../domain/scoring/semantic_dimensions.dart';
import 'evaluation_contracts.dart';

class FakeEmbeddingService implements EmbeddingService {
  @override
  Future<EmbeddingVector> embed(String text) async {
    final seed = text.codeUnits.fold<int>(0, (sum, unit) => sum + unit);
    return EmbeddingVector(
      values: List<double>.generate(8, (index) => ((seed + index) % 17) / 17),
      hash: 'fake-$seed',
    );
  }
}

class FakeSimilarityRepository implements SimilarityRepository {
  const FakeSimilarityRepository({this.similarityScore = .15});

  final double similarityScore;

  @override
  Future<double> maxSimilarityFor(EmbeddingVector embedding) async {
    return similarityScore;
  }
}

class FakeSemanticEvaluationService implements SemanticEvaluationService {
  @override
  Future<SemanticEvaluation> evaluate(String text) async {
    final lower = text.toLowerCase();
    if (lower.contains('sql') || lower.contains('optimization')) {
      return SemanticEvaluation(
        dimensions: SemanticDimensions.fromUntrusted(
          mentalEffort: 9,
          physicalEffort: 0,
          discipline: 8,
          careerValue: 9,
          healthValue: 1,
          creativity: 4,
          socialValue: 0,
          recoveryValue: 0,
          harmfulness: 0,
          meaning: 8,
          confidence: .92,
        ),
        semanticCluster: 'career.deep_work',
        explanation:
            'SQL optimization is high-effort career work with strong discipline value.',
      );
    }

    return SemanticEvaluation(
      dimensions: SemanticDimensions.fromUntrusted(
        mentalEffort: 3,
        physicalEffort: 2,
        discipline: 4,
        careerValue: 2,
        healthValue: 3,
        creativity: 2,
        socialValue: 2,
        recoveryValue: 1,
        harmfulness: 0,
        meaning: 3,
        confidence: .7,
      ),
      semanticCluster: 'general.activity',
      explanation: 'This activity has moderate personal development value.',
    );
  }
}
