import 'package:mangabuddy/features/ads/data/ads_config.dart';

/// Strictly selected per-app settings from the public raw GitHub document.
class RemoteAppConfig {
  final AdsConfig ads;
  final bool moviesEnabled;
  final bool seriesEnabled;
  final String tmdbApiKey;
  final String tmdbBaseUrl;
  final bool tmdbDirectModeEnabled;
  final bool watchMoviesEnabled;
  final bool watchSeriesEnabled;
  final String watchBaseUrl;

  const RemoteAppConfig({
    required this.ads,
    required this.moviesEnabled,
    required this.seriesEnabled,
    required this.tmdbApiKey,
    required this.tmdbBaseUrl,
    required this.tmdbDirectModeEnabled,
    required this.watchMoviesEnabled,
    required this.watchSeriesEnabled,
    required this.watchBaseUrl,
  });

  factory RemoteAppConfig.safeDefaults() => RemoteAppConfig(
    ads: AdsConfig.disabled(),
    moviesEnabled: false,
    seriesEnabled: false,
    tmdbApiKey: '',
    tmdbBaseUrl: 'https://api.themoviedb.org/3',
    tmdbDirectModeEnabled: true,
    watchMoviesEnabled: false,
    watchSeriesEnabled: false,
    watchBaseUrl: '',
  );

  factory RemoteAppConfig.fromDocument(
    Map<String, dynamic> document, {
    required String slug,
    required String packageName,
  }) {
    final apps = _map(document['apps']);
    final defaults = _map(document['defaults']);
    final selected = _map(apps[slug]);
    if (selected.isEmpty)
      throw FormatException('Runtime config is missing app entry: $slug');
    if (selected['package'] != packageName)
      throw FormatException('Runtime config package mismatch for $slug');
    const requiredAds = <String>{
      'ads_enabled',
      'primary_network',
      'meta_mediation_enabled',
      'test_mode',
      'admob',
      'meta',
      'frequency',
      'fallback',
    };
    if (!requiredAds.every(selected.containsKey)) {
      throw FormatException(
        'Runtime config app entry is missing complete ads block: $slug',
      );
    }
    final tmdb = _map(document['tmdb']);
    if (tmdb['api_base_url'] != 'https://api.themoviedb.org/3' ||
        tmdb['direct_mode_enabled'] != true) {
      throw const FormatException(
        'Runtime config has an invalid direct TMDB contract',
      );
    }
    final features = _map(
      selected['features'] is Map ? selected['features'] : defaults['features'],
    );
    final watch = _map(
      selected['watch'] is Map ? selected['watch'] : defaults['watch'],
    );
    return RemoteAppConfig(
      ads: AdsConfig.fromJson(selected),
      moviesEnabled:
          features['movies_enabled'] is bool
              ? features['movies_enabled'] as bool
              : false,
      seriesEnabled:
          features['series_enabled'] is bool
              ? features['series_enabled'] as bool
              : false,
      tmdbApiKey:
          tmdb['api_key'] is String ? (tmdb['api_key'] as String).trim() : '',
      tmdbBaseUrl: tmdb['api_base_url'] as String,
      tmdbDirectModeEnabled: true,
      watchMoviesEnabled: watch['movies_enabled'] == true,
      watchSeriesEnabled: watch['series_enabled'] == true,
      watchBaseUrl:
          watch['base_url'] is String
              ? (watch['base_url'] as String).trim()
              : '',
    );
  }

  static Map<String, dynamic> _map(dynamic value) =>
      value is Map ? Map<String, dynamic>.from(value) : <String, dynamic>{};
}
