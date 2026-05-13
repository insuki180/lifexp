import 'package:uuid/uuid.dart';

import '../../core/time/clock.dart';
import '../../domain/activity/activity_models.dart';
import '../../domain/scoring/xp_engine.dart';
import 'evaluation_contracts.dart';

class EvaluationPipeline {
  EvaluationPipeline({
    required this.clock,
    required this.embeddingService,
    required this.semanticEvaluationService,
    required this.similarityRepository,
    required this.xpEngine,
    Uuid? uuid,
  }) : _uuid = uuid ?? const Uuid();

  final Clock clock;
  final EmbeddingService embeddingService;
  final SemanticEvaluationService semanticEvaluationService;
  final SimilarityRepository similarityRepository;
  final XpEngine xpEngine;
  final Uuid _uuid;

  Future<ActivityResult> evaluate({
    required String text,
    required ProfileSnapshot profile,
  }) async {
    final trimmed = text.trim();
    final activity = ActivityLog(
      id: _uuid.v4(),
      text: trimmed,
      createdAt: clock.now(),
      syncStatus: SyncStatus.pending,
      evaluationStatus: EvaluationStatus.evaluated,
    );
    final embedding = await embeddingService.embed(trimmed);
    final similarity = await similarityRepository.maxSimilarityFor(embedding);
    final novelty = (1 - similarity).clamp(0, 1).toDouble();
    final semantic = await semanticEvaluationService.evaluate(trimmed);
    final score = xpEngine.score(
      dimensions: semantic.dimensions,
      similarityScore: similarity,
      noveltyScore: novelty,
      profile: profile,
    );

    return ActivityResult(
      activity: activity,
      dimensions: semantic.dimensions,
      embeddingHash: embedding.hash,
      similarityScore: similarity,
      noveltyScore: novelty,
      semanticCluster: semantic.semanticCluster,
      xpAwarded: score.finalXp,
      statDeltas: score.statDeltas,
      momentumDelta: score.momentumDelta,
      energyDelta: score.energyDelta,
      entropyDelta: score.entropyDelta,
      explanation: semantic.explanation,
    );
  }
}
