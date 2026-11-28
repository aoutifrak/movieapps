import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:mangabuddy/core/config/remote_app_config_provider.dart';
import 'package:mangabuddy/core/models/movie.dart';
import 'package:mangabuddy/core/models/remote_app_config.dart';
import 'package:mangabuddy/core/network/catalog_client.dart';

final homeRepositoryProvider = Provider<HomeRepository>(
  (ref) => HomeRepository(
    ref.watch(remoteAppConfigProvider.future),
    ref.watch(catalogClientProvider),
  ),
);

class HomeRepository {
  final Future<RemoteAppConfig>? _runtimeConfig;
  final CatalogClient? _catalog;

  HomeRepository([this._runtimeConfig, this._catalog]);

  Future<List<Movie>> _category(String category) async {
    if (_catalog == null || !(await _moviesEnabled())) return const [];
    final items = await _catalog!.movies();
    return items
        .where(
          (item) =>
              (item['categories'] as List<dynamic>?)?.contains(category) ==
              true,
        )
        .map(Movie.fromJson)
        .toList();
  }

  Future<bool> _moviesEnabled() async =>
      _runtimeConfig == null ? true : (await _runtimeConfig!).moviesEnabled;
  Future<List<Movie>> getTrendingMovies() => _category('trending');
  Future<List<Movie>> getPopularMovies() => _category('popular');
  Future<List<Movie>> getTopRatedMovies() => _category('top_rated');
  Future<List<Movie>> getUpcomingMovies() => _category('upcoming');
  Future<List<Movie>> getNowPlayingMovies() => _category('now_playing');
}
