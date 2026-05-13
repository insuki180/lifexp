import 'package:flutter_test/flutter_test.dart';
import 'package:lifexp_app/core/time/clock.dart';
import 'package:lifexp_app/domain/activity/activity_models.dart';
import 'package:lifexp_app/domain/scoring/xp_engine.dart';
import 'package:lifexp_app/features/evaluation/evaluation_pipeline.dart';
import 'package:lifexp_app/features/evaluation/fake_evaluation_adapters.dart';

void main() {
  test('evaluates a natural language activity into a scored result', () async {
    final pipeline = EvaluationPipeline(
      clock: FixedClock(DateTime.utc(2026, 5, 13, 10)),
      embeddingService: FakeEmbeddingService(),
      semanticEvaluationService: FakeSemanticEvaluationService(),
      similarityRepository: const FakeSimilarityRepository(similarityScore: .2),
      xpEngine: const XpEngine(),
    );

    final result = await pipeline.evaluate(
      text: 'Worked on SQL optimization for 2 hours',
      profile: ProfileSnapshot.initial(),
    );

    expect(result.activity.text, 'Worked on SQL optimization for 2 hours');
    expect(result.activity.evaluationStatus, EvaluationStatus.evaluated);
    expect(result.xpAwarded, greaterThan(0));
    expect(result.noveltyScore, closeTo(.8, .001));
    expect(result.semanticCluster, 'career.deep_work');
    expect(result.explanation, contains('SQL optimization'));
  });
}
