import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:nineanime/core/config/remote_app_config_provider.dart';
import 'package:nineanime/core/models/cast_member.dart';
import 'package:nineanime/core/models/genre.dart';
import 'package:nineanime/core/models/movie.dart';
import 'package:nineanime/core/models/movie_detail.dart';
import 'package:nineanime/core/models/remote_app_config.dart';
import 'package:nineanime/core/network/tmdb_client.dart';
import 'package:nineanime/core/policy/anime_content_policy.dart';

final moviesRepositoryProvider = Provider<AnimeRepository>(
  (ref) => AnimeRepository(
    ref.watch(remoteAppConfigProvider.future),
    ref.watch(tmdbClientProvider),
  ),
);

class AnimeRepository {
  final Future<RemoteAppConfig>? _runtimeConfig;
  final TmdbClient? _tmdb;
  AnimeRepository([this._runtimeConfig, this._tmdb]);
  Future<bool> _enabled() async =>
      _runtimeConfig == null ? true : (await _runtimeConfig!).moviesEnabled;
  Future<Map<String, dynamic>> getMoviesByCategory(
    String category, {
    int page = 1,
    int? genreId,
  }) => getAnimeByCategory(category, page: page, genreId: genreId);
  Future<Map<String, dynamic>> getAnimeByCategory(
    String category, {
    int page = 1,
    int? genreId,
  }) async {
    if (_tmdb == null || !(await _enabled())) {
      return {'results': <dynamic>[], 'total_pages': 0};
    }
    final response = await _tmdb!.movieCategory(
      category,
      page: page,
      genreId: genreId,
    );
    return AnimeContentPolicy.filterAnimeResponse(response);
  }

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
    return AnimeContentPolicy.filterAnimeMaps(
      values,
    ).map(Movie.fromJson).toList();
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

typedef MoviesRepository = AnimeRepository;
