import 'package:flutter_test/flutter_test.dart';
import 'package:nineanime/core/models/remote_app_config.dart';

Map<String, dynamic> _app({Map<String, dynamic>? overrides}) => {
  'package': 'com.nineanime.animeonlinewatch',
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
  'meta': {'enabled': false, 'placement_id': '', 'use_admob_mediation': false},
  'frequency': {
    'interstitial_click_interval': 2,
    'interstitial_min_seconds_between': 60,
    'show_before_trailer': false,
  },
  'fallback': {'disable_ads_if_config_fails': true},
  ...?overrides,
};
Map<String, dynamic> _document({
  Map<String, dynamic>? app,
  Map<String, dynamic>? features,
  Map<String, dynamic>? watch,
}) => {
  'tmdb': {
    'api_key': 'public-key',
    'api_base_url': 'https://api.themoviedb.org/3',
    'direct_mode_enabled': true,
  },
  'defaults': {
    'features': features ?? {'movies_enabled': true, 'series_enabled': true},
    'watch':
        watch ??
        {'movies_enabled': false, 'series_enabled': false, 'base_url': ''},
  },
  'apps': {'9anime': app ?? _app()},
};
void main() {
  test('selected app ads are isolated and TMDB settings parse', () {
    final config = RemoteAppConfig.fromDocument(
      _document(),
      slug: '9anime',
      packageName: 'com.nineanime.animeonlinewatch',
    );
    expect(config.ads.adsEnabled, isFalse);
    expect(config.ads.admobAndroidAppId, isNull);
    expect(config.tmdbBaseUrl, 'https://api.themoviedb.org/3');
    expect(config.tmdbApiKey, 'public-key');
  });
  test('missing per-app ads block is rejected', () {
    expect(
      () => RemoteAppConfig.fromDocument(
        _document(app: {'package': 'com.nineanime.animeonlinewatch'}),
        slug: '9anime',
        packageName: 'com.nineanime.animeonlinewatch',
      ),
      throwsFormatException,
    );
  });
  test('defaults features and watch settings are consumed per field', () {
    final document = _document();
    final app = document['apps']!['9anime'] as Map<String, dynamic>;
    app['features'] = {'movies_enabled': false};
    app['watch'] = {'base_url': ''};
    final config = RemoteAppConfig.fromDocument(
      document,
      slug: '9anime',
      packageName: 'com.nineanime.animeonlinewatch',
    );
    expect(config.moviesEnabled, isFalse);
    expect(config.seriesEnabled, isTrue);
    expect(config.watchMoviesEnabled, isFalse);
    expect(config.watchSeriesEnabled, isFalse);
    expect(config.watchBaseUrl, isEmpty);
  });

  test('feature and watch flags are authoritative', () {
    final config = RemoteAppConfig.fromDocument(
      _document(
        features: {'movies_enabled': false, 'series_enabled': true},
        watch: {
          'movies_enabled': true,
          'series_enabled': false,
          'base_url': 'https://watch.example',
        },
      ),
      slug: '9anime',
      packageName: 'com.nineanime.animeonlinewatch',
    );
    expect(config.moviesEnabled, isFalse);
    expect(config.seriesEnabled, isTrue);
    expect(config.watchMoviesEnabled, isTrue);
    expect(config.watchSeriesEnabled, isFalse);
    expect(config.watchBaseUrl, 'https://watch.example');
  });
  test('direct mode is parsed and disables direct requests when false', () {
    final document = _document();
    (document['tmdb'] as Map<String, dynamic>)['direct_mode_enabled'] = false;
    final config = RemoteAppConfig.fromDocument(
      document,
      slug: '9anime',
      packageName: 'com.nineanime.animeonlinewatch',
    );
    expect(config.tmdbDirectModeEnabled, isFalse);
  });

  test('package and slug identity are strict', () {
    expect(
      () => RemoteAppConfig.fromDocument(
        _document(),
        slug: 'hianime',
        packageName: 'com.nineanime.animeonlinewatch',
      ),
      throwsFormatException,
    );
    expect(
      () => RemoteAppConfig.fromDocument(
        _document(),
        slug: '9anime',
        packageName: 'com.other.app',
      ),
      throwsFormatException,
    );
  });

  test('invalid TMDB host is rejected', () {
    final broken = _document();
    (broken['tmdb'] as Map<String, dynamic>)['api_base_url'] =
        'https://example.com/3';
    expect(
      () => RemoteAppConfig.fromDocument(
        broken,
        slug: '9anime',
        packageName: 'com.nineanime.animeonlinewatch',
      ),
      throwsFormatException,
    );
  });
}
