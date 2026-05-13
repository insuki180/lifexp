import '../../domain/activity/activity_models.dart';
import 'package:supabase_flutter/supabase_flutter.dart';

abstract class ActivitySyncService {
  Future<void> push(ActivityResult result);
}

class DisabledActivitySyncService implements ActivitySyncService {
  const DisabledActivitySyncService();

  @override
  Future<void> push(ActivityResult result) async {}
}

class SupabaseActivitySyncService implements ActivitySyncService {
  const SupabaseActivitySyncService({
    required this.client,
    required this.userId,
  });

  final SupabaseClient client;
  final String userId;

  @override
  Future<void> push(ActivityResult result) async {
    await client.from('activities').upsert({
      'id': result.activity.id,
      'user_id': userId,
      'text': result.activity.text,
      'embedding': null,
      'novelty_score': result.noveltyScore,
      'similarity_score': result.similarityScore,
      'semantic_cluster': result.semanticCluster,
      'confidence_score': result.dimensions.confidence,
      'xp_awarded': result.xpAwarded,
      'created_at': result.activity.createdAt.toIso8601String(),
    });

    await client.from('activity_dimensions').upsert({
      'activity_id': result.activity.id,
      'mental_effort': result.dimensions.mentalEffort,
      'physical_effort': result.dimensions.physicalEffort,
      'discipline': result.dimensions.discipline,
      'career_value': result.dimensions.careerValue,
      'health_value': result.dimensions.healthValue,
      'creativity': result.dimensions.creativity,
      'social_value': result.dimensions.socialValue,
      'recovery_value': result.dimensions.recoveryValue,
      'harmfulness': result.dimensions.harmfulness,
      'meaning': result.dimensions.meaning,
    });

    for (final entry in result.statDeltas.entries) {
      await client.from('stats').upsert({
        'user_id': userId,
        'stat_key': entry.key.name,
        'value': entry.value,
        'updated_at': DateTime.now().toUtc().toIso8601String(),
      });
    }
  }
}
