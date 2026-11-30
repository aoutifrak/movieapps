import 'package:flutter_test/flutter_test.dart';
import 'package:mangabuddy/core/models/remote_app_config.dart';

void main() {
  test(
    'offline fallback is ads-disabled, metadata-disabled, and watch-disabled',
    () {
      final config = RemoteAppConfig.safeDefaults();
      expect(config.ads.adsEnabled, isFalse);
      expect(config.moviesEnabled, isFalse);
      expect(config.seriesEnabled, isFalse);
      expect(config.tmdbApiKey, isEmpty);
      expect(config.watchBaseUrl, isEmpty);
    },
  );
}
