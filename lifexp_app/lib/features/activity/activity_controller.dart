import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../domain/activity/activity_models.dart';
import '../evaluation/evaluation_pipeline.dart';
import '../evaluation/evaluation_providers.dart';
import '../storage/activity_local_repository.dart';

final activityRepositoryProvider = Provider<ActivityLocalRepository>((ref) {
  return InMemoryActivityLocalRepository();
});

final recentActivitiesProvider = StreamProvider<List<ActivityResult>>((ref) {
  return ref.watch(activityRepositoryProvider).watchRecent();
});

final activityControllerProvider =
    StateNotifierProvider<ActivityController, AsyncValue<ActivityResult?>>((ref) {
      return ActivityController(
        pipeline: ref.watch(evaluationPipelineProvider),
        repository: ref.watch(activityRepositoryProvider),
      );
    });

class ActivityController extends StateNotifier<AsyncValue<ActivityResult?>> {
  ActivityController({
    required EvaluationPipeline pipeline,
    required ActivityLocalRepository repository,
  }) : _pipeline = pipeline,
       _repository = repository,
       super(const AsyncData(null));

  final EvaluationPipeline _pipeline;
  final ActivityLocalRepository _repository;

  Future<void> submit(String text) async {
    if (text.trim().isEmpty) {
      return;
    }
    state = const AsyncLoading();
    final result = await AsyncValue.guard(
      () => _pipeline.evaluate(text: text, profile: ProfileSnapshot.initial()),
    );
    if (result.hasValue && result.value != null) {
      await _repository.saveResult(result.value!);
    }
    state = result;
  }
}
