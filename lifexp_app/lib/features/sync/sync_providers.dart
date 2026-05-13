import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:supabase_flutter/supabase_flutter.dart';

import '../evaluation/evaluation_providers.dart';
import 'supabase_activity_sync.dart';

final supabaseClientProvider = Provider<SupabaseClient?>((ref) {
  final config = ref.watch(appConfigProvider);
  if (!config.hasSupabase) {
    return null;
  }
  return SupabaseClient(config.supabaseUrl, config.supabaseAnonKey);
});

final activitySyncServiceProvider = Provider<ActivitySyncService>((ref) {
  final client = ref.watch(supabaseClientProvider);
  if (client == null) {
    return const DisabledActivitySyncService();
  }

  return SupabaseActivitySyncService(
    client: client,
    userId: '00000000-0000-0000-0000-000000000001',
  );
});
