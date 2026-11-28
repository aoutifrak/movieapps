import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:mangabuddy/core/models/movie.dart';
import 'package:mangabuddy/core/network/api_client.dart';
import 'package:mangabuddy/core/config/remote_app_config_provider.dart';
import 'package:mangabuddy/core/models/remote_app_config.dart';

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
    final data = await _apiClient.get('/api/movies/trending');
    final results = (data['results'] as List<dynamic>?) ?? [];
    return results
        .map((json) => Movie.fromJson(json as Map<String, dynamic>))
        .toList();
  }

  Future<List<Movie>> getPopularMovies() async {
    if (!await _enabled) return const [];
    final data = await _apiClient.get('/api/movies/popular');
    final results = (data['results'] as List<dynamic>?) ?? [];
    return results
        .map((json) => Movie.fromJson(json as Map<String, dynamic>))
        .toList();
  }

  Future<List<Movie>> getTopRatedMovies() async {
    if (!await _enabled) return const [];
    final data = await _apiClient.get('/api/movies/top-rated');
    final results = (data['results'] as List<dynamic>?) ?? [];
    return results
        .map((json) => Movie.fromJson(json as Map<String, dynamic>))
        .toList();
  }

  Future<List<Movie>> getUpcomingMovies() async {
    if (!await _enabled) return const [];
    final data = await _apiClient.get('/api/movies/upcoming');
    final results = (data['results'] as List<dynamic>?) ?? [];
    return results
        .map((json) => Movie.fromJson(json as Map<String, dynamic>))
        .toList();
  }

  Future<List<Movie>> getNowPlayingMovies() async {
    if (!await _enabled) return const [];
    final data = await _apiClient.get('/api/movies/now-playing');
    final results = (data['results'] as List<dynamic>?) ?? [];
    return results
        .map((json) => Movie.fromJson(json as Map<String, dynamic>))
        .toList();
  }
}
