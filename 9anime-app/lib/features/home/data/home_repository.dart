import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:nineanime/core/models/movie.dart';
import 'package:nineanime/core/network/api_client.dart';
import 'package:nineanime/core/config/remote_app_config_provider.dart';
import 'package:nineanime/core/models/remote_app_config.dart';

final homeRepositoryProvider = Provider<HomeRepository>((ref) {
  return HomeRepository(
    ref.watch(apiClientProvider),
    ref.watch(remoteAppConfigProvider.future),
  );
});

class HomeRepository {
  final ApiClient _apiClient;
  final Future<RemoteAppConfig>? _runtimeConfig;

  HomeRepository(this._apiClient, [this._runtimeConfig]);

  Future<bool> get _enabled async =>
      (await (_runtimeConfig ?? Future.value(RemoteAppConfig.safeDefaults())))
          .moviesEnabled;

  Future<List<Movie>> getTrendingMovies() async {
    if (!await _enabled) return const [];
    final data = await _apiClient.get(
      '/api/movies/trending',
      queryParameters: {'with_genres': 16},
    );
    final results = (data['results'] as List<dynamic>?) ?? [];
    return results
        .map((json) => Movie.fromJson(json as Map<String, dynamic>))
        .toList();
  }

  Future<List<Movie>> getPopularMovies() async {
    if (!await _enabled) return const [];
    final data = await _apiClient.get(
      '/api/movies/popular',
      queryParameters: {'with_genres': 16},
    );
    final results = (data['results'] as List<dynamic>?) ?? [];
    return results
        .map((json) => Movie.fromJson(json as Map<String, dynamic>))
        .toList();
  }

  Future<List<Movie>> getTopRatedMovies() async {
    if (!await _enabled) return const [];
    final data = await _apiClient.get(
      '/api/movies/top-rated',
      queryParameters: {'with_genres': 16},
    );
    final results = (data['results'] as List<dynamic>?) ?? [];
    return results
        .map((json) => Movie.fromJson(json as Map<String, dynamic>))
        .toList();
  }

  Future<List<Movie>> getUpcomingMovies() async {
    if (!await _enabled) return const [];
    final data = await _apiClient.get(
      '/api/movies/upcoming',
      queryParameters: {'with_genres': 16},
    );
    final results = (data['results'] as List<dynamic>?) ?? [];
    return results
        .map((json) => Movie.fromJson(json as Map<String, dynamic>))
        .toList();
  }

  Future<List<Movie>> getNowPlayingMovies() async {
    if (!await _enabled) return const [];
    final data = await _apiClient.get(
      '/api/movies/now-playing',
      queryParameters: {'with_genres': 16},
    );
    final results = (data['results'] as List<dynamic>?) ?? [];
    return results
        .map((json) => Movie.fromJson(json as Map<String, dynamic>))
        .toList();
  }
}
