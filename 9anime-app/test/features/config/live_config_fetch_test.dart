import 'package:dio/dio.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:nineanime/core/config/remote_app_config_provider.dart';
import 'package:nineanime/core/services/config_cache_service.dart';

void main() {
  test('public GitHub config parses for 9Anime', () async {
    const url =
        'https://raw.githubusercontent.com/aoutifrak/movieapps/main/movie-app-config/config.json';
    SharedPreferences.setMockInitialValues({});
    final prefs = await SharedPreferences.getInstance();
    final config = await loadRemoteAppConfig(
      client: Dio(),
      cache: ConfigCacheService(prefs),
      configUrl: url,
      slug: '9anime',
      packageName: 'com.nineanime.animeonlinewatch',
    );
    expect(config.moviesEnabled, isTrue);
    expect(config.seriesEnabled, isTrue);
    expect(config.watchMoviesEnabled, isFalse);
    expect(config.watchSeriesEnabled, isFalse);
    expect(config.ads.adsEnabled, isFalse);
  });
}
