import '../scoring/semantic_dimensions.dart';

enum SyncStatus { pending, synced, failed }

enum EvaluationStatus { pending, evaluated, failed }

enum LifeStat {
  intelligence,
  physical,
  wealth,
  creativity,
  social,
  discipline,
  recovery,
}

class ActivityLog {
  const ActivityLog({
    required this.id,
    required this.text,
    required this.createdAt,
    required this.syncStatus,
    required this.evaluationStatus,
  });

  final String id;
  final String text;
  final DateTime createdAt;
  final SyncStatus syncStatus;
  final EvaluationStatus evaluationStatus;
}

class ActivityResult {
  const ActivityResult({
    required this.activity,
    required this.dimensions,
    required this.embeddingHash,
    required this.similarityScore,
    required this.noveltyScore,
    required this.semanticCluster,
    required this.xpAwarded,
    required this.statDeltas,
    required this.momentumDelta,
    required this.energyDelta,
    required this.entropyDelta,
    required this.explanation,
  });

  final ActivityLog activity;
  final SemanticDimensions dimensions;
  final String embeddingHash;
  final double similarityScore;
  final double noveltyScore;
  final String semanticCluster;
  final int xpAwarded;
  final Map<LifeStat, double> statDeltas;
  final double momentumDelta;
  final double energyDelta;
  final double entropyDelta;
  final String explanation;
}

class ProfileSnapshot {
  const ProfileSnapshot({
    required this.level,
    required this.currentXp,
    required this.momentum,
    required this.energy,
    required this.entropy,
    required this.streakDays,
    required this.stats,
  });

  factory ProfileSnapshot.initial() {
    return const ProfileSnapshot(
      level: 1,
      currentXp: 0,
      momentum: 1,
      energy: 70,
      entropy: 20,
      streakDays: 0,
      stats: <LifeStat, double>{
        LifeStat.intelligence: 0,
        LifeStat.physical: 0,
        LifeStat.wealth: 0,
        LifeStat.creativity: 0,
        LifeStat.social: 0,
        LifeStat.discipline: 0,
        LifeStat.recovery: 0,
      },
    );
  }

  final int level;
  final int currentXp;
  final double momentum;
  final double energy;
  final double entropy;
  final int streakDays;
  final Map<LifeStat, double> stats;
}
