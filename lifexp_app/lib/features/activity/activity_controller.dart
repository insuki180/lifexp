import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../core/time/clock.dart';
import '../../domain/activity/activity_models.dart';
import '../../domain/scoring/xp_engine.dart';
import '../evaluation/evaluation_pipeline.dart';
import '../evaluation/fake_evaluation_adapters.dart';

final activityControllerProvider =
    StateNotifierProvider<ActivityController, AsyncValue<ActivityResult?>>((ref) {
      final pipeline = EvaluationPipeline(
        clock: const SystemClock(),
        embeddingService: FakeEmbeddingService(),
        semanticEvaluationService: FakeSemanticEvaluationService(),
        similarityRepository: const FakeSimilarityRepository(),
        xpEngine: const XpEngine(),
      );
      return ActivityController(pipeline);
    });

class ActivityController extends StateNotifier<AsyncValue<ActivityResult?>> {
  ActivityController(this._pipeline) : super(const AsyncData(null));

  final EvaluationPipeline _pipeline;

  Future<void> submit(String text) async {
    if (text.trim().isEmpty) {
      return;
    }
    state = const AsyncLoading();
    state = await AsyncValue.guard(
      () => _pipeline.evaluate(text: text, profile: ProfileSnapshot.initial()),
    );
  }
}
