import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:lifexp_app/core/config/app_config.dart';
import 'package:lifexp_app/features/evaluation/evaluation_providers.dart';
import 'package:lifexp_app/features/sync/supabase_activity_sync.dart';
import 'package:lifexp_app/features/sync/sync_providers.dart';

void main() {
  test('uses disabled sync when Supabase config is missing', () {
    final container = ProviderContainer(
      overrides: [
        appConfigProvider.overrideWithValue(
          const AppConfig(
            supabaseUrl: '',
            supabaseAnonKey: '',
            geminiApiKey: '',
          ),
        ),
      ],
    );
    addTearDown(container.dispose);

    expect(container.read(activitySyncServiceProvider), isA<DisabledActivitySyncService>());
  });

  test('uses Supabase sync when Supabase config is present', () {
    final container = ProviderContainer(
      overrides: [
        appConfigProvider.overrideWithValue(
          const AppConfig(
            supabaseUrl: 'https://example.supabase.co',
            supabaseAnonKey: 'anon-key',
            geminiApiKey: '',
          ),
        ),
      ],
    );
    addTearDown(container.dispose);

    expect(container.read(activitySyncServiceProvider), isA<SupabaseActivitySyncService>());
  });
}
