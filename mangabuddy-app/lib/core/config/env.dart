import 'package:flutter_dotenv/flutter_dotenv.dart';

class Env {
  static String get apiBaseUrl =>
      dotenv.env['API_BASE_URL'] ?? 'https://3iskk-admin.vercel.app';

  static String get adsConfigUrl =>
      dotenv.env['ADS_CONFIG_URL'] ??
      'https://raw.githubusercontent.com/aoutifrak/movieapps/main/movie-app-config/config.json';

  static String get appApiSecret => dotenv.env['APP_API_SECRET']?.trim() ?? '';

  static bool get adsDebugTestMode =>
      dotenv.env['ADS_DEBUG_TEST_MODE']?.toLowerCase() == 'true';

  static String get appSlug => dotenv.env['APP_SLUG'] ?? 'mangabuddy';

  static String get appPackage => dotenv.env['APP_PACKAGE'] ?? 'mangabuddy';
}
