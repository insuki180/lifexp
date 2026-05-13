# LifeXP MVP Design

**Source PRD:** `LifeXP_Final_PRD.docx`

**Approved direction:** Full PRD vertical slice, implemented inside `lifexp_app`.

**Goal:** Build the LifeXP MVP as an offline-first Flutter mobile app that turns natural-language activity logs into believable RPG-style XP, stats, streaks, momentum, and behavioral insights using semantic AI evaluation plus embedding memory.

## Product Shape

LifeXP is not a to-do app. The first version should make completed real-world activities feel meaningfully understood. The core experience is:

1. User opens the app and sees their current level, XP, energy, momentum, streak, top stats, and recent activity.
2. User logs a completed activity in natural language.
3. The app evaluates the activity through local history, embeddings, AI semantic dimensions, validation constraints, and the XP engine.
4. User sees immediate feedback: XP gained, stat changes, novelty/repetition effect, momentum impact, and a short explanation.
5. Activity is available in history and contributes to longer-term stats, skill trees, and insights.

The MVP should feel fair before it feels flashy. Rive animations and polished charts matter, but believable scoring is the product's spine.

## Architecture

The app lives in `lifexp_app` and uses Flutter with Riverpod for state management. The local-first layer uses Isar to store activities, evaluation results, embeddings metadata, stats, sync state, and cached profile progress. Supabase provides cloud persistence, authentication-ready user storage, PostgreSQL tables, and pgvector similarity search.

The AI pipeline is adapter-based:

- `EmbeddingService` generates embeddings with `text-embedding-004`.
- `SimilarityRepository` searches local cached embeddings first and Supabase pgvector when online.
- `SemanticEvaluationService` asks Gemini Flash for bounded semantic dimensions, not XP.
- `ConstraintValidator` normalizes and clamps AI output.
- `XpEngine` deterministically computes XP, stat growth, novelty adjustment, repetition decay, energy, entropy, momentum, level progress, and streak effects.

AI never directly assigns XP. This keeps scoring explainable, testable, and resistant to hallucinated or inconsistent model output.

## Component Boundaries

### Flutter App Shell

Responsible for app startup, routing, themes, and top-level providers. It should expose the core screens from the PRD:

- Home Dashboard
- Add Activity
- Results Animation
- Stats & Skill Trees
- Activity History
- Insights & Identity Drift

### Activity Logging Feature

Responsible for collecting natural-language completed activities and submitting them to the evaluation pipeline. It should optimize for fast logging: one primary input, one submit action, minimal required metadata.

### Evaluation Pipeline

Responsible for turning a raw activity into a scored activity result. It coordinates embedding generation, similarity lookup, semantic evaluation, validation, XP computation, persistence, and sync queueing.

The pipeline should return a single `ActivityResult` object containing:

- original activity text
- semantic dimensions
- embedding id/hash
- similarity score
- novelty score
- semantic cluster
- confidence score
- XP awarded
- stat deltas
- streak and momentum changes
- energy and entropy changes
- user-facing explanation

### Scoring Core

Responsible for deterministic gameplay math. It must be pure Dart with no Flutter, network, Supabase, Gemini, or Isar dependency so it can be unit-tested heavily.

Inputs:

- validated semantic dimensions
- novelty score
- similarity score
- current stat/profile snapshot
- recent activity history summary

Outputs:

- base XP
- final XP
- stat deltas
- level progress
- momentum multiplier
- repetition decay
- energy delta
- entropy delta
- streak update

### Local Persistence

Responsible for offline-first reads/writes through Isar collections. Local writes should happen even when network services are unavailable. Failed AI/cloud work should become retryable sync/evaluation jobs instead of blocking the user from using the app.

### Supabase Backend

Responsible for durable cloud storage and vector search. MVP database tables:

- `users`
- `activities`
- `activity_dimensions`
- `stats`

The `activities` table stores task text, embedding vector, novelty score, similarity score, semantic cluster, confidence score, XP, timestamp, sync metadata, and links to dimension records.

### Sync Layer

Responsible for pushing local activities to Supabase and reconciling remote records back into Isar. MVP sync should be simple and robust:

- local record is the immediate source of truth after logging
- records carry a sync status: `pending`, `synced`, or `failed`
- failed syncs are retried later
- destructive conflict resolution is out of scope for MVP

## Data Flow

```mermaid
flowchart TD
    A["User types completed activity"] --> B["Create local draft activity"]
    B --> C["Generate embedding"]
    C --> D["Similarity search: local then pgvector"]
    D --> E["Novelty detection"]
    E --> F["Gemini Flash semantic evaluation"]
    F --> G["Constraint validation and normalization"]
    G --> H["Deterministic XP engine"]
    H --> I["Persist result in Isar"]
    I --> J["Queue Supabase sync"]
    H --> K["Show results animation and explanation"]
    J --> L["Supabase activities + dimensions + stats"]
```

If the network or AI call fails, the app stores the raw activity locally and marks the result as needing evaluation. The UI should acknowledge the log and show a pending state, not lose the activity.

## Semantic Dimensions

Gemini Flash should return bounded numeric dimensions for:

- mental effort
- physical effort
- discipline
- career value
- health value
- creativity
- social value
- recovery value
- harmfulness
- meaning

The validator clamps each dimension to a known range, rejects malformed responses, checks confidence, and applies fallback defaults when necessary. Harmfulness can reduce XP but should not punish harshly; the PRD explicitly warns against harsh punishment and burnout loops.

## Anti-Farming and Novelty

Embedding similarity detects repeated or paraphrased activities. Repetition decay lowers novelty XP while preserving discipline XP. For example, "Drank water", "Hydrated myself", and "Finished 1 litre water" should cluster together.

Novelty should not be binary. The XP engine should use a continuous novelty score so repeated healthy behavior still matters, just less than new or higher-impact work.

## Gameplay Systems

### XP and Levels

XP is calculated from validated dimensions, novelty, discipline, meaning, usefulness, momentum, repetition decay, and harmfulness. Level thresholds should be deterministic and local.

### Stats and Skill Trees

Stats should map from semantic dimensions into broad RPG categories such as:

- Intelligence
- Physical
- Wealth
- Creativity
- Social
- Discipline
- Recovery

Skill tree leaves can start simple and cluster from semantic labels, such as SQL, Python, AI, strength, endurance, freelancing, and business.

### Streaks

Streaks reward consistent meaningful logging. The MVP should count productive days, but avoid encouraging burnout by allowing recovery activities to preserve healthy streaks.

### Momentum

Productive task chains increase multipliers. Momentum should decay gently over time and reset or reduce after fragmented/harmful activity patterns.

### Energy

Activities consume or restore energy. Deep work and exercise may consume energy while recovery activities restore it.

### Entropy

Entropy measures chaos and fragmented focus. Low-value scattered activity should increase entropy; meaningful focused sequences should reduce it.

## UI Design

The app should feel like a personal RPG dashboard, not a project-management tool. The first release needs usable screens before expensive animation polish.

Home Dashboard:

- level and XP progress
- current energy, entropy, momentum, and streak
- top stat changes
- recent activity feed
- primary add activity action

Add Activity:

- large natural-language input
- quick submit
- optional recent examples
- offline/pending status when services are unavailable

Results Animation:

- XP gained
- stat deltas
- novelty/repetition note
- short fair-scoring explanation
- continue action back to dashboard/history

Stats & Skill Trees:

- stat radar/bar chart with `fl_chart`
- skill cluster list or simple tree
- recent growth highlights

Activity History:

- chronological activity list
- filters by stat, cluster, date, and sync/evaluation status
- detail view showing dimensions, XP, novelty, and explanation

Insights & Identity Drift:

- trend summaries from activity history
- strongest growth areas
- repeated patterns
- balance warnings when one area dominates

## Error Handling

- AI timeout: save activity locally and mark evaluation pending.
- malformed AI response: use fallback semantic dimensions and flag low confidence.
- embedding failure: save activity and retry embedding later.
- Supabase offline: keep local writes and retry sync.
- vector search unavailable: use local recent-history similarity fallback.
- duplicate rapid submit: prevent double logging with a short idempotency window.

## Security and Configuration

API keys and Supabase credentials must not be hardcoded in source. The plan should include environment configuration for development and a secure strategy for release builds. Any direct model calls from the app should be treated as MVP-only if needed; the preferred production shape is to proxy sensitive AI calls through controlled backend functions.

## Testing Strategy

The scoring core gets the heaviest test coverage. Required test areas:

- XP grows with effort/value/meaning.
- repeated similar activity receives novelty decay.
- discipline XP survives repetition decay.
- harmfulness reduces reward without harsh punishment.
- recovery activities can restore energy and preserve healthy streaks.
- malformed AI responses are clamped or rejected safely.
- offline logging persists activities locally.
- failed sync does not lose local activity.

Flutter widget tests should cover the main logging flow and result display. Integration tests should cover the local evaluation path with fake AI/embedding adapters. Supabase and Gemini should be wrapped behind interfaces so tests can use deterministic fakes.

## Development Order

1. Create `lifexp_app` Flutter project and baseline dependencies.
2. Build pure Dart domain models and scoring engine tests.
3. Implement Isar local persistence and offline activity logging.
4. Build app shell and navigation.
5. Build Home, Add Activity, Results, Stats, History, and Insights screens.
6. Add fake AI/embedding adapters for local end-to-end flow.
7. Add Supabase schema and sync layer.
8. Add embedding generation and pgvector similarity search.
9. Add Gemini Flash semantic evaluation and validation.
10. Polish charts, Rive-ready animation hooks, empty states, and error states.
11. Run test suite, Android build, and APK release flow.

## Out of Scope for MVP

- Multiplayer
- AI agents
- Blockchain features
- Complex quests
- Desktop app
- Full local LLM
- Advanced conflict resolution
- Payment/subscription flows

## Open Assumptions

- App folder name is `lifexp_app`.
- The first implementation can create a new Flutter project in that folder.
- Supabase project credentials will be provided later through environment configuration.
- Gemini and embedding API keys will be configured later and should not be committed.
- Authentication can remain schema-ready but does not need a full sign-in product flow unless required for Supabase user separation.

## Spec Self-Review

- Placeholder scan: no placeholder markers remain.
- Internal consistency: AI produces semantic dimensions only; XP remains deterministic in the scoring core.
- Scope check: this is a large but coherent MVP vertical slice matching the PRD roadmap.
- Ambiguity check: network/AI failure behavior is explicit; local-first persistence remains the immediate source of truth.
