import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../core/config/app_config.dart';
import '../../core/time/clock.dart';
import '../../domain/scoring/xp_engine.dart';
import '../ai/gemini_semantic_evaluation_service.dart';
import '../ai/google_embedding_service.dart';
import 'evaluation_contracts.dart';
import 'evaluation_pipeline.dart';
import 'fake_evaluation_adapters.dart';

final appConfigProvider = Provider<AppConfig>((ref) {
  return AppConfig.fromEnvironment();
});

final clockProvider = Provider<Clock>((ref) {
  return const SystemClock();
});

final xpEngineProvider = Provider<XpEngine>((ref) {
  return const XpEngine();
});

final embeddingServiceProvider = Provider<EmbeddingService>((ref) {
  final config = ref.watch(appConfigProvider);
  if (!config.hasGemini) {
    return FakeEmbeddingService();
  }
  return GoogleEmbeddingService(apiKey: config.geminiApiKey);
});

final semanticEvaluationServiceProvider =
    Provider<SemanticEvaluationService>((ref) {
      final config = ref.watch(appConfigProvider);
      if (!config.hasGemini) {
        return FakeSemanticEvaluationService();
      }
      return GeminiSemanticEvaluationService(apiKey: config.geminiApiKey);
    });

final similarityRepositoryProvider = Provider<SimilarityRepository>((ref) {
  return const FakeSimilarityRepository();
});

final evaluationPipelineProvider = Provider<EvaluationPipeline>((ref) {
  return EvaluationPipeline(
    clock: ref.watch(clockProvider),
    embeddingService: ref.watch(embeddingServiceProvider),
    semanticEvaluationService: ref.watch(semanticEvaluationServiceProvider),
    similarityRepository: ref.watch(similarityRepositoryProvider),
    xpEngine: ref.watch(xpEngineProvider),
  );
});
