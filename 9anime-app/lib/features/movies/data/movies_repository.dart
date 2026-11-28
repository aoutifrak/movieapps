import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:nineanime/core/config/remote_app_config_provider.dart';
import 'package:nineanime/core/models/cast_member.dart';
import 'package:nineanime/core/models/genre.dart';
import 'package:nineanime/core/models/movie.dart';
import 'package:nineanime/core/models/movie_detail.dart';
import 'package:nineanime/core/models/remote_app_config.dart';
import 'package:nineanime/core/network/catalog_client.dart';

final moviesRepositoryProvider = Provider<AnimeRepository>(
  (ref) => AnimeRepository(
    ref.watch(remoteAppConfigProvider.future),
    ref.watch(catalogClientProvider),
  ),
);

class AnimeRepository {
  final Future<RemoteAppConfig>? _runtimeConfig;
  final CatalogClient? _catalog;

  AnimeRepository([this._runtimeConfig, this._catalog]);

  Future<bool> _enabled() async =>
      _runtimeConfig == null ? true : (await _runtimeConfig!).moviesEnabled;
  Future<List<Map<String, dynamic>>> _records() async =>
      _catalog == null || !(await _enabled()) ? const [] : _catalog!.movies();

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
    final records = await _records();
    final filtered =
        records.where((item) {
          final inCategory =
              (item['categories'] as List<dynamic>?)?.contains(category) ==
              true;
          final genres =
              (item['genre_ids'] as List<dynamic>?)?.cast<int>() ??
              const <int>[];
          return inCategory && (genreId == null || genres.contains(genreId));
        }).toList();
    const pageSize = 20;
    final start = (page - 1) * pageSize;
    final end = (start + pageSize).clamp(0, filtered.length);
    return {
      'results':
          start >= filtered.length ? <dynamic>[] : filtered.sublist(start, end),
      'total_pages': filtered.isEmpty ? 0 : (filtered.length / pageSize).ceil(),
    };
  }

  Future<Map<String, dynamic>> _record(int id) async {
    final record =
        (await _records()).where((item) => item['id'] == id).firstOrNull;
    if (record == null)
      throw StateError('Movie is not present in the project catalog: $id');
    return record;
  }

  Future<MovieDetail> getMovieDetail(int id) async {
    final record = await _record(id);
    final genres = await _genres(record['genre_ids']);
    return MovieDetail.fromJson({...record, 'genres': genres});
  }

  Future<List<CastMember>> getMovieCredits(int id) async {
    final cast = (await _record(id))['credits']?['cast'];
    return cast is List
        ? cast
            .whereType<Map>()
            .map((item) => CastMember.fromJson(Map<String, dynamic>.from(item)))
            .toList()
        : const [];
  }

  Future<List<Movie>> getMovieRecommendations(int id) async {
    final record = await _record(id);
    final ids =
        (record['recommendation_ids'] as List<dynamic>?)?.cast<int>() ??
        const <int>[];
    final records = await _records();
    return records
        .where((item) => ids.contains(item['id']))
        .map(Movie.fromJson)
        .toList();
  }

  Future<List<Genre>> _genres(dynamic ids) async {
    final values = (ids as List<dynamic>?)?.cast<int>() ?? const <int>[];
    final document = await _catalog!.genres();
    final source = (document['genres']?['movie'] as List<dynamic>?) ?? const [];
    return source
        .whereType<Map>()
        .where((item) => values.contains(item['id']))
        .map((item) => Genre.fromJson(Map<String, dynamic>.from(item)))
        .toList();
  }
}

typedef MoviesRepository = AnimeRepository;

extension<T> on Iterable<T> {
  T? get firstOrNull => isEmpty ? null : first;
}
