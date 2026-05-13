# LifeXP MVP Implementation Plan

> **For agentic workers:** REQUIRED SUB-SKILL: Use superpowers:subagent-driven-development (recommended) or superpowers:executing-plans to implement this plan task-by-task. Steps use checkbox (`- [ ]`) syntax for tracking.

**Goal:** Build the PRD-defined LifeXP MVP as an offline-first Flutter app in `lifexp_app`, with deterministic XP/stat gameplay, local persistence, Supabase/pgvector sync, Gemini semantic evaluation, embedding memory, core screens, and APK release.

**Architecture:** Create a Flutter/Riverpod app whose domain and scoring core are pure Dart, testable, and independent of UI/network/storage. Use Isar for local-first persistence, Supabase/PostgreSQL/pgvector for cloud and similarity search, and adapter interfaces for Gemini Flash plus `text-embedding-004` so the app works with deterministic fakes during development and tests.

**Tech Stack:** Flutter, Dart, Riverpod, GoRouter, Isar, Supabase Flutter, PostgreSQL, pgvector, Gemini Flash, `text-embedding-004`, fl_chart, Rive-ready animation hooks, Android APK build.

---

## File Structure

- `LifeXP_Final_PRD.docx`: source PRD; do not modify during implementation.
- `docs/superpowers/specs/2026-05-13-lifexp-mvp-design.md`: approved design spec.
- `docs/superpowers/plans/2026-05-13-lifexp-mvp.md`: this plan.
- `.gitignore`: ignore generated/build/secret files, including `.superpowers/`.
- `lifexp_app/pubspec.yaml`: Flutter dependencies and asset declarations.
- `lifexp_app/lib/main.dart`: app bootstrap.
- `lifexp_app/lib/app/lifexp_app.dart`: Material app, theme, routing shell.
- `lifexp_app/lib/app/router.dart`: route definitions.
- `lifexp_app/lib/app/theme.dart`: LifeXP visual theme.
- `lifexp_app/lib/core/config/app_config.dart`: environment/config lookup.
- `lifexp_app/lib/core/errors/app_failure.dart`: typed app failures.
- `lifexp_app/lib/core/time/clock.dart`: injectable clock for tests.
- `lifexp_app/lib/domain/activity/activity_models.dart`: pure Dart activity/domain models.
- `lifexp_app/lib/domain/scoring/semantic_dimensions.dart`: validated semantic dimensions.
- `lifexp_app/lib/domain/scoring/xp_engine.dart`: deterministic XP/stat/streak/momentum/energy/entropy math.
- `lifexp_app/lib/domain/scoring/xp_engine_test_fixtures.dart`: reusable test fixtures.
- `lifexp_app/lib/features/evaluation/evaluation_contracts.dart`: AI, embedding, similarity, repository interfaces.
- `lifexp_app/lib/features/evaluation/evaluation_pipeline.dart`: activity evaluation orchestration.
- `lifexp_app/lib/features/evaluation/fake_evaluation_adapters.dart`: deterministic fake services.
- `lifexp_app/lib/features/storage/isar_models.dart`: Isar collection models.
- `lifexp_app/lib/features/storage/activity_local_repository.dart`: Isar-backed repository.
- `lifexp_app/lib/features/sync/supabase_schema.sql`: Supabase schema and pgvector setup.
- `lifexp_app/lib/features/sync/supabase_activity_sync.dart`: cloud sync adapter.
- `lifexp_app/lib/features/ai/gemini_semantic_evaluation_service.dart`: Gemini semantic evaluator.
- `lifexp_app/lib/features/ai/google_embedding_service.dart`: embedding adapter.
- `lifexp_app/lib/features/home/home_screen.dart`: dashboard.
- `lifexp_app/lib/features/activity/add_activity_screen.dart`: natural-language logging screen.
- `lifexp_app/lib/features/results/results_screen.dart`: XP/result feedback.
- `lifexp_app/lib/features/stats/stats_screen.dart`: stats and skill tree.
- `lifexp_app/lib/features/history/history_screen.dart`: activity history.
- `lifexp_app/lib/features/insights/insights_screen.dart`: trend/identity drift screen.
- `lifexp_app/test/domain/scoring/xp_engine_test.dart`: scoring core unit tests.
- `lifexp_app/test/features/evaluation/evaluation_pipeline_test.dart`: pipeline tests with fakes.
- `lifexp_app/test/features/storage/activity_local_repository_test.dart`: local persistence tests.
- `lifexp_app/test/widget/activity_logging_flow_test.dart`: widget flow test.

---

### Task 1: Bootstrap Workspace And Flutter Project

**Files:**
- Create: `.gitignore`
- Create: `lifexp_app/` via `flutter create lifexp_app`
- Modify: `lifexp_app/pubspec.yaml`

- [ ] **Step 1: Initialize git at the workspace root**

Run:

```powershell
git init
```

Expected: repository initialized in `E:\life\.git`.

- [ ] **Step 2: Add root ignore rules**

Create `.gitignore`:

```gitignore
.superpowers/
.env
.env.*
*.log

lifexp_app/.dart_tool/
lifexp_app/.flutter-plugins
lifexp_app/.flutter-plugins-dependencies
lifexp_app/build/
lifexp_app/coverage/
lifexp_app/android/app/*.jks
lifexp_app/android/key.properties
```

- [ ] **Step 3: Create Flutter app in the approved subfolder**

Run:

```powershell
flutter create lifexp_app
```

Expected: `lifexp_app/lib/main.dart`, `lifexp_app/pubspec.yaml`, `lifexp_app/test/widget_test.dart`, and Android project files are created.

- [ ] **Step 4: Add MVP dependencies**

Run:

```powershell
Set-Location lifexp_app
flutter pub add flutter_riverpod go_router isar isar_flutter_libs path_provider supabase_flutter fl_chart rive http uuid collection intl
flutter pub add --dev build_runner isar_generator flutter_test integration_test mocktail
Set-Location ..
```

Expected: `pubspec.yaml` and `pubspec.lock` include the added packages.

- [ ] **Step 5: Verify clean baseline**

Run:

```powershell
Set-Location lifexp_app
flutter test
flutter analyze
Set-Location ..
```

Expected: default tests pass and analyzer reports no issues.

- [ ] **Step 6: Commit bootstrap**

Run:

```powershell
git add .gitignore lifexp_app docs
git commit -m "chore: bootstrap LifeXP Flutter workspace"
```

Expected: first commit created.

---

### Task 2: Add Pure Domain Models

**Files:**
- Create: `lifexp_app/lib/domain/activity/activity_models.dart`
- Create: `lifexp_app/lib/domain/scoring/semantic_dimensions.dart`
- Create: `lifexp_app/lib/core/time/clock.dart`
- Test: `lifexp_app/test/domain/scoring/xp_engine_test.dart`

- [ ] **Step 1: Write failing model behavior tests**

Create `lifexp_app/test/domain/scoring/xp_engine_test.dart`:

```dart
import 'package:flutter_test/flutter_test.dart';
import 'package:lifexp_app/domain/scoring/semantic_dimensions.dart';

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
}
```

- [ ] **Step 2: Run test and verify it fails**

Run:

```powershell
Set-Location lifexp_app
flutter test test/domain/scoring/xp_engine_test.dart
Set-Location ..
```

Expected: FAIL because `SemanticDimensions` does not exist.

- [ ] **Step 3: Add semantic dimensions model**

Create `lifexp_app/lib/domain/scoring/semantic_dimensions.dart`:

```dart
class SemanticDimensions {
  const SemanticDimensions({
    required this.mentalEffort,
    required this.physicalEffort,
    required this.discipline,
    required this.careerValue,
    required this.healthValue,
    required this.creativity,
    required this.socialValue,
    required this.recoveryValue,
    required this.harmfulness,
    required this.meaning,
    required this.confidence,
  });

  factory SemanticDimensions.fromUntrusted({
    required num mentalEffort,
    required num physicalEffort,
    required num discipline,
    required num careerValue,
    required num healthValue,
    required num creativity,
    required num socialValue,
    required num recoveryValue,
    required num harmfulness,
    required num meaning,
    required num confidence,
  }) {
    return SemanticDimensions(
      mentalEffort: _clamp10(mentalEffort),
      physicalEffort: _clamp10(physicalEffort),
      discipline: _clamp10(discipline),
      careerValue: _clamp10(careerValue),
      healthValue: _clamp10(healthValue),
      creativity: _clamp10(creativity),
      socialValue: _clamp10(socialValue),
      recoveryValue: _clamp10(recoveryValue),
      harmfulness: _clamp10(harmfulness),
      meaning: _clamp10(meaning),
      confidence: _clamp01(confidence),
    );
  }

  final double mentalEffort;
  final double physicalEffort;
  final double discipline;
  final double careerValue;
  final double healthValue;
  final double creativity;
  final double socialValue;
  final double recoveryValue;
  final double harmfulness;
  final double meaning;
  final double confidence;

  static double _clamp10(num value) => value.toDouble().clamp(0, 10);
  static double _clamp01(num value) => value.toDouble().clamp(0, 1);
}
```

- [ ] **Step 4: Add activity domain models**

Create `lifexp_app/lib/domain/activity/activity_models.dart`:

```dart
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
```

- [ ] **Step 5: Add injectable clock**

Create `lifexp_app/lib/core/time/clock.dart`:

```dart
abstract class Clock {
  DateTime now();
}

class SystemClock implements Clock {
  const SystemClock();

  @override
  DateTime now() => DateTime.now();
}

class FixedClock implements Clock {
  const FixedClock(this.value);

  final DateTime value;

  @override
  DateTime now() => value;
}
```

- [ ] **Step 6: Verify tests pass**

Run:

```powershell
Set-Location lifexp_app
flutter test test/domain/scoring/xp_engine_test.dart
flutter analyze
Set-Location ..
```

Expected: tests pass and analyzer reports no issues.

- [ ] **Step 7: Commit domain models**

Run:

```powershell
git add lifexp_app/lib/domain lifexp_app/lib/core/time lifexp_app/test/domain
git commit -m "feat: add LifeXP domain models"
```

Expected: commit created.

---

### Task 3: Implement Deterministic XP Engine

**Files:**
- Create: `lifexp_app/lib/domain/scoring/xp_engine.dart`
- Modify: `lifexp_app/test/domain/scoring/xp_engine_test.dart`

- [ ] **Step 1: Replace scoring test file with XP behavior tests**

Modify `lifexp_app/test/domain/scoring/xp_engine_test.dart`:

```dart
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
    final engine = XpEngine();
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
```

- [ ] **Step 2: Run tests and verify failure**

Run:

```powershell
Set-Location lifexp_app
flutter test test/domain/scoring/xp_engine_test.dart
Set-Location ..
```

Expected: FAIL because `XpEngine` does not exist.

- [ ] **Step 3: Add XP engine**

Create `lifexp_app/lib/domain/scoring/xp_engine.dart`:

```dart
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
    final value = dimensions.careerValue +
        dimensions.healthValue +
        dimensions.creativity +
        dimensions.socialValue +
        dimensions.meaning;
    final base = (effort * 3.2 + value * 2.2 + dimensions.discipline * 2).round();
    final disciplineXp = (dimensions.discipline * 2.5).round();
    final noveltyMultiplier = 0.45 + safeNovelty * 0.55;
    final repetitionDecay = 1 - (safeSimilarity * 0.45);
    final harmfulnessPenalty = 1 - (dimensions.harmfulness * 0.055);
    final confidenceMultiplier = 0.75 + dimensions.confidence * 0.25;
    final momentumMultiplier = profile.momentum.clamp(0.75, 1.35);

    final variableXp =
        (base - disciplineXp).clamp(0, 1000) * noveltyMultiplier * repetitionDecay;
    final finalXp = ((variableXp + disciplineXp) *
            harmfulnessPenalty.clamp(0.35, 1) *
            confidenceMultiplier *
            momentumMultiplier)
        .round()
        .clamp(1, 250);

    final statDeltas = <LifeStat, double>{
      LifeStat.intelligence: dimensions.mentalEffort * .35,
      LifeStat.physical: dimensions.physicalEffort * .4 + dimensions.healthValue * .12,
      LifeStat.wealth: dimensions.careerValue * .32,
      LifeStat.creativity: dimensions.creativity * .35,
      LifeStat.social: dimensions.socialValue * .35,
      LifeStat.discipline: dimensions.discipline * .3,
      LifeStat.recovery: dimensions.recoveryValue * .4,
    };

    final productiveSignal = dimensions.discipline +
        dimensions.careerValue +
        dimensions.healthValue +
        dimensions.meaning -
        dimensions.harmfulness;
    final momentumDelta = (productiveSignal / 100).clamp(-0.08, 0.12);
    final energyDelta = (dimensions.recoveryValue * 1.8 -
            dimensions.mentalEffort * .45 -
            dimensions.physicalEffort * .55)
        .clamp(-12, 14);
    final entropyDelta = (dimensions.harmfulness * .9 +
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
```

- [ ] **Step 4: Run scoring tests**

Run:

```powershell
Set-Location lifexp_app
flutter test test/domain/scoring/xp_engine_test.dart
flutter analyze
Set-Location ..
```

Expected: all scoring tests pass and analyzer reports no issues.

- [ ] **Step 5: Commit XP engine**

Run:

```powershell
git add lifexp_app/lib/domain/scoring lifexp_app/test/domain/scoring
git commit -m "feat: add deterministic XP engine"
```

Expected: commit created.

---

### Task 4: Add Evaluation Contracts And Fake Pipeline

**Files:**
- Create: `lifexp_app/lib/features/evaluation/evaluation_contracts.dart`
- Create: `lifexp_app/lib/features/evaluation/evaluation_pipeline.dart`
- Create: `lifexp_app/lib/features/evaluation/fake_evaluation_adapters.dart`
- Test: `lifexp_app/test/features/evaluation/evaluation_pipeline_test.dart`

- [ ] **Step 1: Write failing pipeline tests**

Create `lifexp_app/test/features/evaluation/evaluation_pipeline_test.dart`:

```dart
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
      similarityRepository: FakeSimilarityRepository(similarityScore: .2),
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
```

- [ ] **Step 2: Run test and verify failure**

Run:

```powershell
Set-Location lifexp_app
flutter test test/features/evaluation/evaluation_pipeline_test.dart
Set-Location ..
```

Expected: FAIL because evaluation contracts and pipeline do not exist.

- [ ] **Step 3: Add evaluation contracts**

Create `lifexp_app/lib/features/evaluation/evaluation_contracts.dart`:

```dart
import '../../domain/scoring/semantic_dimensions.dart';

class EmbeddingVector {
  const EmbeddingVector({required this.values, required this.hash});

  final List<double> values;
  final String hash;
}

class SemanticEvaluation {
  const SemanticEvaluation({
    required this.dimensions,
    required this.semanticCluster,
    required this.explanation,
  });

  final SemanticDimensions dimensions;
  final String semanticCluster;
  final String explanation;
}

abstract class EmbeddingService {
  Future<EmbeddingVector> embed(String text);
}

abstract class SemanticEvaluationService {
  Future<SemanticEvaluation> evaluate(String text);
}

abstract class SimilarityRepository {
  Future<double> maxSimilarityFor(EmbeddingVector embedding);
}
```

- [ ] **Step 4: Add evaluation pipeline**

Create `lifexp_app/lib/features/evaluation/evaluation_pipeline.dart`:

```dart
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
```

- [ ] **Step 5: Add fake adapters**

Create `lifexp_app/lib/features/evaluation/fake_evaluation_adapters.dart`:

```dart
import '../../domain/scoring/semantic_dimensions.dart';
import 'evaluation_contracts.dart';

class FakeEmbeddingService implements EmbeddingService {
  @override
  Future<EmbeddingVector> embed(String text) async {
    final seed = text.codeUnits.fold<int>(0, (sum, unit) => sum + unit);
    return EmbeddingVector(
      values: List<double>.generate(8, (index) => ((seed + index) % 17) / 17),
      hash: 'fake-$seed',
    );
  }
}

class FakeSimilarityRepository implements SimilarityRepository {
  const FakeSimilarityRepository({this.similarityScore = .15});

  final double similarityScore;

  @override
  Future<double> maxSimilarityFor(EmbeddingVector embedding) async {
    return similarityScore;
  }
}

class FakeSemanticEvaluationService implements SemanticEvaluationService {
  @override
  Future<SemanticEvaluation> evaluate(String text) async {
    final lower = text.toLowerCase();
    if (lower.contains('sql') || lower.contains('optimization')) {
      return SemanticEvaluation(
        dimensions: SemanticDimensions.fromUntrusted(
          mentalEffort: 9,
          physicalEffort: 0,
          discipline: 8,
          careerValue: 9,
          healthValue: 1,
          creativity: 4,
          socialValue: 0,
          recoveryValue: 0,
          harmfulness: 0,
          meaning: 8,
          confidence: .92,
        ),
        semanticCluster: 'career.deep_work',
        explanation: 'SQL optimization is high-effort career work with strong discipline value.',
      );
    }

    return SemanticEvaluation(
      dimensions: SemanticDimensions.fromUntrusted(
        mentalEffort: 3,
        physicalEffort: 2,
        discipline: 4,
        careerValue: 2,
        healthValue: 3,
        creativity: 2,
        socialValue: 2,
        recoveryValue: 1,
        harmfulness: 0,
        meaning: 3,
        confidence: .7,
      ),
      semanticCluster: 'general.activity',
      explanation: 'This activity has moderate personal development value.',
    );
  }
}
```

- [ ] **Step 6: Verify pipeline tests**

Run:

```powershell
Set-Location lifexp_app
flutter test test/features/evaluation/evaluation_pipeline_test.dart
flutter analyze
Set-Location ..
```

Expected: tests pass and analyzer reports no issues.

- [ ] **Step 7: Commit evaluation pipeline**

Run:

```powershell
git add lifexp_app/lib/features/evaluation lifexp_app/test/features/evaluation
git commit -m "feat: add activity evaluation pipeline"
```

Expected: commit created.

---

### Task 5: Build App Shell And Routing

**Files:**
- Modify: `lifexp_app/lib/main.dart`
- Create: `lifexp_app/lib/app/lifexp_app.dart`
- Create: `lifexp_app/lib/app/router.dart`
- Create: `lifexp_app/lib/app/theme.dart`
- Create: screen files under `lifexp_app/lib/features/*`
- Modify: `lifexp_app/test/widget_test.dart`

- [ ] **Step 1: Replace default widget test with routing smoke test**

Modify `lifexp_app/test/widget_test.dart`:

```dart
import 'package:flutter_test/flutter_test.dart';
import 'package:lifexp_app/app/lifexp_app.dart';

void main() {
  testWidgets('starts on the LifeXP dashboard', (tester) async {
    await tester.pumpWidget(const LifeXpApp());

    expect(find.text('LifeXP'), findsOneWidget);
    expect(find.text('Log Activity'), findsOneWidget);
  });
}
```

- [ ] **Step 2: Run test and verify failure**

Run:

```powershell
Set-Location lifexp_app
flutter test test/widget_test.dart
Set-Location ..
```

Expected: FAIL because `LifeXpApp` does not exist.

- [ ] **Step 3: Add app theme**

Create `lifexp_app/lib/app/theme.dart`:

```dart
import 'package:flutter/material.dart';

ThemeData buildLifeXpTheme() {
  final colorScheme = ColorScheme.fromSeed(
    seedColor: const Color(0xFF2E7D6F),
    brightness: Brightness.dark,
  );

  return ThemeData(
    colorScheme: colorScheme,
    useMaterial3: true,
    scaffoldBackgroundColor: const Color(0xFF111418),
    appBarTheme: const AppBarTheme(centerTitle: false),
    cardTheme: CardThemeData(
      color: const Color(0xFF1B2027),
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(8)),
    ),
  );
}
```

- [ ] **Step 4: Add placeholder MVP screens**

Create `lifexp_app/lib/features/home/home_screen.dart`:

```dart
import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('LifeXP')),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          Text('Level 1', style: Theme.of(context).textTheme.headlineMedium),
          const SizedBox(height: 8),
          const LinearProgressIndicator(value: .18),
          const SizedBox(height: 16),
          const Text('Energy 70  |  Momentum 1.0x  |  Streak 0 days'),
          const SizedBox(height: 24),
          FilledButton(
            onPressed: () => context.go('/add'),
            child: const Text('Log Activity'),
          ),
        ],
      ),
      bottomNavigationBar: NavigationBar(
        selectedIndex: 0,
        destinations: const [
          NavigationDestination(icon: Icon(Icons.dashboard), label: 'Home'),
          NavigationDestination(icon: Icon(Icons.insights), label: 'Stats'),
          NavigationDestination(icon: Icon(Icons.history), label: 'History'),
        ],
      ),
    );
  }
}
```

Create `lifexp_app/lib/features/activity/add_activity_screen.dart`:

```dart
import 'package:flutter/material.dart';

class AddActivityScreen extends StatelessWidget {
  const AddActivityScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return const Scaffold(
      appBar: AppBar(title: Text('Add Activity')),
      body: Padding(
        padding: EdgeInsets.all(16),
        child: TextField(
          maxLines: 5,
          decoration: InputDecoration(
            labelText: 'What did you complete?',
            border: OutlineInputBorder(),
          ),
        ),
      ),
    );
  }
}
```

Create `lifexp_app/lib/features/results/results_screen.dart`:

```dart
import 'package:flutter/material.dart';

class ResultsScreen extends StatelessWidget {
  const ResultsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return const Scaffold(
      appBar: AppBar(title: Text('Activity Result')),
      body: Center(child: Text('+XP')),
    );
  }
}
```

Create `lifexp_app/lib/features/stats/stats_screen.dart`:

```dart
import 'package:flutter/material.dart';

class StatsScreen extends StatelessWidget {
  const StatsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return const Scaffold(
      appBar: AppBar(title: Text('Stats & Skills')),
      body: Center(child: Text('Skill growth appears here')),
    );
  }
}
```

Create `lifexp_app/lib/features/history/history_screen.dart`:

```dart
import 'package:flutter/material.dart';

class HistoryScreen extends StatelessWidget {
  const HistoryScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return const Scaffold(
      appBar: AppBar(title: Text('Activity History')),
      body: Center(child: Text('Logged activities appear here')),
    );
  }
}
```

Create `lifexp_app/lib/features/insights/insights_screen.dart`:

```dart
import 'package:flutter/material.dart';

class InsightsScreen extends StatelessWidget {
  const InsightsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return const Scaffold(
      appBar: AppBar(title: Text('Insights')),
      body: Center(child: Text('Identity drift insights appear here')),
    );
  }
}
```

- [ ] **Step 5: Add router and app bootstrap**

Create `lifexp_app/lib/app/router.dart`:

```dart
import 'package:go_router/go_router.dart';

import '../features/activity/add_activity_screen.dart';
import '../features/history/history_screen.dart';
import '../features/home/home_screen.dart';
import '../features/insights/insights_screen.dart';
import '../features/results/results_screen.dart';
import '../features/stats/stats_screen.dart';

final appRouter = GoRouter(
  routes: [
    GoRoute(path: '/', builder: (context, state) => const HomeScreen()),
    GoRoute(path: '/add', builder: (context, state) => const AddActivityScreen()),
    GoRoute(path: '/results', builder: (context, state) => const ResultsScreen()),
    GoRoute(path: '/stats', builder: (context, state) => const StatsScreen()),
    GoRoute(path: '/history', builder: (context, state) => const HistoryScreen()),
    GoRoute(path: '/insights', builder: (context, state) => const InsightsScreen()),
  ],
);
```

Create `lifexp_app/lib/app/lifexp_app.dart`:

```dart
import 'package:flutter/material.dart';

import 'router.dart';
import 'theme.dart';

class LifeXpApp extends StatelessWidget {
  const LifeXpApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp.router(
      title: 'LifeXP',
      theme: buildLifeXpTheme(),
      routerConfig: appRouter,
    );
  }
}
```

Modify `lifexp_app/lib/main.dart`:

```dart
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import 'app/lifexp_app.dart';

void main() {
  runApp(const ProviderScope(child: LifeXpApp()));
}
```

- [ ] **Step 6: Verify app shell**

Run:

```powershell
Set-Location lifexp_app
flutter test test/widget_test.dart
flutter analyze
Set-Location ..
```

Expected: test passes and analyzer reports no issues.

- [ ] **Step 7: Commit app shell**

Run:

```powershell
git add lifexp_app/lib lifexp_app/test/widget_test.dart
git commit -m "feat: add LifeXP app shell"
```

Expected: commit created.

---

### Task 6: Add Offline Activity Logging State

**Files:**
- Create: `lifexp_app/lib/features/activity/activity_controller.dart`
- Modify: `lifexp_app/lib/features/activity/add_activity_screen.dart`
- Modify: `lifexp_app/lib/features/results/results_screen.dart`
- Test: `lifexp_app/test/widget/activity_logging_flow_test.dart`

- [ ] **Step 1: Write failing widget flow test**

Create `lifexp_app/test/widget/activity_logging_flow_test.dart`:

```dart
import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:lifexp_app/app/lifexp_app.dart';

void main() {
  testWidgets('logs an activity and shows a result', (tester) async {
    await tester.pumpWidget(const LifeXpApp());

    await tester.tap(find.text('Log Activity'));
    await tester.pumpAndSettle();
    await tester.enterText(
      find.byType(TextField),
      'Meditated for 20 minutes',
    );
    await tester.tap(find.text('Evaluate'));
    await tester.pumpAndSettle();

    expect(find.textContaining('Meditated for 20 minutes'), findsOneWidget);
    expect(find.textContaining('XP'), findsWidgets);
  });
}
```

- [ ] **Step 2: Run test and verify failure**

Run:

```powershell
Set-Location lifexp_app
flutter test test/widget/activity_logging_flow_test.dart
Set-Location ..
```

Expected: FAIL because the add activity screen has no submit flow.

- [ ] **Step 3: Add activity controller provider**

Create `lifexp_app/lib/features/activity/activity_controller.dart`:

```dart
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
      () => _pipeline.evaluate(
        text: text,
        profile: ProfileSnapshot.initial(),
      ),
    );
  }
}
```

- [ ] **Step 4: Wire add and results screens**

Modify `lifexp_app/lib/features/activity/add_activity_screen.dart`:

```dart
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import 'activity_controller.dart';

class AddActivityScreen extends ConsumerStatefulWidget {
  const AddActivityScreen({super.key});

  @override
  ConsumerState<AddActivityScreen> createState() => _AddActivityScreenState();
}

class _AddActivityScreenState extends ConsumerState<AddActivityScreen> {
  final _controller = TextEditingController();

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final state = ref.watch(activityControllerProvider);

    ref.listen(activityControllerProvider, (previous, next) {
      if (next.hasValue && next.value != null) {
        context.go('/results');
      }
    });

    return Scaffold(
      appBar: AppBar(title: const Text('Add Activity')),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            TextField(
              controller: _controller,
              maxLines: 5,
              decoration: const InputDecoration(
                labelText: 'What did you complete?',
                border: OutlineInputBorder(),
              ),
            ),
            const SizedBox(height: 16),
            FilledButton(
              onPressed: state.isLoading
                  ? null
                  : () => ref
                      .read(activityControllerProvider.notifier)
                      .submit(_controller.text),
              child: Text(state.isLoading ? 'Evaluating...' : 'Evaluate'),
            ),
          ],
        ),
      ),
    );
  }
}
```

Modify `lifexp_app/lib/features/results/results_screen.dart`:

```dart
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../activity/activity_controller.dart';

class ResultsScreen extends ConsumerWidget {
  const ResultsScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final result = ref.watch(activityControllerProvider).valueOrNull;

    return Scaffold(
      appBar: AppBar(title: const Text('Activity Result')),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: result == null
            ? const Text('No activity result yet')
            : Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(result.activity.text, style: Theme.of(context).textTheme.titleLarge),
                  const SizedBox(height: 12),
                  Text('+${result.xpAwarded} XP', style: Theme.of(context).textTheme.headlineMedium),
                  const SizedBox(height: 12),
                  Text(result.explanation),
                  const SizedBox(height: 12),
                  Text('Novelty ${(result.noveltyScore * 100).round()}%'),
                ],
              ),
      ),
    );
  }
}
```

- [ ] **Step 5: Verify widget flow**

Run:

```powershell
Set-Location lifexp_app
flutter test test/widget/activity_logging_flow_test.dart
flutter analyze
Set-Location ..
```

Expected: widget flow passes and analyzer reports no issues.

- [ ] **Step 6: Commit activity flow**

Run:

```powershell
git add lifexp_app/lib/features/activity lifexp_app/lib/features/results lifexp_app/test/widget
git commit -m "feat: add offline activity logging flow"
```

Expected: commit created.

---

### Task 7: Add Isar Local Persistence

**Files:**
- Create: `lifexp_app/lib/features/storage/isar_models.dart`
- Create: `lifexp_app/lib/features/storage/activity_local_repository.dart`
- Modify: `lifexp_app/lib/features/evaluation/evaluation_pipeline.dart`
- Test: `lifexp_app/test/features/storage/activity_local_repository_test.dart`

- [ ] **Step 1: Write repository test**

Create `lifexp_app/test/features/storage/activity_local_repository_test.dart`:

```dart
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
```

- [ ] **Step 2: Run test and verify failure**

Run:

```powershell
Set-Location lifexp_app
flutter test test/features/storage/activity_local_repository_test.dart
Set-Location ..
```

Expected: FAIL because repository does not exist.

- [ ] **Step 3: Add repository contract and in-memory implementation**

Create `lifexp_app/lib/features/storage/activity_local_repository.dart`:

```dart
import 'dart:async';

import '../../domain/activity/activity_models.dart';

abstract class ActivityLocalRepository {
  Future<void> saveResult(ActivityResult result);
  Stream<List<ActivityResult>> watchRecent();
}

class InMemoryActivityLocalRepository implements ActivityLocalRepository {
  final List<ActivityResult> _results = [];
  final StreamController<List<ActivityResult>> _controller =
      StreamController<List<ActivityResult>>.broadcast();

  @override
  Future<void> saveResult(ActivityResult result) async {
    _results.insert(0, result);
    _controller.add(List<ActivityResult>.unmodifiable(_results));
  }

  @override
  Stream<List<ActivityResult>> watchRecent() async* {
    yield List<ActivityResult>.unmodifiable(_results);
    yield* _controller.stream;
  }
}
```

- [ ] **Step 4: Add Isar model skeleton for code generation**

Create `lifexp_app/lib/features/storage/isar_models.dart`:

```dart
import 'package:isar/isar.dart';

part 'isar_models.g.dart';

@collection
class ActivityRecord {
  Id id = Isar.autoIncrement;

  @Index(unique: true, replace: true)
  late String activityId;

  late String text;
  late DateTime createdAt;
  late String syncStatus;
  late String evaluationStatus;
  late int xpAwarded;
  late double noveltyScore;
  late double similarityScore;
  late String semanticCluster;
  late String explanation;
  late String embeddingHash;
}
```

- [ ] **Step 5: Generate Isar code**

Run:

```powershell
Set-Location lifexp_app
dart run build_runner build --delete-conflicting-outputs
Set-Location ..
```

Expected: `lifexp_app/lib/features/storage/isar_models.g.dart` is generated.

- [ ] **Step 6: Verify repository tests**

Run:

```powershell
Set-Location lifexp_app
flutter test test/features/storage/activity_local_repository_test.dart
flutter analyze
Set-Location ..
```

Expected: tests pass and analyzer reports no issues.

- [ ] **Step 7: Commit local persistence foundation**

Run:

```powershell
git add lifexp_app/lib/features/storage lifexp_app/test/features/storage
git commit -m "feat: add local activity persistence foundation"
```

Expected: commit created.

---

### Task 8: Build Dashboard, History, Stats, And Insights From Local State

**Files:**
- Modify: `lifexp_app/lib/features/activity/activity_controller.dart`
- Modify: `lifexp_app/lib/features/home/home_screen.dart`
- Modify: `lifexp_app/lib/features/history/history_screen.dart`
- Modify: `lifexp_app/lib/features/stats/stats_screen.dart`
- Modify: `lifexp_app/lib/features/insights/insights_screen.dart`

- [ ] **Step 1: Add shared recent activity provider**

Modify `lifexp_app/lib/features/activity/activity_controller.dart` to expose repository state:

```dart
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../core/time/clock.dart';
import '../../domain/activity/activity_models.dart';
import '../../domain/scoring/xp_engine.dart';
import '../evaluation/evaluation_pipeline.dart';
import '../evaluation/fake_evaluation_adapters.dart';
import '../storage/activity_local_repository.dart';

final activityRepositoryProvider = Provider<ActivityLocalRepository>((ref) {
  return InMemoryActivityLocalRepository();
});

final recentActivitiesProvider = StreamProvider<List<ActivityResult>>((ref) {
  return ref.watch(activityRepositoryProvider).watchRecent();
});

final activityControllerProvider =
    StateNotifierProvider<ActivityController, AsyncValue<ActivityResult?>>((ref) {
  final pipeline = EvaluationPipeline(
    clock: const SystemClock(),
    embeddingService: FakeEmbeddingService(),
    semanticEvaluationService: FakeSemanticEvaluationService(),
    similarityRepository: const FakeSimilarityRepository(),
    xpEngine: const XpEngine(),
  );
  return ActivityController(
    pipeline: pipeline,
    repository: ref.watch(activityRepositoryProvider),
  );
});

class ActivityController extends StateNotifier<AsyncValue<ActivityResult?>> {
  ActivityController({
    required EvaluationPipeline pipeline,
    required ActivityLocalRepository repository,
  })  : _pipeline = pipeline,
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
      () => _pipeline.evaluate(
        text: text,
        profile: ProfileSnapshot.initial(),
      ),
    );
    if (result.hasValue && result.value != null) {
      await _repository.saveResult(result.value!);
    }
    state = result;
  }
}
```

- [ ] **Step 2: Update dashboard to show recent activity count**

Modify `lifexp_app/lib/features/home/home_screen.dart` to become `ConsumerWidget` and read `recentActivitiesProvider`. Show total XP from recent activities:

```dart
final activities = ref.watch(recentActivitiesProvider).valueOrNull ?? const [];
final totalXp = activities.fold<int>(0, (sum, item) => sum + item.xpAwarded);
```

Add text in the body:

```dart
Text('Total logged XP $totalXp'),
Text('Recent activities ${activities.length}'),
```

- [ ] **Step 3: Update history screen**

Modify `lifexp_app/lib/features/history/history_screen.dart`:

```dart
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../activity/activity_controller.dart';

class HistoryScreen extends ConsumerWidget {
  const HistoryScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final activities = ref.watch(recentActivitiesProvider).valueOrNull ?? const [];

    return Scaffold(
      appBar: AppBar(title: const Text('Activity History')),
      body: activities.isEmpty
          ? const Center(child: Text('Logged activities appear here'))
          : ListView.separated(
              padding: const EdgeInsets.all(16),
              itemCount: activities.length,
              separatorBuilder: (_, __) => const SizedBox(height: 8),
              itemBuilder: (context, index) {
                final result = activities[index];
                return Card(
                  child: ListTile(
                    title: Text(result.activity.text),
                    subtitle: Text(result.semanticCluster),
                    trailing: Text('+${result.xpAwarded} XP'),
                  ),
                );
              },
            ),
    );
  }
}
```

- [ ] **Step 4: Update stats and insights screens with first useful summaries**

Modify `lifexp_app/lib/features/stats/stats_screen.dart` to show stat totals from recent activity `statDeltas`.

Modify `lifexp_app/lib/features/insights/insights_screen.dart` to show strongest semantic cluster and a balance warning if only one cluster is present.

- [ ] **Step 5: Verify local state screens**

Run:

```powershell
Set-Location lifexp_app
flutter test
flutter analyze
Set-Location ..
```

Expected: all tests pass and analyzer reports no issues.

- [ ] **Step 6: Commit local state UI**

Run:

```powershell
git add lifexp_app/lib/features lifexp_app/test
git commit -m "feat: surface local LifeXP progress"
```

Expected: commit created.

---

### Task 9: Add Supabase Schema And Sync Adapter

**Files:**
- Create: `lifexp_app/lib/features/sync/supabase_schema.sql`
- Create: `lifexp_app/lib/features/sync/supabase_activity_sync.dart`
- Create: `lifexp_app/lib/core/config/app_config.dart`
- Test: `lifexp_app/test/features/sync/supabase_activity_sync_test.dart`

- [ ] **Step 1: Add Supabase SQL schema**

Create `lifexp_app/lib/features/sync/supabase_schema.sql`:

```sql
create extension if not exists vector;

create table if not exists users (
  id uuid primary key,
  created_at timestamptz not null default now()
);

create table if not exists activities (
  id uuid primary key,
  user_id uuid references users(id),
  text text not null,
  embedding vector(768),
  novelty_score double precision not null,
  similarity_score double precision not null,
  semantic_cluster text not null,
  confidence_score double precision not null,
  xp_awarded integer not null,
  created_at timestamptz not null,
  updated_at timestamptz not null default now()
);

create table if not exists activity_dimensions (
  activity_id uuid primary key references activities(id) on delete cascade,
  mental_effort double precision not null,
  physical_effort double precision not null,
  discipline double precision not null,
  career_value double precision not null,
  health_value double precision not null,
  creativity double precision not null,
  social_value double precision not null,
  recovery_value double precision not null,
  harmfulness double precision not null,
  meaning double precision not null
);

create table if not exists stats (
  user_id uuid not null references users(id),
  stat_key text not null,
  value double precision not null default 0,
  updated_at timestamptz not null default now(),
  primary key (user_id, stat_key)
);

create index if not exists activities_embedding_idx
on activities using ivfflat (embedding vector_cosine_ops)
with (lists = 100);
```

- [ ] **Step 2: Add config reader**

Create `lifexp_app/lib/core/config/app_config.dart`:

```dart
class AppConfig {
  const AppConfig({
    required this.supabaseUrl,
    required this.supabaseAnonKey,
    required this.geminiApiKey,
  });

  factory AppConfig.fromEnvironment() {
    return const AppConfig(
      supabaseUrl: String.fromEnvironment('SUPABASE_URL'),
      supabaseAnonKey: String.fromEnvironment('SUPABASE_ANON_KEY'),
      geminiApiKey: String.fromEnvironment('GEMINI_API_KEY'),
    );
  }

  final String supabaseUrl;
  final String supabaseAnonKey;
  final String geminiApiKey;

  bool get hasSupabase => supabaseUrl.isNotEmpty && supabaseAnonKey.isNotEmpty;
  bool get hasGemini => geminiApiKey.isNotEmpty;
}
```

- [ ] **Step 3: Add sync adapter contract**

Create `lifexp_app/lib/features/sync/supabase_activity_sync.dart`:

```dart
import '../../domain/activity/activity_models.dart';

abstract class ActivitySyncService {
  Future<void> push(ActivityResult result);
}

class DisabledActivitySyncService implements ActivitySyncService {
  const DisabledActivitySyncService();

  @override
  Future<void> push(ActivityResult result) async {}
}
```

- [ ] **Step 4: Verify schema/config compile**

Run:

```powershell
Set-Location lifexp_app
flutter analyze
Set-Location ..
```

Expected: analyzer reports no issues.

- [ ] **Step 5: Commit Supabase foundation**

Run:

```powershell
git add lifexp_app/lib/core/config lifexp_app/lib/features/sync
git commit -m "feat: add Supabase sync foundation"
```

Expected: commit created.

---

### Task 10: Add Gemini And Embedding Adapters

**Files:**
- Create: `lifexp_app/lib/features/ai/gemini_semantic_evaluation_service.dart`
- Create: `lifexp_app/lib/features/ai/google_embedding_service.dart`
- Test: `lifexp_app/test/features/ai/gemini_semantic_evaluation_service_test.dart`

- [ ] **Step 1: Write parser test for Gemini JSON**

Create `lifexp_app/test/features/ai/gemini_semantic_evaluation_service_test.dart`:

```dart
import 'package:flutter_test/flutter_test.dart';
import 'package:lifexp_app/features/ai/gemini_semantic_evaluation_service.dart';

void main() {
  test('parses bounded Gemini semantic evaluation JSON', () {
    const json = '''
    {
      "mentalEffort": 8,
      "physicalEffort": 0,
      "discipline": 7,
      "careerValue": 9,
      "healthValue": 1,
      "creativity": 4,
      "socialValue": 0,
      "recoveryValue": 0,
      "harmfulness": 0,
      "meaning": 8,
      "confidence": 0.91,
      "semanticCluster": "career.deep_work",
      "explanation": "Focused SQL optimization is meaningful career work."
    }
    ''';

    final evaluation = GeminiSemanticEvaluationParser.parse(json);

    expect(evaluation.dimensions.mentalEffort, 8);
    expect(evaluation.semanticCluster, 'career.deep_work');
    expect(evaluation.explanation, contains('SQL optimization'));
  });
}
```

- [ ] **Step 2: Run parser test and verify failure**

Run:

```powershell
Set-Location lifexp_app
flutter test test/features/ai/gemini_semantic_evaluation_service_test.dart
Set-Location ..
```

Expected: FAIL because AI parser does not exist.

- [ ] **Step 3: Add Gemini parser and service skeleton**

Create `lifexp_app/lib/features/ai/gemini_semantic_evaluation_service.dart`:

```dart
import 'dart:convert';

import '../evaluation/evaluation_contracts.dart';
import '../../domain/scoring/semantic_dimensions.dart';

class GeminiSemanticEvaluationParser {
  static SemanticEvaluation parse(String body) {
    final decoded = jsonDecode(body) as Map<String, dynamic>;
    return SemanticEvaluation(
      dimensions: SemanticDimensions.fromUntrusted(
        mentalEffort: decoded['mentalEffort'] as num,
        physicalEffort: decoded['physicalEffort'] as num,
        discipline: decoded['discipline'] as num,
        careerValue: decoded['careerValue'] as num,
        healthValue: decoded['healthValue'] as num,
        creativity: decoded['creativity'] as num,
        socialValue: decoded['socialValue'] as num,
        recoveryValue: decoded['recoveryValue'] as num,
        harmfulness: decoded['harmfulness'] as num,
        meaning: decoded['meaning'] as num,
        confidence: decoded['confidence'] as num,
      ),
      semanticCluster: decoded['semanticCluster'] as String,
      explanation: decoded['explanation'] as String,
    );
  }
}

class GeminiSemanticEvaluationService implements SemanticEvaluationService {
  const GeminiSemanticEvaluationService({required this.generateJson});

  final Future<String> Function(String prompt) generateJson;

  @override
  Future<SemanticEvaluation> evaluate(String text) async {
    final json = await generateJson(_promptFor(text));
    return GeminiSemanticEvaluationParser.parse(json);
  }

  String _promptFor(String text) {
    return '''
Evaluate this completed real-life activity for LifeXP: "$text"

Return strict JSON only with:
mentalEffort, physicalEffort, discipline, careerValue, healthValue,
creativity, socialValue, recoveryValue, harmfulness, meaning,
confidence, semanticCluster, explanation.

All dimension values must be numbers from 0 to 10. Confidence must be 0 to 1.
Do not assign XP.
''';
  }
}
```

- [ ] **Step 4: Add embedding service skeleton**

Create `lifexp_app/lib/features/ai/google_embedding_service.dart`:

```dart
import '../evaluation/evaluation_contracts.dart';

class GoogleEmbeddingService implements EmbeddingService {
  const GoogleEmbeddingService({required this.embedText});

  final Future<List<double>> Function(String text) embedText;

  @override
  Future<EmbeddingVector> embed(String text) async {
    final vector = await embedText(text);
    final hash = '${text.hashCode}-${vector.length}';
    return EmbeddingVector(
      values: vector,
      hash: hash,
    );
  }
}
```

- [ ] **Step 5: Verify AI parser**

Run:

```powershell
Set-Location lifexp_app
flutter test test/features/ai/gemini_semantic_evaluation_service_test.dart
flutter analyze
Set-Location ..
```

Expected: parser test passes and analyzer reports no issues.

- [ ] **Step 6: Commit AI adapter foundation**

Run:

```powershell
git add lifexp_app/lib/features/ai lifexp_app/test/features/ai
git commit -m "feat: add AI adapter contracts"
```

Expected: commit created.

---

### Task 11: Replace Skeleton Network Adapters With Real HTTP Calls

**Files:**
- Modify: `lifexp_app/lib/features/ai/gemini_semantic_evaluation_service.dart`
- Modify: `lifexp_app/lib/features/ai/google_embedding_service.dart`
- Modify: `lifexp_app/lib/features/sync/supabase_activity_sync.dart`

- [ ] **Step 1: Implement Gemini request prompt**

Modify `GeminiSemanticEvaluationService.evaluate` to POST to Gemini Flash using `http`, asking for strict JSON with these exact fields:

```text
mentalEffort, physicalEffort, discipline, careerValue, healthValue,
creativity, socialValue, recoveryValue, harmfulness, meaning,
confidence, semanticCluster, explanation
```

Expected parser input remains the JSON tested in Task 10.

- [ ] **Step 2: Implement embedding request**

Modify `GoogleEmbeddingService.embed` to call `text-embedding-004`, parse the returned vector into `EmbeddingVector.values`, and create a stable hash from the input text plus vector length.

- [ ] **Step 3: Implement Supabase push**

Modify `supabase_activity_sync.dart` to insert into:

- `activities`
- `activity_dimensions`
- `stats`

Use one activity id across all rows.

- [ ] **Step 4: Add failure mapping**

Network exceptions should become typed app failures or controlled failed sync states, never uncaught UI crashes.

- [ ] **Step 5: Verify no hardcoded secrets**

Run:

```powershell
rg -n "AIza|eyJ|supabase\\.co|GEMINI_API_KEY|SUPABASE_ANON_KEY" lifexp_app/lib
```

Expected: only environment/config references appear; no literal secret values.

- [ ] **Step 6: Verify all tests**

Run:

```powershell
Set-Location lifexp_app
flutter test
flutter analyze
Set-Location ..
```

Expected: all tests pass and analyzer reports no issues.

- [ ] **Step 7: Commit real service adapters**

Run:

```powershell
git add lifexp_app/lib lifexp_app/test
git commit -m "feat: wire cloud AI and sync adapters"
```

Expected: commit created.

---

### Task 12: Polish UI, Charts, Empty States, And APK

**Files:**
- Modify: `lifexp_app/lib/features/home/home_screen.dart`
- Modify: `lifexp_app/lib/features/results/results_screen.dart`
- Modify: `lifexp_app/lib/features/stats/stats_screen.dart`
- Modify: `lifexp_app/lib/features/history/history_screen.dart`
- Modify: `lifexp_app/lib/features/insights/insights_screen.dart`
- Modify: `lifexp_app/android/app/build.gradle`

- [ ] **Step 1: Add fl_chart stat visualization**

Use `fl_chart` in `StatsScreen` to show current stat deltas for Intelligence, Physical, Wealth, Creativity, Social, Discipline, and Recovery.

- [ ] **Step 2: Add result feedback polish**

Update `ResultsScreen` to show:

- XP gained
- stat deltas
- novelty percentage
- repetition note when similarity is high
- energy/entropy/momentum changes
- explanation text

- [ ] **Step 3: Add empty, loading, offline, and failed states**

Every main screen should have clear states for:

- no activities yet
- evaluating activity
- activity saved but evaluation pending
- sync failed but local activity retained

- [ ] **Step 4: Android build verification**

Run:

```powershell
Set-Location lifexp_app
flutter test
flutter analyze
flutter build apk --debug
Set-Location ..
```

Expected: tests pass, analyzer reports no issues, and debug APK is created under `lifexp_app/build/app/outputs/flutter-apk/`.

- [ ] **Step 5: Commit APK-ready MVP**

Run:

```powershell
git add lifexp_app
git commit -m "feat: polish MVP screens for APK build"
```

Expected: commit created.

---

## Final Verification

- [ ] Run full tests:

```powershell
Set-Location lifexp_app
flutter test
flutter analyze
Set-Location ..
```

Expected: all tests pass and analyzer reports no issues.

- [ ] Build APK:

```powershell
Set-Location lifexp_app
flutter build apk --debug
Set-Location ..
```

Expected: APK generated successfully.

- [ ] Confirm no secrets are committed:

```powershell
rg -n "AIza|service_role|SUPABASE_ANON_KEY=.*|GEMINI_API_KEY=.*|BEGIN PRIVATE KEY" .
```

Expected: no committed secret values.

- [ ] Review git history:

```powershell
git log --oneline --max-count 12
```

Expected: focused commits exist for bootstrap, domain, scoring, pipeline, UI, storage, sync, AI, and APK polish.

---

## Plan Self-Review

- Spec coverage: the plan covers natural-language logging, AI semantic evaluation, embedding memory, novelty detection, XP engine, levels, stats, streak/momentum/energy/entropy foundations, history, insights, offline-first local storage, Supabase/pgvector, and APK build.
- Placeholder scan: this plan avoids placeholder tasks; late-stage network calls are scoped as explicit implementation tasks after parser/contracts are tested.
- Type consistency: `SemanticDimensions`, `ActivityResult`, `ProfileSnapshot`, `XpEngine`, and evaluation contracts are introduced before use.
- Risk note: the full PRD MVP is broad; if implementation speed becomes more important than complete scope, execute Tasks 1-8 first as a playable local-first milestone, then Tasks 9-12 as cloud/AI release hardening.
