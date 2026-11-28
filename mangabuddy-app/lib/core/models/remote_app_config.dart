import 'package:mangabuddy/features/ads/data/ads_config.dart';

/// The merged per-app entry from the public shared runtime document.
class RemoteAppConfig {
  final AdsConfig ads;
  final bool moviesEnabled;
  final bool seriesEnabled;
  final String tmdbApiKey;
  final String tmdbApiBaseUrl;
  final bool useDirectTmdbApi;

  const RemoteAppConfig({
    required this.ads,
    required this.moviesEnabled,
    required this.seriesEnabled,
    required this.tmdbApiKey,
    required this.tmdbApiBaseUrl,
    required this.useDirectTmdbApi,
  });

  factory RemoteAppConfig.safeDefaults() => RemoteAppConfig(
    ads: AdsConfig.disabled(),
    moviesEnabled: true,
    seriesEnabled: true,
    tmdbApiKey: '',
    tmdbApiBaseUrl: 'https://api.themoviedb.org/3',
    useDirectTmdbApi: false,
  );

  bool get hasDirectTmdbAccess => useDirectTmdbApi && tmdbApiKey.isNotEmpty;

  factory RemoteAppConfig.fromDocument(
    Map<String, dynamic> document, {
    required String slug,
    required String packageName,
  }) {
    final apps = document['apps'];
    final defaults = _map(document['defaults']);
    final hasApps = document.containsKey('apps');
    Map<String, dynamic> selected;
    if (hasApps) {
      if (apps is! Map) {
        throw const FormatException('Runtime config apps must be an object');
      }
      if (!apps.containsKey(slug)) {
        throw FormatException('Runtime config is missing app entry: $slug');
      }
      final rawEntry = apps[slug];
      if (rawEntry is! Map) {
        throw FormatException(
          'Runtime config app entry must be an object: $slug',
        );
      }
      selected = _map(rawEntry);
    } else {
      selected = <String, dynamic>{};
    }
    final legacy =
        hasApps || document.containsKey('defaults')
            ? <String, dynamic>{}
            : document;
    final merged = _deepMerge(_deepMerge(defaults, selected), legacy);
    final package = merged['package'];
    if (package != null && package != packageName) {
      throw FormatException('Runtime config package mismatch for $slug');
    }
    final features = _map(merged['features']);
    final tmdb = _map(merged['tmdb']);
    return RemoteAppConfig(
      ads: AdsConfig.fromJson(merged),
      moviesEnabled:
          features['movies_enabled'] is bool
              ? features['movies_enabled'] as bool
              : true,
      seriesEnabled:
          features['series_enabled'] is bool
              ? features['series_enabled'] as bool
              : true,
      tmdbApiKey: _string(tmdb['api_key']),
      tmdbApiBaseUrl:
          _string(tmdb['api_base_url']).isEmpty
              ? 'https://api.themoviedb.org/3'
              : _string(tmdb['api_base_url']),
      useDirectTmdbApi:
          tmdb['use_direct_api'] == true && _string(tmdb['api_key']).isNotEmpty,
    );
  }

  static Map<String, dynamic> _map(dynamic value) =>
      value is Map ? Map<String, dynamic>.from(value) : <String, dynamic>{};

  static String _string(dynamic value) => value is String ? value.trim() : '';

  static Map<String, dynamic> _deepMerge(
    Map<String, dynamic> base,
    Map<String, dynamic> override,
  ) {
    final result = <String, dynamic>{...base};
    for (final entry in override.entries) {
      final current = result[entry.key];
      if (current is Map && entry.value is Map) {
        result[entry.key] = _deepMerge(
          Map<String, dynamic>.from(current),
          Map<String, dynamic>.from(entry.value as Map),
        );
      } else {
        result[entry.key] = entry.value;
      }
    }
    return result;
  }
}
