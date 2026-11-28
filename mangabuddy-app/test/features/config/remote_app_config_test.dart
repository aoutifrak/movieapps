import 'package:flutter_test/flutter_test.dart';
import 'package:mangabuddy/core/models/remote_app_config.dart';

void main() {
  test('selects app entry, parses features, ads, and TMDB safely', () {
    final config = RemoteAppConfig.fromDocument(
      {
        'schema_version': 1,
        'defaults': {
          'ads_enabled': false,
          'features': {'movies_enabled': true, 'series_enabled': true},
          'tmdb': {
            'api_key': '',
            'api_base_url': 'https://api.themoviedb.org/3',
            'use_direct_api': false,
          },
        },
        'apps': {
          'target': {
            'package': 'mangabuddy',
            'features': {'movies_enabled': false},
            'tmdb': {'api_key': 'public-example-key', 'use_direct_api': true},
          },
        },
      },
      slug: 'target',
      packageName: 'mangabuddy',
    );

    expect(config.ads.adsEnabled, isFalse);
    expect(config.moviesEnabled, isFalse);
    expect(config.seriesEnabled, isTrue);
    expect(config.tmdbApiKey, 'public-example-key');
    expect(config.hasDirectTmdbAccess, isTrue);
  });

  test(
    'blank key disables direct TMDB access and safe defaults fail closed ads',
    () {
      final config = RemoteAppConfig.fromDocument(
        {
          'ads_enabled': true,
          'features': {'movies_enabled': false, 'series_enabled': false},
          'tmdb': {'api_key': '', 'use_direct_api': true},
        },
        slug: 'legacy',
        packageName: 'mangabuddy',
      );

      expect(config.ads.adsEnabled, isFalse);
      expect(config.moviesEnabled, isFalse);
      expect(config.seriesEnabled, isFalse);
      expect(config.tmdbApiKey, isEmpty);
      expect(config.useDirectTmdbApi, isFalse);
      expect(RemoteAppConfig.safeDefaults().moviesEnabled, isTrue);
      expect(RemoteAppConfig.safeDefaults().seriesEnabled, isTrue);
    },
  );

  test('rejects missing or malformed app entries', () {
    expect(
      () => RemoteAppConfig.fromDocument(
        <String, dynamic>{
          'defaults': <String, dynamic>{},
          'apps': <String, dynamic>{},
        },
        slug: 'missing',
        packageName: 'mangabuddy',
      ),
      throwsA(isA<FormatException>()),
    );
    expect(
      () => RemoteAppConfig.fromDocument(
        <String, dynamic>{
          'defaults': <String, dynamic>{},
          'apps': <String, dynamic>{'missing': 'not-an-object'},
        },
        slug: 'missing',
        packageName: 'mangabuddy',
      ),
      throwsA(isA<FormatException>()),
    );
  });

  test('rejects a package mismatch for the selected app', () {
    expect(
      () => RemoteAppConfig.fromDocument(
        <String, dynamic>{
          'defaults': <String, dynamic>{},
          'apps': <String, dynamic>{
            'target': <String, dynamic>{'package': 'other-package'},
          },
        },
        slug: 'target',
        packageName: 'mangabuddy',
      ),
      throwsA(isA<FormatException>()),
    );
  });
}
