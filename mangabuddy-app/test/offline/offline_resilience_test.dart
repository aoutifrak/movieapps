import 'package:flutter_test/flutter_test.dart';
import 'package:mangabuddy/core/models/remote_app_config.dart';

void main() {
  test('offline fallback remains ads-disabled and catalog-enabled', () {
    final config = RemoteAppConfig.safeDefaults();
    expect(config.ads.adsEnabled, isFalse);
    expect(config.moviesEnabled, isTrue);
    expect(config.seriesEnabled, isTrue);
  });
}
