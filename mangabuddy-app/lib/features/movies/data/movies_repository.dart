import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:mangabuddy/core/models/cast_member.dart';
import 'package:mangabuddy/core/models/movie.dart';
import 'package:mangabuddy/core/models/movie_detail.dart';
import 'package:mangabuddy/core/network/api_client.dart';
import 'package:mangabuddy/core/config/remote_app_config_provider.dart';
import 'package:mangabuddy/core/models/remote_app_config.dart';

final moviesRepositoryProvider = Provider<MoviesRepository>((ref) {
  return MoviesRepository(
    ref.watch(apiClientProvider),
    ref.watch(remoteAppConfigProvider.future),
  );
});

class MoviesRepository {
  final ApiClient _apiClient;
  final Future<RemoteAppConfig>? _runtimeConfig;

  MoviesRepository(this._apiClient, [this._runtimeConfig]);

  Future<bool> get _enabled async =>
      (await (_runtimeConfig ?? Future.value(RemoteAppConfig.safeDefaults())))
          .moviesEnabled;

  Future<Map<String, dynamic>> getMoviesByCategory(
    String category, {
    int page = 1,
    int? genreId,
  }) async {
    if (!await _enabled) return {'results': <dynamic>[], 'total_pages': 0};
    final params = <String, dynamic>{'page': page};
    if (genreId != null) params['with_genres'] = genreId;
    return await _apiClient.get(
      '/api/movies/$category',
      queryParameters: params,
    );
  }

  Future<MovieDetail> getMovieDetail(int id) async {
    if (!await _enabled)
      throw StateError('Movies are disabled by runtime configuration');
    final data = await _apiClient.get('/api/movies/$id');
    return MovieDetail.fromJson(data);
  }

  Future<List<CastMember>> getMovieCredits(int id) async {
    if (!await _enabled) return const [];
    final data = await _apiClient.get('/api/movies/$id/credits');
    final cast = (data['cast'] as List<dynamic>?) ?? [];
    return cast
        .map((json) => CastMember.fromJson(json as Map<String, dynamic>))
        .toList();
  }

  Future<List<Movie>> getMovieRecommendations(int id) async {
    if (!await _enabled) return const [];
    final data = await _apiClient.get('/api/movies/$id/recommendations');
    final results = (data['results'] as List<dynamic>?) ?? [];
    return results
        .map((json) => Movie.fromJson(json as Map<String, dynamic>))
        .toList();
  }
}
