import 'dart:convert';

import 'package:dio/dio.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:mocktail/mocktail.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:nineanime/core/config/remote_app_config_provider.dart';
import 'package:nineanime/core/services/config_cache_service.dart';

const _configUrl =
    'https://raw.githubusercontent.com/aoutifrak/movieapps/main/movie-app-config/config.json';
const _slug = '9anime';
const _packageName = 'com.nineanime.animeonlinewatch';

Map<String, dynamic> _document({bool movies = true, bool series = true}) => {
  'schema_version': 2,
  'defaults': {
    'features': {'movies_enabled': movies, 'series_enabled': series},
    'watch': {'movies_enabled': false, 'series_enabled': false, 'base_url': ''},
  },
  'apps': {
    _slug: {
      'package': _packageName,
      'ads_enabled': false,
      'primary_network': 'admob',
      'meta_mediation_enabled': false,
      'test_mode': false,
      'admob': {
        'android_app_id': '',
        'banner_home': '',
        'banner_details': '',
        'interstitial_main': '',
        'native_list': '',
        'rewarded_optional': '',
      },
      'meta': {
        'enabled': false,
        'placement_id': '',
        'use_admob_mediation': false,
      },
      'frequency': {
        'interstitial_click_interval': 2,
        'interstitial_min_seconds_between': 60,
        'show_before_trailer': false,
      },
      'fallback': {'disable_ads_if_config_fails': true},
    },
  },
  'tmdb': {
    'api_key': 'public-key',
    'api_base_url': 'https://api.themoviedb.org/3',
    'direct_mode_enabled': true,
  },
};

class _MockDio extends Mock implements Dio {}

void main() {
  test(
    'loads the live URL shape and caches only a validated document',
    () async {
      SharedPreferences.setMockInitialValues({});
      final prefs = await SharedPreferences.getInstance();
      final dio = _MockDio();
      when(() => dio.get<dynamic>(_configUrl)).thenAnswer(
        (_) async => Response<dynamic>(
          requestOptions: RequestOptions(path: _configUrl),
          data: jsonEncode(_document()),
        ),
      );

      final config = await loadRemoteAppConfig(
        client: dio,
        cache: ConfigCacheService(prefs),
        configUrl: _configUrl,
        slug: _slug,
        packageName: _packageName,
      );

      expect(config.moviesEnabled, isTrue);
      expect(config.seriesEnabled, isTrue);
      expect(config.watchMoviesEnabled, isFalse);
      expect(config.watchSeriesEnabled, isFalse);
      expect(config.ads.adsEnabled, isFalse);
      expect(ConfigCacheService(prefs).getCachedRuntimeConfig(), isNotNull);
    },
  );

  test(
    'stale env URL cannot replace or bypass a valid cached config',
    () async {
      SharedPreferences.setMockInitialValues({});
      final prefs = await SharedPreferences.getInstance();
      final cache = ConfigCacheService(prefs);
      await cache.cacheRuntimeConfig(_document(movies: true, series: false));
      final dio = _MockDio();

      final config = await loadRemoteAppConfig(
        client: dio,
        cache: cache,
        configUrl: 'https://example.invalid/config.json',
        slug: _slug,
        packageName: _packageName,
      );

      expect(config.moviesEnabled, isTrue);
      expect(config.seriesEnabled, isFalse);
      verifyNever(() => dio.get<dynamic>(any()));
    },
  );

  test('malformed cached JSON fails closed without crashing startup', () async {
    SharedPreferences.setMockInitialValues({
      'cached_ads_config': '{not-json',
      'cached_ads_config_fetched_at': DateTime.now().millisecondsSinceEpoch,
    });
    final prefs = await SharedPreferences.getInstance();
    final dio = _MockDio();

    final config = await loadRemoteAppConfig(
      client: dio,
      cache: ConfigCacheService(prefs),
      configUrl: 'https://example.invalid/config.json',
      slug: _slug,
      packageName: _packageName,
    );

    expect(config.moviesEnabled, isFalse);
    expect(config.seriesEnabled, isFalse);
    expect(config.ads.adsEnabled, isFalse);
    verifyNever(() => dio.get<dynamic>(any()));
  });

  test('malformed fresh response does not overwrite valid cache', () async {
    SharedPreferences.setMockInitialValues({});
    final prefs = await SharedPreferences.getInstance();
    final cache = ConfigCacheService(prefs);
    final cachedDocument = _document(movies: true, series: true);
    await cache.cacheRuntimeConfig(cachedDocument);
    final dio = _MockDio();
    when(() => dio.get<dynamic>(_configUrl)).thenAnswer(
      (_) async => Response<dynamic>(
        requestOptions: RequestOptions(path: _configUrl),
        data: <String, dynamic>{'apps': <String, dynamic>{}},
      ),
    );

    final config = await loadRemoteAppConfig(
      client: dio,
      cache: cache,
      configUrl: _configUrl,
      slug: _slug,
      packageName: _packageName,
    );

    expect(config.moviesEnabled, isTrue);
    expect(config.seriesEnabled, isTrue);
    expect(cache.getCachedRuntimeConfig()!['apps'], cachedDocument['apps']);
  });
}
