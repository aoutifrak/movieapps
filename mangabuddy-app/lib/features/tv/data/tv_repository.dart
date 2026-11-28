import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:mangabuddy/core/config/remote_app_config_provider.dart';
import 'package:mangabuddy/core/models/cast_member.dart';
import 'package:mangabuddy/core/models/genre.dart';
import 'package:mangabuddy/core/models/tv_show.dart';
import 'package:mangabuddy/core/models/tv_show_detail.dart';
import 'package:mangabuddy/core/models/remote_app_config.dart';
import 'package:mangabuddy/core/network/catalog_client.dart';

final tvRepositoryProvider = Provider<TVRepository>(
  (ref) => TVRepository(
    ref.watch(remoteAppConfigProvider.future),
    ref.watch(catalogClientProvider),
  ),
);

class TVRepository {
  final Future<RemoteAppConfig>? _runtimeConfig;
  final CatalogClient? _catalog;

  TVRepository([this._runtimeConfig, this._catalog]);

  Future<bool> _enabled() async =>
      _runtimeConfig == null ? true : (await _runtimeConfig!).seriesEnabled;
  Future<List<Map<String, dynamic>>> _records() async =>
      _catalog == null || !(await _enabled()) ? const [] : _catalog!.series();

  Future<Map<String, dynamic>> getTVByCategory(
    String category, {
    int page = 1,
    int? genreId,
  }) async {
    final records =
        (await _records()).where((item) {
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
    final end = (start + pageSize).clamp(0, records.length);
    return {
      'results':
          start >= records.length ? <dynamic>[] : records.sublist(start, end),
      'total_pages': records.isEmpty ? 0 : (records.length / pageSize).ceil(),
    };
  }

  Future<List<TVShow>> _category(String category) async =>
      (await _records())
          .where(
            (item) =>
                (item['categories'] as List<dynamic>?)?.contains(category) ==
                true,
          )
          .map(TVShow.fromJson)
          .toList();
  Future<List<TVShow>> getTrendingTV() => _category('trending');
  Future<List<TVShow>> getPopularTV() => _category('popular');
  Future<List<TVShow>> getTopRatedTV() => _category('top_rated');
  Future<List<TVShow>> getAiringTodayTV() => _category('airing_today');
  Future<List<TVShow>> getOnTheAirTV() => _category('on_the_air');

  Future<Map<String, dynamic>> _record(int id) async {
    final record =
        (await _records()).where((item) => item['id'] == id).firstOrNull;
    if (record == null)
      throw StateError('Series is not present in the project catalog: $id');
    return record;
  }

  Future<TVShowDetail> getTVDetail(int id) async {
    final record = await _record(id);
    final genres = await _genres(record['genre_ids']);
    return TVShowDetail.fromJson({...record, 'genres': genres});
  }

  Future<List<CastMember>> getTVCredits(int id) async {
    final cast = (await _record(id))['credits']?['cast'];
    return cast is List
        ? cast
            .whereType<Map>()
            .map((item) => CastMember.fromJson(Map<String, dynamic>.from(item)))
            .toList()
        : const [];
  }

  Future<List<TVShow>> getTVRecommendations(int id) async {
    final record = await _record(id);
    final ids =
        (record['recommendation_ids'] as List<dynamic>?)?.cast<int>() ??
        const <int>[];
    final records = await _records();
    return records
        .where((item) => ids.contains(item['id']))
        .map(TVShow.fromJson)
        .toList();
  }

  Future<List<Genre>> _genres(dynamic ids) async {
    final values = (ids as List<dynamic>?)?.cast<int>() ?? const <int>[];
    final document = await _catalog!.genres();
    final source = (document['genres']?['tv'] as List<dynamic>?) ?? const [];
    return source
        .whereType<Map>()
        .where((item) => values.contains(item['id']))
        .map((item) => Genre.fromJson(Map<String, dynamic>.from(item)))
        .toList();
  }
}

extension<T> on Iterable<T> {
  T? get firstOrNull => isEmpty ? null : first;
}
