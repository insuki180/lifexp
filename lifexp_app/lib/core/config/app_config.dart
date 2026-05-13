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
