import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:lifexp_app/core/config/app_config.dart';
import 'package:lifexp_app/features/ai/gemini_semantic_evaluation_service.dart';
import 'package:lifexp_app/features/ai/google_embedding_service.dart';
import 'package:lifexp_app/features/evaluation/evaluation_providers.dart';
import 'package:lifexp_app/features/evaluation/fake_evaluation_adapters.dart';

void main() {
  test('uses fake evaluation adapters when Gemini config is missing', () {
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

    expect(container.read(embeddingServiceProvider), isA<FakeEmbeddingService>());
    expect(
      container.read(semanticEvaluationServiceProvider),
      isA<FakeSemanticEvaluationService>(),
    );
  });

  test('uses Gemini-backed adapters when Gemini config is present', () {
    final container = ProviderContainer(
      overrides: [
        appConfigProvider.overrideWithValue(
          const AppConfig(
            supabaseUrl: '',
            supabaseAnonKey: '',
            geminiApiKey: 'test-key',
          ),
        ),
      ],
    );
    addTearDown(container.dispose);

    expect(container.read(embeddingServiceProvider), isA<GoogleEmbeddingService>());
    expect(
      container.read(semanticEvaluationServiceProvider),
      isA<GeminiSemanticEvaluationService>(),
    );
  });
}
