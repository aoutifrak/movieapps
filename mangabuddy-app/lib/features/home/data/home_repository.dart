import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:mangabuddy/core/config/remote_app_config_provider.dart';
import 'package:mangabuddy/core/models/movie.dart';
import 'package:mangabuddy/core/models/remote_app_config.dart';
import 'package:mangabuddy/core/network/tmdb_client.dart';

final homeRepositoryProvider = Provider<HomeRepository>(
  (ref) => HomeRepository(
    ref.watch(remoteAppConfigProvider.future),
    ref.watch(tmdbClientProvider),
  ),
);

class HomeRepository {
  final Future<RemoteAppConfig>? _runtimeConfig;
  final TmdbClient? _tmdb;
  HomeRepository([this._runtimeConfig, this._tmdb]);
  Future<List<Movie>> _category(String category) async {
    if (_tmdb == null ||
        _runtimeConfig != null && !(await _runtimeConfig!).moviesEnabled)
      return const [];
    final values = (await _tmdb!.movieCategory(category))['results'];
    return values is List
        ? values
            .whereType<Map>()
            .map((item) => Movie.fromJson(Map<String, dynamic>.from(item)))
            .toList()
        : const [];
  }

  Future<List<Movie>> getTrendingMovies() => _category('trending');
  Future<List<Movie>> getPopularMovies() => _category('popular');
  Future<List<Movie>> getTopRatedMovies() => _category('top_rated');
  Future<List<Movie>> getUpcomingMovies() => _category('upcoming');
  Future<List<Movie>> getNowPlayingMovies() => _category('now_playing');
}
