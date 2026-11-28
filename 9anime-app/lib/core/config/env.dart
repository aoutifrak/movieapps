import 'package:flutter_dotenv/flutter_dotenv.dart';

class Env {
  static String get adsConfigUrl =>
      dotenv.env['ADS_CONFIG_URL']?.trim().isNotEmpty == true
          ? dotenv.env['ADS_CONFIG_URL']!.trim()
          : 'https://raw.githubusercontent.com/aoutifrak/movieapps/main/movie-app-config/config.json';

  static bool get adsDebugTestMode =>
      dotenv.env['ADS_DEBUG_TEST_MODE']?.toLowerCase() == 'true';

  static String get appSlug =>
      dotenv.env['APP_SLUG']?.trim().isNotEmpty == true
          ? dotenv.env['APP_SLUG']!.trim()
          : '9anime';

  static String get appPackage =>
      dotenv.env['APP_PACKAGE']?.trim().isNotEmpty == true
          ? dotenv.env['APP_PACKAGE']!.trim()
          : 'com.nineanime.animeonlinewatch';
}
