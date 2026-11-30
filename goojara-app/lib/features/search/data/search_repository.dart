import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:goojara/core/config/remote_app_config_provider.dart';
import 'package:goojara/core/models/remote_app_config.dart';
import 'package:goojara/core/network/tmdb_client.dart';

final searchRepositoryProvider = Provider<SearchRepository>(
  (ref) => SearchRepository(
    ref.watch(remoteAppConfigProvider.future),
    ref.watch(tmdbClientProvider),
  ),
);

class SearchRepository {
  final Future<RemoteAppConfig>? _runtimeConfig;
  final TmdbClient? _tmdb;
  SearchRepository([this._runtimeConfig, this._tmdb]);
  Future<RemoteAppConfig?> _config() async =>
      _runtimeConfig == null ? null : await _runtimeConfig!;
  Map<String, dynamic> _empty() => {'results': <dynamic>[], 'total_pages': 0};
  Future<Map<String, dynamic>> searchMulti(String query, {int page = 1}) async {
    final config = await _config();
    if (_tmdb == null ||
        query.trim().isEmpty ||
        config != null && !config.moviesEnabled && !config.seriesEnabled)
      return _empty();
    final response = await _tmdb!.searchMulti(query.trim(), page: page);
    final values = response['results'];
    if (values is! List) return _empty();
    final filtered =
        values
            .whereType<Map>()
            .where(
              (item) =>
                  item['media_type'] == 'person' ||
                  item['media_type'] == 'movie' &&
                      (config?.moviesEnabled ?? true) ||
                  item['media_type'] == 'tv' && (config?.seriesEnabled ?? true),
            )
            .map(Map<String, dynamic>.from)
            .toList();
    return {...response, 'results': filtered};
  }

  Future<Map<String, dynamic>> searchMovies(String query, {int page = 1}) =>
      _searchMovies(query, page: page);

  Future<Map<String, dynamic>> _searchMovies(
    String query, {
    int page = 1,
  }) async {
    final config = await _config();
    if (_tmdb == null ||
        config != null && !config.moviesEnabled ||
        query.trim().isEmpty)
      return _empty();
    return _tmdb!.searchMovies(query.trim(), page: page);
  }

  /// Backwards-compatible name retained for older local callers.
  Future<Map<String, dynamic>> searchAnime(String query, {int page = 1}) =>
      searchMovies(query, page: page);

  Future<Map<String, dynamic>> searchTV(String query, {int page = 1}) async {
    final config = await _config();
    if (_tmdb == null ||
        config != null && !config.seriesEnabled ||
        query.trim().isEmpty)
      return _empty();
    return _tmdb!.searchTv(query.trim(), page: page);
  }

  Future<Map<String, dynamic>> searchPeople(
    String query, {
    int page = 1,
  }) async {
    final config = await _config();
    if (_tmdb == null ||
        config != null && !config.moviesEnabled && !config.seriesEnabled ||
        query.trim().isEmpty)
      return _empty();
    return _tmdb!.searchPeople(query.trim(), page: page);
  }
}
