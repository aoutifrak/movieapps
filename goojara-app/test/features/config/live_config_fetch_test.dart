import 'package:dio/dio.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:goojara/core/config/remote_app_config_provider.dart';
import 'package:goojara/core/services/config_cache_service.dart';
import 'package:shared_preferences/shared_preferences.dart';

void main() {
  test('public GitHub config parses for Goojara', () async {
    const url =
        'https://raw.githubusercontent.com/aoutifrak/movieapps/main/movie-app-config/config.json';
    SharedPreferences.setMockInitialValues({});
    final prefs = await SharedPreferences.getInstance();
    final config = await loadRemoteAppConfig(
      client: Dio(),
      cache: ConfigCacheService(prefs),
      configUrl: url,
      slug: 'goojara',
      packageName: 'com.goojara.moviesseries',
    );
    expect(config.moviesEnabled, isTrue);
    expect(config.seriesEnabled, isTrue);
    expect(config.watchMoviesEnabled, isTrue);
    expect(config.watchSeriesEnabled, isTrue);
    expect(config.watchBaseUrl, 'https://vidsrc.sh/embed');
    expect(config.tmdbApiKey, isNotEmpty);
    expect(config.tmdbBaseUrl, 'https://api.themoviedb.org/3');
    expect(config.tmdbDirectModeEnabled, isTrue);
    expect(config.ads.adsEnabled, isFalse);
    expect(config.ads.admobAndroidAppId, isNull);
  });
}
