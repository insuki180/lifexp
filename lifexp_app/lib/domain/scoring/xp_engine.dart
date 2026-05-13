import '../activity/activity_models.dart';
import 'semantic_dimensions.dart';

class XpScoreResult {
  const XpScoreResult({
    required this.baseXp,
    required this.disciplineXp,
    required this.finalXp,
    required this.statDeltas,
    required this.momentumDelta,
    required this.energyDelta,
    required this.entropyDelta,
    required this.repetitionDecay,
    required this.levelAfter,
  });

  final int baseXp;
  final int disciplineXp;
  final int finalXp;
  final Map<LifeStat, double> statDeltas;
  final double momentumDelta;
  final double energyDelta;
  final double entropyDelta;
  final double repetitionDecay;
  final int levelAfter;
}

class XpEngine {
  const XpEngine();

  XpScoreResult score({
    required SemanticDimensions dimensions,
    required double similarityScore,
    required double noveltyScore,
    required ProfileSnapshot profile,
  }) {
    final safeSimilarity = similarityScore.clamp(0, 1);
    final safeNovelty = noveltyScore.clamp(0, 1);
    final effort = dimensions.mentalEffort + dimensions.physicalEffort;
    final value =
        dimensions.careerValue +
        dimensions.healthValue +
        dimensions.creativity +
        dimensions.socialValue +
        dimensions.meaning;
    final base =
        (effort * 3.2 + value * 2.2 + dimensions.discipline * 2).round();
    final disciplineXp = (dimensions.discipline * 2.5).round();
    final noveltyMultiplier = 0.45 + safeNovelty * 0.55;
    final repetitionDecay = 1 - (safeSimilarity * 0.45);
    final harmfulnessPenalty = 1 - (dimensions.harmfulness * 0.055);
    final confidenceMultiplier = 0.75 + dimensions.confidence * 0.25;
    final momentumMultiplier = profile.momentum.clamp(0.75, 1.35);

    final variableXp =
        (base - disciplineXp).clamp(0, 1000) *
        noveltyMultiplier *
        repetitionDecay;
    final finalXp =
        ((variableXp + disciplineXp) *
                harmfulnessPenalty.clamp(0.35, 1) *
                confidenceMultiplier *
                momentumMultiplier)
            .round()
            .clamp(1, 250);

    final statDeltas = <LifeStat, double>{
      LifeStat.intelligence: dimensions.mentalEffort * .35,
      LifeStat.physical:
          dimensions.physicalEffort * .4 + dimensions.healthValue * .12,
      LifeStat.wealth: dimensions.careerValue * .32,
      LifeStat.creativity: dimensions.creativity * .35,
      LifeStat.social: dimensions.socialValue * .35,
      LifeStat.discipline: dimensions.discipline * .3,
      LifeStat.recovery: dimensions.recoveryValue * .4,
    };

    final productiveSignal =
        dimensions.discipline +
        dimensions.careerValue +
        dimensions.healthValue +
        dimensions.meaning -
        dimensions.harmfulness;
    final momentumDelta = (productiveSignal / 100).clamp(-0.08, 0.12);
    final energyDelta =
        (dimensions.recoveryValue * 1.8 -
                dimensions.mentalEffort * .45 -
                dimensions.physicalEffort * .55)
            .clamp(-12, 14);
    final entropyDelta =
        (dimensions.harmfulness * .9 +
                safeSimilarity * 2 -
                dimensions.discipline * .25 -
                dimensions.meaning * .2 -
                dimensions.recoveryValue * .25)
            .clamp(-8, 10);

    return XpScoreResult(
      baseXp: base,
      disciplineXp: disciplineXp,
      finalXp: finalXp,
      statDeltas: statDeltas,
      momentumDelta: momentumDelta.toDouble(),
      energyDelta: energyDelta.toDouble(),
      entropyDelta: entropyDelta.toDouble(),
      repetitionDecay: repetitionDecay.toDouble(),
      levelAfter: _levelForXp(profile.currentXp + finalXp),
    );
  }

  int _levelForXp(int totalXp) {
    var level = 1;
    var threshold = 100;
    var remaining = totalXp;
    while (remaining >= threshold) {
      remaining -= threshold;
      level += 1;
      threshold = (threshold * 1.18).round();
    }
    return level;
  }
}
