class AppConfig {
  static const String supabaseUrl = String.fromEnvironment('SUPABASE_URL');
  static const String supabaseAnonKey = String.fromEnvironment('SUPABASE_ANON_KEY');
  static const String apiBaseUrl = String.fromEnvironment('API_BASE_URL');

  static bool get hasSupabaseConfig =>
      supabaseUrl.trim().isNotEmpty && supabaseAnonKey.trim().isNotEmpty;

  static String get resolvedApiBaseUrl {
    if (apiBaseUrl.trim().isNotEmpty) return apiBaseUrl;
    if (supabaseUrl.trim().isNotEmpty) return '$supabaseUrl/rest/v1';
    return 'https://example.com/api';
  }

  static const Duration defaultSyncInterval = Duration(minutes: 5);
}
