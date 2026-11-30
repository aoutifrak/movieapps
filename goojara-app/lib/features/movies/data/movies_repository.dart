import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:goojara/core/config/remote_app_config_provider.dart';
import 'package:goojara/core/models/cast_member.dart';
import 'package:goojara/core/models/genre.dart';
import 'package:goojara/core/models/movie.dart';
import 'package:goojara/core/models/movie_detail.dart';
import 'package:goojara/core/models/remote_app_config.dart';
import 'package:goojara/core/network/tmdb_client.dart';

final moviesRepositoryProvider = Provider<MoviesRepository>(
  (ref) => MoviesRepository(
    ref.watch(remoteAppConfigProvider.future),
    ref.watch(tmdbClientProvider),
  ),
);

class MoviesRepository {
  final Future<RemoteAppConfig>? _runtimeConfig;
  final TmdbClient? _tmdb;
  MoviesRepository([this._runtimeConfig, this._tmdb]);
  Future<bool> _enabled() async =>
      _runtimeConfig == null ? true : (await _runtimeConfig!).moviesEnabled;
  Future<Map<String, dynamic>> getMoviesByCategory(
    String category, {
    int page = 1,
    int? genreId,
  }) async {
    if (_tmdb == null || !(await _enabled()))
      return {'results': <dynamic>[], 'total_pages': 0};
    return _tmdb!.movieCategory(category, page: page, genreId: genreId);
  }

  /// Backwards-compatible name retained for older local callers.
  Future<Map<String, dynamic>> getAnimeByCategory(
    String category, {
    int page = 1,
    int? genreId,
  }) => getMoviesByCategory(category, page: page, genreId: genreId);

  Future<MovieDetail> getMovieDetail(int id) async {
    if (_tmdb == null || !(await _enabled()))
      throw StateError('Movies are disabled');
    return MovieDetail.fromJson(await _tmdb!.movieDetail(id));
  }

  Future<List<CastMember>> getMovieCredits(int id) async {
    if (_tmdb == null || !(await _enabled())) return const [];
    final values = (await _tmdb!.movieCredits(id))['cast'];
    return values is List
        ? values
            .whereType<Map>()
            .map((item) => CastMember.fromJson(Map<String, dynamic>.from(item)))
            .toList()
        : const [];
  }

  Future<List<Map<String, dynamic>>> getMovieVideos(int id) async {
    if (_tmdb == null || !(await _enabled())) return const [];
    final values = (await _tmdb!.movieVideos(id))['results'];
    return values is List
        ? values.whereType<Map>().map(Map<String, dynamic>.from).toList()
        : const [];
  }

  Future<List<Movie>> getMovieRecommendations(int id) async {
    if (_tmdb == null || !(await _enabled())) return const [];
    final values = (await _tmdb!.movieRecommendations(id))['results'];
    return values is List
        ? values
            .whereType<Map>()
            .map((item) => Movie.fromJson(Map<String, dynamic>.from(item)))
            .toList()
        : const [];
  }

  Future<List<Genre>> getMovieGenres() async {
    if (_tmdb == null || !(await _enabled())) return const [];
    final values = (await _tmdb!.movieGenres())['genres'];
    return values is List
        ? values
            .whereType<Map>()
            .map((item) => Genre.fromJson(Map<String, dynamic>.from(item)))
            .toList()
        : const [];
  }
}

/// Backwards-compatible name retained for older local callers.
typedef AnimeRepository = MoviesRepository;
