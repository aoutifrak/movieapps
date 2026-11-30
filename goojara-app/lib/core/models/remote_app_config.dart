import 'package:goojara/features/ads/data/ads_config.dart';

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
    if (selected.isEmpty) {
      throw FormatException('Runtime config is missing app entry: $slug');
    }
    if (selected['package'] != packageName) {
      throw FormatException('Runtime config package mismatch for $slug');
    }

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
    final tmdbBaseUrl = _string(tmdb['api_base_url']);
    final directMode = tmdb['direct_mode_enabled'];
    final tmdbApiKey = _string(tmdb['api_key']);
    if (tmdbBaseUrl != 'https://api.themoviedb.org/3' ||
        directMode is! bool ||
        !directMode ||
        tmdbApiKey.isEmpty) {
      throw const FormatException(
        'Runtime config has an invalid TMDB contract',
      );
    }

    final defaultFeatures = _map(defaults['features']);
    final selectedFeatures = _map(selected['features']);
    final features = {...defaultFeatures, ...selectedFeatures};
    final defaultWatch = _map(defaults['watch']);
    final selectedWatch = _map(selected['watch']);
    final watch = {...defaultWatch, ...selectedWatch};
    if (features['movies_enabled'] is! bool ||
        features['series_enabled'] is! bool ||
        watch['movies_enabled'] is! bool ||
        watch['series_enabled'] is! bool ||
        watch['base_url'] is! String) {
      throw const FormatException(
        'Runtime config is missing valid feature or watch defaults',
      );
    }

    return RemoteAppConfig(
      // Ads are deliberately read from the selected app only. The defaults
      // block must never provide IDs or switches for another application.
      ads: AdsConfig.fromJson(selected),
      moviesEnabled: features['movies_enabled'] == true,
      seriesEnabled: features['series_enabled'] == true,
      tmdbApiKey: tmdbApiKey,
      tmdbBaseUrl: tmdbBaseUrl,
      tmdbDirectModeEnabled: directMode,
      watchMoviesEnabled: watch['movies_enabled'] == true,
      watchSeriesEnabled: watch['series_enabled'] == true,
      watchBaseUrl: _string(watch['base_url']),
    );
  }

  static String _string(dynamic value) => value is String ? value.trim() : '';

  static Map<String, dynamic> _map(dynamic value) =>
      value is Map ? Map<String, dynamic>.from(value) : <String, dynamic>{};
}
