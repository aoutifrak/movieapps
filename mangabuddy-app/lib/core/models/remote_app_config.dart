import 'package:mangabuddy/features/ads/data/ads_config.dart';

/// Strictly selected per-app entry from the public raw GitHub runtime document.
class RemoteAppConfig {
  final AdsConfig ads;
  final bool moviesEnabled;
  final bool seriesEnabled;
  final String moviesUrl;
  final String seriesUrl;
  final String genresUrl;

  const RemoteAppConfig({
    required this.ads,
    required this.moviesEnabled,
    required this.seriesEnabled,
    required this.moviesUrl,
    required this.seriesUrl,
    required this.genresUrl,
  });

  factory RemoteAppConfig.safeDefaults() => RemoteAppConfig(
    ads: AdsConfig.disabled(),
    moviesEnabled: true,
    seriesEnabled: true,
    moviesUrl:
        'https://raw.githubusercontent.com/aoutifrak/movieapps/main/movie-app-config/catalog/movies.v1.json',
    seriesUrl:
        'https://raw.githubusercontent.com/aoutifrak/movieapps/main/movie-app-config/catalog/series.v1.json',
    genresUrl:
        'https://raw.githubusercontent.com/aoutifrak/movieapps/main/movie-app-config/catalog/genres.v1.json',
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
    if (!requiredAds.every(selected.containsKey))
      throw FormatException(
        'Runtime config app entry is missing complete ads block: $slug',
      );
    final catalog = _map(document['catalog']);
    final selectedFeatures = selected['features'];
    final features = _map(
      selectedFeatures is Map ? selectedFeatures : defaults['features'],
    );
    final moviesUrl = _url(catalog['movies_url']);
    final seriesUrl = _url(catalog['series_url']);
    final genresUrl = _url(catalog['genres_url']);
    return RemoteAppConfig(
      ads: AdsConfig.fromJson(selected),
      moviesEnabled:
          features['movies_enabled'] is bool
              ? features['movies_enabled'] as bool
              : true,
      seriesEnabled:
          features['series_enabled'] is bool
              ? features['series_enabled'] as bool
              : true,
      moviesUrl: moviesUrl,
      seriesUrl: seriesUrl,
      genresUrl: genresUrl,
    );
  }

  static Map<String, dynamic> _map(dynamic value) =>
      value is Map ? Map<String, dynamic>.from(value) : <String, dynamic>{};

  static String _url(dynamic value) {
    final url = value is String ? value.trim() : '';
    final uri = Uri.tryParse(url);
    if (uri == null ||
        uri.scheme != 'https' ||
        uri.host != 'raw.githubusercontent.com' ||
        !url.startsWith(
          'https://raw.githubusercontent.com/aoutifrak/movieapps/main/movie-app-config/',
        )) {
      throw const FormatException(
        'Runtime catalog URL is not an allowed project raw GitHub URL',
      );
    }
    return url;
  }
}
