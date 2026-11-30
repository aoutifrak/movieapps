import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:mangabuddy/core/config/remote_app_config_provider.dart';
import 'package:mangabuddy/core/models/cast_member.dart';
import 'package:mangabuddy/core/models/genre.dart';
import 'package:mangabuddy/core/models/remote_app_config.dart';
import 'package:mangabuddy/core/models/tv_show.dart';
import 'package:mangabuddy/core/models/tv_show_detail.dart';
import 'package:mangabuddy/core/network/tmdb_client.dart';

final tvRepositoryProvider = Provider<TVRepository>(
  (ref) => TVRepository(
    ref.watch(remoteAppConfigProvider.future),
    ref.watch(tmdbClientProvider),
  ),
);

class TVRepository {
  final Future<RemoteAppConfig>? _runtimeConfig;
  final TmdbClient? _tmdb;
  TVRepository([this._runtimeConfig, this._tmdb]);
  Future<bool> _enabled() async =>
      _runtimeConfig == null ? true : (await _runtimeConfig!).seriesEnabled;
  Future<Map<String, dynamic>> getTVByCategory(
    String category, {
    int page = 1,
    int? genreId,
  }) async {
    if (_tmdb == null || !(await _enabled()))
      return {'results': <dynamic>[], 'total_pages': 0};
    return _tmdb!.tvCategory(category, page: page, genreId: genreId);
  }

  Future<List<TVShow>> _category(String category) async {
    if (_tmdb == null || !(await _enabled())) return const [];
    final values = (await _tmdb!.tvCategory(category))['results'];
    return values is List
        ? values
            .whereType<Map>()
            .map((item) => TVShow.fromJson(Map<String, dynamic>.from(item)))
            .toList()
        : const [];
  }

  Future<List<TVShow>> getTrendingTV() => _category('trending');
  Future<List<TVShow>> getPopularTV() => _category('popular');
  Future<List<TVShow>> getTopRatedTV() => _category('top_rated');
  Future<List<TVShow>> getAiringTodayTV() => _category('airing_today');
  Future<List<TVShow>> getOnTheAirTV() => _category('on_the_air');
  Future<TVShowDetail> getTVDetail(int id) async {
    if (_tmdb == null || !(await _enabled()))
      throw StateError('Series are disabled');
    return TVShowDetail.fromJson(await _tmdb!.tvDetail(id));
  }

  Future<List<CastMember>> getTVCredits(int id) async {
    if (_tmdb == null || !(await _enabled())) return const [];
    final values = (await _tmdb!.tvCredits(id))['cast'];
    return values is List
        ? values
            .whereType<Map>()
            .map((item) => CastMember.fromJson(Map<String, dynamic>.from(item)))
            .toList()
        : const [];
  }

  Future<List<Map<String, dynamic>>> getTVVideos(int id) async {
    if (_tmdb == null || !(await _enabled())) return const [];
    final values = (await _tmdb!.tvVideos(id))['results'];
    return values is List
        ? values.whereType<Map>().map(Map<String, dynamic>.from).toList()
        : const [];
  }

  Future<List<TVShow>> getTVRecommendations(int id) async {
    if (_tmdb == null || !(await _enabled())) return const [];
    final values = (await _tmdb!.tvRecommendations(id))['results'];
    return values is List
        ? values
            .whereType<Map>()
            .map((item) => TVShow.fromJson(Map<String, dynamic>.from(item)))
            .toList()
        : const [];
  }

  Future<List<Genre>> getTVGenres() async {
    if (_tmdb == null || !(await _enabled())) return const [];
    final values = (await _tmdb!.tvGenres())['genres'];
    return values is List
        ? values
            .whereType<Map>()
            .map((item) => Genre.fromJson(Map<String, dynamic>.from(item)))
            .toList()
        : const [];
  }
}
