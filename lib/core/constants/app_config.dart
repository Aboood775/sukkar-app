import 'package:flutter_dotenv/flutter_dotenv.dart';

/// App-wide configuration derived from `.env`.
abstract final class AppConfig {
  /// Base URL that catalog `image_url` paths (e.g. `products/basbousa.jpg`)
  /// are resolved against. Defaults to the Supabase Storage `catalog` bucket;
  /// override with `IMAGE_BASE_URL` in `.env` to point at another host.
  static String get imageBaseUrl {
    final override = dotenv.maybeGet('IMAGE_BASE_URL');
    if (override != null && override.isNotEmpty) return _withSlash(override);
    final supabaseUrl = dotenv.get('SUPABASE_URL');
    return '$supabaseUrl/storage/v1/object/public/catalog/';
  }

  /// Resolves a catalog image path to a full URL. Absolute URLs pass through.
  static String? imageUrl(String? path) {
    if (path == null || path.isEmpty) return null;
    if (path.startsWith('http://') || path.startsWith('https://')) return path;
    return '$imageBaseUrl$path';
  }

  /// Where email confirmation links send people back into the app. Must be
  /// listed under Auth → URL Configuration → Redirect URLs in Supabase, and
  /// match the intent filter (Android) / URL type (iOS).
  static const authRedirectUrl = 'elabdconcept://auth-callback';

  static String _withSlash(String url) => url.endsWith('/') ? url : '$url/';
}
