import 'package:flutter_test/flutter_test.dart';
import 'package:lifexp_app/domain/activity/activity_models.dart';
import 'package:lifexp_app/domain/scoring/semantic_dimensions.dart';
import 'package:lifexp_app/domain/scoring/xp_engine.dart';

void main() {
  group('SemanticDimensions', () {
    test('clamps all semantic dimensions to the 0-10 range', () {
      final dimensions = SemanticDimensions.fromUntrusted(
        mentalEffort: 12,
        physicalEffort: -2,
        discipline: 8,
        careerValue: 7,
        healthValue: 3,
        creativity: 4,
        socialValue: 2,
        recoveryValue: 1,
        harmfulness: 11,
        meaning: 9,
        confidence: 1.4,
      );

      expect(dimensions.mentalEffort, 10);
      expect(dimensions.physicalEffort, 0);
      expect(dimensions.harmfulness, 10);
      expect(dimensions.confidence, 1);
    });
  });

  group('XpEngine', () {
    const engine = XpEngine();
    final profile = ProfileSnapshot.initial();

    test('rewards meaningful high-effort work more than low-value activity', () {
      final deepWork = engine.score(
        dimensions: SemanticDimensions.fromUntrusted(
          mentalEffort: 9,
          physicalEffort: 1,
          discipline: 8,
          careerValue: 9,
          healthValue: 2,
          creativity: 5,
          socialValue: 1,
          recoveryValue: 0,
          harmfulness: 0,
          meaning: 8,
          confidence: .9,
        ),
        similarityScore: .15,
        noveltyScore: .85,
        profile: profile,
      );

      final scrolling = engine.score(
        dimensions: SemanticDimensions.fromUntrusted(
          mentalEffort: 1,
          physicalEffort: 0,
          discipline: 0,
          careerValue: 0,
          healthValue: 0,
          creativity: 0,
          socialValue: 1,
          recoveryValue: 1,
          harmfulness: 6,
          meaning: 0,
          confidence: .8,
        ),
        similarityScore: .2,
        noveltyScore: .8,
        profile: profile,
      );

      expect(deepWork.finalXp, greaterThan(scrolling.finalXp));
      expect(deepWork.statDeltas[LifeStat.intelligence], greaterThan(0));
      expect(deepWork.statDeltas[LifeStat.wealth], greaterThan(0));
    });

    test('applies novelty decay while preserving discipline XP', () {
      final dimensions = SemanticDimensions.fromUntrusted(
        mentalEffort: 2,
        physicalEffort: 1,
        discipline: 8,
        careerValue: 1,
        healthValue: 7,
        creativity: 0,
        socialValue: 0,
        recoveryValue: 1,
        harmfulness: 0,
        meaning: 4,
        confidence: .9,
      );

      final fresh = engine.score(
        dimensions: dimensions,
        similarityScore: .1,
        noveltyScore: .9,
        profile: profile,
      );
      final repeated = engine.score(
        dimensions: dimensions,
        similarityScore: .95,
        noveltyScore: .05,
        profile: profile,
      );

      expect(repeated.finalXp, lessThan(fresh.finalXp));
      expect(repeated.finalXp, greaterThan(0));
      expect(repeated.disciplineXp, greaterThan(0));
    });

    test('recovery restores energy and can reduce entropy', () {
      final result = engine.score(
        dimensions: SemanticDimensions.fromUntrusted(
          mentalEffort: 1,
          physicalEffort: 0,
          discipline: 5,
          careerValue: 0,
          healthValue: 6,
          creativity: 0,
          socialValue: 0,
          recoveryValue: 9,
          harmfulness: 0,
          meaning: 6,
          confidence: .9,
        ),
        similarityScore: .3,
        noveltyScore: .7,
        profile: profile,
      );

      expect(result.energyDelta, greaterThan(0));
      expect(result.entropyDelta, lessThanOrEqualTo(0));
      expect(result.statDeltas[LifeStat.recovery], greaterThan(0));
    });
  });
}
