import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:mangabuddy/core/config/remote_app_config_provider.dart';
import 'package:mangabuddy/core/models/remote_app_config.dart';
import 'package:mangabuddy/core/network/catalog_client.dart';

final searchRepositoryProvider = Provider<SearchRepository>(
  (ref) => SearchRepository(
    ref.watch(remoteAppConfigProvider.future),
    ref.watch(catalogClientProvider),
  ),
);

class SearchRepository {
  final Future<RemoteAppConfig>? _runtimeConfig;
  final CatalogClient? _catalog;

  SearchRepository([this._runtimeConfig, this._catalog]);

  Future<Map<String, dynamic>> _search(
    String query, {
    required bool movies,
    required bool series,
    required bool people,
  }) async {
    final config = _runtimeConfig == null ? null : await _runtimeConfig!;
    if (_catalog == null ||
        (movies && config != null && !config.moviesEnabled) ||
        (series && config != null && !config.seriesEnabled))
      return {'results': <dynamic>[], 'total_pages': 0};
    final normalized = query.trim().toLowerCase();
    if (normalized.isEmpty) return {'results': <dynamic>[], 'total_pages': 0};
    final records = <Map<String, dynamic>>[];
    if (movies && (config == null || config.moviesEnabled))
      records.addAll(await _catalog!.movies());
    if (series && (config == null || config.seriesEnabled))
      records.addAll(await _catalog!.series());
    final results = <Map<String, dynamic>>[];
    for (final item in records) {
      final text =
          '${item['title'] ?? item['name']} ${item['search_text'] ?? ''}'
              .toLowerCase();
      if (text.contains(normalized))
        results.add({
          ...item,
          'media_type': item.containsKey('title') ? 'movie' : 'tv',
        });
      if (people) {
        final cast = (item['credits']?['cast'] as List<dynamic>?) ?? const [];
        for (final person in cast.whereType<Map>()) {
          if ('${person['name']}'.toLowerCase().contains(normalized))
            results.add({
              ...Map<String, dynamic>.from(person),
              'media_type': 'person',
            });
        }
      }
    }
    const pageSize = 20;
    return {
      'results': results.take(pageSize).toList(),
      'total_pages': results.isEmpty ? 0 : 1,
    };
  }

  Future<Map<String, dynamic>> searchMulti(String query, {int page = 1}) async {
    final config = _runtimeConfig == null ? null : await _runtimeConfig!;
    return _search(
      query,
      movies: config?.moviesEnabled ?? true,
      series: config?.seriesEnabled ?? true,
      people: true,
    );
  }

  Future<Map<String, dynamic>> searchMovies(String query, {int page = 1}) =>
      searchAnime(query, page: page);

  Future<Map<String, dynamic>> searchAnime(
    String query, {
    int page = 1,
  }) async => _search(query, movies: true, series: false, people: false);
  Future<Map<String, dynamic>> searchTV(String query, {int page = 1}) async =>
      _search(query, movies: false, series: true, people: false);
  Future<Map<String, dynamic>> searchPeople(
    String query, {
    int page = 1,
  }) async => _search(query, movies: false, series: false, people: true);
}
