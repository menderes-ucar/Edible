import 'supabase_project_config.dart';

class AppConfig {
  const AppConfig({
    required this.supabaseUrl,
    required this.supabaseAnonKey,
  });

  final String supabaseUrl;
  final String supabaseAnonKey;

  /// A build variable only replaces the built-in value when it is usable, so a
  /// badly typed CI variable can no longer stop the app from starting.
  factory AppConfig.fromEnvironment() {
    final url = _clean(const String.fromEnvironment('SUPABASE_URL'));
    final key = _clean(const String.fromEnvironment('SUPABASE_ANON_KEY'));
    final uri = Uri.tryParse(url);
    final urlOk = uri != null && uri.scheme == 'https' && uri.host.contains('.');
    final keyOk = key.startsWith('eyJ') || key.startsWith('sb_publishable_');

    return AppConfig(
      supabaseUrl: urlOk ? url : SupabaseProjectConfig.url,
      supabaseAnonKey: keyOk ? key : SupabaseProjectConfig.anonKey,
    );
  }

  /// Removes stray spaces and quotes.
  static String _clean(String value) =>
      value.trim().replaceAll('"', '').replaceAll("'", '');

  bool get hasSupabaseCredentials =>
      _hasValidSupabaseUrl && _hasUsableAnonKey;

  bool get _hasValidSupabaseUrl {
    final uri = Uri.tryParse(supabaseUrl.trim());
    return uri != null &&
        uri.scheme == 'https' &&
        uri.host.isNotEmpty;
  }

  bool get _hasUsableAnonKey {
    final key = supabaseAnonKey.trim();
    return key.isNotEmpty &&
        key != 'PASTE_SUPABASE_ANON_KEY_HERE' &&
        key != 'YOUR_SUPABASE_ANON_KEY';
  }
}