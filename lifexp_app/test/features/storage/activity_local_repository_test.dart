import 'package:flutter_test/flutter_test.dart';
import 'package:lifexp_app/domain/activity/activity_models.dart';
import 'package:lifexp_app/domain/scoring/semantic_dimensions.dart';
import 'package:lifexp_app/features/storage/activity_local_repository.dart';

void main() {
  test('in-memory repository saves and returns activity results', () async {
    final repository = InMemoryActivityLocalRepository();
    final result = ActivityResult(
      activity: ActivityLog(
        id: 'a1',
        text: 'Played cricket with friends',
        createdAt: DateTime.utc(2026, 5, 13),
        syncStatus: SyncStatus.pending,
        evaluationStatus: EvaluationStatus.evaluated,
      ),
      dimensions: SemanticDimensions.fromUntrusted(
        mentalEffort: 2,
        physicalEffort: 8,
        discipline: 4,
        careerValue: 0,
        healthValue: 8,
        creativity: 1,
        socialValue: 7,
        recoveryValue: 2,
        harmfulness: 0,
        meaning: 6,
        confidence: .9,
      ),
      embeddingHash: 'fake',
      similarityScore: .1,
      noveltyScore: .9,
      semanticCluster: 'physical.team_sport',
      xpAwarded: 60,
      statDeltas: const {LifeStat.physical: 3},
      momentumDelta: .04,
      energyDelta: -3,
      entropyDelta: -1,
      explanation: 'Cricket adds physical and social growth.',
    );

    await repository.saveResult(result);
    final all = await repository.watchRecent().first;

    expect(all.single.activity.text, 'Played cricket with friends');
    expect(all.single.activity.syncStatus, SyncStatus.pending);
  });
}
