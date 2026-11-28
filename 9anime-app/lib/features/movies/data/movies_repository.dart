import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:nineanime/core/models/cast_member.dart';
import 'package:nineanime/core/models/movie.dart';
import 'package:nineanime/core/models/movie_detail.dart';
import 'package:nineanime/core/network/api_client.dart';
import 'package:nineanime/core/config/remote_app_config_provider.dart';
import 'package:nineanime/core/models/remote_app_config.dart';

final moviesRepositoryProvider = Provider<AnimeRepository>((ref) {
  return AnimeRepository(
    ref.watch(apiClientProvider),
    ref.watch(remoteAppConfigProvider.future),
  );
});

class AnimeRepository {
  final ApiClient _apiClient;
  final Future<RemoteAppConfig>? _runtimeConfig;

  AnimeRepository(this._apiClient, [this._runtimeConfig]);

  Future<bool> get _enabled async =>
      (await (_runtimeConfig ?? Future.value(RemoteAppConfig.safeDefaults())))
          .moviesEnabled;

  Future<Map<String, dynamic>> getAnimeByCategory(
    String category, {
    int page = 1,
    int? genreId,
  }) async {
    if (!await _enabled) return {'results': <dynamic>[], 'total_pages': 0};
    final params = <String, dynamic>{'page': page, 'with_genres': 16};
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
    final data = await _apiClient.get(
      '/api/movies/$id/recommendations',
      queryParameters: {'with_genres': 16},
    );
    final results = (data['results'] as List<dynamic>?) ?? [];
    return results
        .map((json) => Movie.fromJson(json as Map<String, dynamic>))
        .toList();
  }
}
