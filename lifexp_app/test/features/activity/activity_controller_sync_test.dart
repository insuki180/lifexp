import 'package:flutter_test/flutter_test.dart';
import 'package:lifexp_app/core/time/clock.dart';
import 'package:lifexp_app/domain/activity/activity_models.dart';
import 'package:lifexp_app/domain/scoring/xp_engine.dart';
import 'package:lifexp_app/features/activity/activity_controller.dart';
import 'package:lifexp_app/features/evaluation/evaluation_pipeline.dart';
import 'package:lifexp_app/features/evaluation/fake_evaluation_adapters.dart';
import 'package:lifexp_app/features/storage/activity_local_repository.dart';
import 'package:lifexp_app/features/sync/supabase_activity_sync.dart';

void main() {
  test('saves locally and pushes successful evaluations to sync service', () async {
    final repository = InMemoryActivityLocalRepository();
    final sync = RecordingActivitySyncService();
    final controller = ActivityController(
      pipeline: EvaluationPipeline(
        clock: FixedClock(DateTime.utc(2026, 5, 13)),
        embeddingService: FakeEmbeddingService(),
        semanticEvaluationService: FakeSemanticEvaluationService(),
        similarityRepository: const FakeSimilarityRepository(),
        xpEngine: const XpEngine(),
      ),
      repository: repository,
      syncService: sync,
    );

    await controller.submit('Worked on SQL optimization for 2 hours');

    final local = await repository.watchRecent().first;
    expect(local, hasLength(1));
    expect(sync.pushed, hasLength(1));
    expect(sync.pushed.single.activity.text, 'Worked on SQL optimization for 2 hours');
  });
}

class RecordingActivitySyncService implements ActivitySyncService {
  final List<ActivityResult> pushed = [];

  @override
  Future<void> push(ActivityResult result) async {
    pushed.add(result);
  }
}
