import 'package:flutter_test/flutter_test.dart';
import 'package:hianime/core/models/remote_app_config.dart';

Map<String, dynamic> _app({Map<String, dynamic>? overrides}) => {
  'package': 'com.hianime.watchtvanime',
  'ads_enabled': false,
  'primary_network': 'meta',
  'meta_mediation_enabled': true,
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
    'enabled': true,
    'placement_id': 'app-specific',
    'use_admob_mediation': true,
  },
  'frequency': {
    'interstitial_click_interval': 2,
    'interstitial_min_seconds_between': 10,
    'show_before_trailer': true,
  },
  'fallback': {'disable_ads_if_config_fails': true},
  ...?overrides,
};

Map<String, dynamic> _document({
  Map<String, dynamic>? app,
  Map<String, dynamic>? features,
}) => {
  'catalog': {
    'movies_url':
        'https://raw.githubusercontent.com/aoutifrak/movieapps/main/movie-app-config/catalog/movies.v1.json',
    'series_url':
        'https://raw.githubusercontent.com/aoutifrak/movieapps/main/movie-app-config/catalog/series.v1.json',
    'genres_url':
        'https://raw.githubusercontent.com/aoutifrak/movieapps/main/movie-app-config/catalog/genres.v1.json',
  },
  'defaults': {
    'features': features ?? {'movies_enabled': true, 'series_enabled': true},
  },
  'apps': {'hianime': app ?? _app()},
};

void main() {
  test('selected app ads are isolated from defaults', () {
    final config = RemoteAppConfig.fromDocument(
      _document(),
      slug: 'hianime',
      packageName: 'com.hianime.watchtvanime',
    );
    expect(config.ads.adsEnabled, isFalse);
    expect(config.ads.primaryNetwork, 'meta');
    expect(config.ads.metaPlacementId, 'app-specific');
  });

  test('missing per-app ads block is rejected', () {
    final broken = _document(app: {'package': 'com.hianime.watchtvanime'});
    expect(
      () => RemoteAppConfig.fromDocument(
        broken,
        slug: 'hianime',
        packageName: 'com.hianime.watchtvanime',
      ),
      throwsFormatException,
    );
  });

  test('feature flags are authoritative', () {
    final config = RemoteAppConfig.fromDocument(
      _document(features: {'movies_enabled': false, 'series_enabled': true}),
      slug: 'hianime',
      packageName: 'com.hianime.watchtvanime',
    );
    expect(config.moviesEnabled, isFalse);
    expect(config.seriesEnabled, isTrue);
  });

  test('non-GitHub catalog host is rejected', () {
    final broken = _document();
    (broken['catalog'] as Map<String, dynamic>)['movies_url'] =
        'https://example.com/movies.json';
    expect(
      () => RemoteAppConfig.fromDocument(
        broken,
        slug: 'hianime',
        packageName: 'com.hianime.watchtvanime',
      ),
      throwsFormatException,
    );
  });
}
