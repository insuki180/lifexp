import '../../domain/scoring/semantic_dimensions.dart';

class EmbeddingVector {
  const EmbeddingVector({required this.values, required this.hash});

  final List<double> values;
  final String hash;
}

class SemanticEvaluation {
  const SemanticEvaluation({
    required this.dimensions,
    required this.semanticCluster,
    required this.explanation,
  });

  final SemanticDimensions dimensions;
  final String semanticCluster;
  final String explanation;
}

abstract class EmbeddingService {
  Future<EmbeddingVector> embed(String text);
}

abstract class SemanticEvaluationService {
  Future<SemanticEvaluation> evaluate(String text);
}

abstract class SimilarityRepository {
  Future<double> maxSimilarityFor(EmbeddingVector embedding);
}
