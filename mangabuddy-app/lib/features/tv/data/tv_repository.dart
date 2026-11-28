import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:mangabuddy/core/models/cast_member.dart';
import 'package:mangabuddy/core/models/tv_show.dart';
import 'package:mangabuddy/core/models/tv_show_detail.dart';
import 'package:mangabuddy/core/network/api_client.dart';
import 'package:mangabuddy/core/config/remote_app_config_provider.dart';
import 'package:mangabuddy/core/models/remote_app_config.dart';

final tvRepositoryProvider = Provider<TVRepository>((ref) {
  return TVRepository(
    ref.watch(apiClientProvider),
    ref.watch(remoteAppConfigProvider.future),
  );
});

class TVRepository {
  final ApiClient _apiClient;
  final Future<RemoteAppConfig>? _runtimeConfig;

  TVRepository(this._apiClient, [this._runtimeConfig]);

  Future<bool> get _enabled async =>
      (await (_runtimeConfig ?? Future.value(RemoteAppConfig.safeDefaults())))
          .seriesEnabled;

  Future<Map<String, dynamic>> getTVByCategory(
    String category, {
    int page = 1,
    int? genreId,
  }) async {
    if (!await _enabled) return {'results': <dynamic>[], 'total_pages': 0};
    final params = <String, dynamic>{'page': page};
    if (genreId != null) params['with_genres'] = genreId;
    return await _apiClient.get('/api/tv/$category', queryParameters: params);
  }

  Future<List<TVShow>> getTrendingTV() async {
    if (!await _enabled) return const [];
    final data = await _apiClient.get('/api/tv/trending');
    final results = (data['results'] as List<dynamic>?) ?? [];
    return results
        .map((json) => TVShow.fromJson(json as Map<String, dynamic>))
        .toList();
  }

  Future<List<TVShow>> getPopularTV() async {
    if (!await _enabled) return const [];
    final data = await _apiClient.get('/api/tv/popular');
    final results = (data['results'] as List<dynamic>?) ?? [];
    return results
        .map((json) => TVShow.fromJson(json as Map<String, dynamic>))
        .toList();
  }

  Future<List<TVShow>> getTopRatedTV() async {
    if (!await _enabled) return const [];
    final data = await _apiClient.get('/api/tv/top-rated');
    final results = (data['results'] as List<dynamic>?) ?? [];
    return results
        .map((json) => TVShow.fromJson(json as Map<String, dynamic>))
        .toList();
  }

  Future<List<TVShow>> getAiringTodayTV() async {
    if (!await _enabled) return const [];
    final data = await _apiClient.get('/api/tv/airing-today');
    final results = (data['results'] as List<dynamic>?) ?? [];
    return results
        .map((json) => TVShow.fromJson(json as Map<String, dynamic>))
        .toList();
  }

  Future<List<TVShow>> getOnTheAirTV() async {
    if (!await _enabled) return const [];
    final data = await _apiClient.get('/api/tv/on-the-air');
    final results = (data['results'] as List<dynamic>?) ?? [];
    return results
        .map((json) => TVShow.fromJson(json as Map<String, dynamic>))
        .toList();
  }

  Future<TVShowDetail> getTVDetail(int id) async {
    if (!await _enabled)
      throw StateError('Series are disabled by runtime configuration');
    final data = await _apiClient.get('/api/tv/$id');
    return TVShowDetail.fromJson(data);
  }

  Future<List<CastMember>> getTVCredits(int id) async {
    if (!await _enabled) return const [];
    final data = await _apiClient.get('/api/tv/$id/credits');
    final cast = (data['cast'] as List<dynamic>?) ?? [];
    return cast
        .map((json) => CastMember.fromJson(json as Map<String, dynamic>))
        .toList();
  }

  Future<List<TVShow>> getTVRecommendations(int id) async {
    if (!await _enabled) return const [];
    final data = await _apiClient.get('/api/tv/$id/recommendations');
    final results = (data['results'] as List<dynamic>?) ?? [];
    return results
        .map((json) => TVShow.fromJson(json as Map<String, dynamic>))
        .toList();
  }
}
