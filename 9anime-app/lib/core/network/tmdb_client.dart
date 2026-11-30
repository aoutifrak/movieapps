import 'package:dio/dio.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:nineanime/core/config/config_cache_provider.dart';
import 'package:nineanime/core/config/remote_app_config_provider.dart';
import 'package:nineanime/core/models/remote_app_config.dart';
import 'package:nineanime/core/policy/anime_content_policy.dart';
import 'package:nineanime/core/services/config_cache_service.dart';

const _cacheAge = Duration(hours: 24);
const _tmdbHost = 'api.themoviedb.org';

final tmdbClientProvider = Provider<TmdbClient>(
  (ref) => TmdbClient(
    ref.watch(remoteAppConfigProvider.future),
    ref.watch(configCacheServiceProvider),
  ),
);

class TmdbClient {
  final Future<RemoteAppConfig> _config;
  final ConfigCacheService _cache;
  final Dio _dio;
  TmdbClient(this._config, this._cache, {Dio? dio})
    : _dio =
          dio ??
          Dio(
            BaseOptions(
              connectTimeout: const Duration(seconds: 15),
              receiveTimeout: const Duration(seconds: 15),
              responseType: ResponseType.json,
              headers: const {'Accept': 'application/json'},
            ),
          );

  Future<Map<String, dynamic>> movieCategory(
    String category, {
    int page = 1,
    int? genreId,
  }) => _request(
    'discover/movie',
    query: AnimeContentPolicy.categoryQuery(
      mediaType: 'movie',
      category: category,
      page: page,
      genreId: genreId,
    ),
  );

  Future<Map<String, dynamic>> tvCategory(
    String category, {
    int page = 1,
    int? genreId,
  }) => _request(
    'discover/tv',
    query: AnimeContentPolicy.categoryQuery(
      mediaType: 'tv',
      category: category,
      page: page,
      genreId: genreId,
    ),
  );

  Future<Map<String, dynamic>> movieDetail(int id) async {
    final detail = await _request('movie/$id');
    AnimeContentPolicy.requireAnimeDetail(detail, mediaType: 'movie');
    return detail;
  }

  Future<Map<String, dynamic>> tvDetail(int id) async {
    final detail = await _request('tv/$id');
    AnimeContentPolicy.requireAnimeDetail(detail, mediaType: 'tv');
    return detail;
  }

  Future<Map<String, dynamic>> movieCredits(int id) =>
      _request('movie/$id/credits');
  Future<Map<String, dynamic>> tvCredits(int id) => _request('tv/$id/credits');
  Future<Map<String, dynamic>> movieVideos(int id) =>
      _request('movie/$id/videos');
  Future<Map<String, dynamic>> tvVideos(int id) => _request('tv/$id/videos');
  Future<Map<String, dynamic>> movieRecommendations(int id, {int page = 1}) =>
      _request('movie/$id/recommendations', query: {'page': page});
  Future<Map<String, dynamic>> tvRecommendations(int id, {int page = 1}) =>
      _request('tv/$id/recommendations', query: {'page': page});
  Future<Map<String, dynamic>> movieGenres() => _request('genre/movie/list');
  Future<Map<String, dynamic>> tvGenres() => _request('genre/tv/list');
  Future<Map<String, dynamic>> searchMulti(String query, {int page = 1}) =>
      _request(
        'search/multi',
        query: {'query': query, 'page': page, 'include_adult': false},
      );
  Future<Map<String, dynamic>> searchMovies(String query, {int page = 1}) =>
      _request(
        'search/movie',
        query: {'query': query, 'page': page, 'include_adult': false},
      );
  Future<Map<String, dynamic>> searchTv(String query, {int page = 1}) =>
      _request(
        'search/tv',
        query: {'query': query, 'page': page, 'include_adult': false},
      );
  Future<Map<String, dynamic>> searchPeople(String query, {int page = 1}) =>
      _request(
        'search/person',
        query: {'query': query, 'page': page, 'include_adult': false},
      );

  Future<Map<String, dynamic>> _request(
    String path, {
    Map<String, dynamic> query = const {},
  }) async {
    final config = await _config;
    _validateBaseUrl(config.tmdbBaseUrl);
    if (!config.tmdbDirectModeEnabled || config.tmdbApiKey.isEmpty) {
      throw StateError('TMDB API key is missing; request blocked');
    }
    final params = <String, dynamic>{
      'api_key': config.tmdbApiKey,
      'language': 'en-US',
      ...query,
    };
    final cacheParams = Map<String, dynamic>.from(query);
    final key =
        '${path.replaceAll('/', '_')}_${Uri(queryParameters: cacheParams.map((key, value) => MapEntry(key, '$value'))).query}';
    final cached = _cache.getCachedApiResponse(key, maxAge: _cacheAge);
    if (cached != null) return cached;
    try {
      final base =
          config.tmdbBaseUrl.endsWith('/')
              ? config.tmdbBaseUrl
              : '${config.tmdbBaseUrl}/';
      final response = await _dio.get<dynamic>(
        '$base$path',
        queryParameters: params,
      );
      if (response.data is! Map) {
        throw const FormatException('TMDB response must be an object');
      }
      final value = Map<String, dynamic>.from(response.data as Map);
      await _cache.cacheApiResponse(key, value);
      return value;
    } catch (_) {
      final stale = _cache.getCachedApiResponse(key);
      if (stale != null) return stale;
      rethrow;
    }
  }

  static void _validateBaseUrl(String value) {
    final uri = Uri.tryParse(value);
    if (uri == null ||
        uri.scheme != 'https' ||
        uri.host != _tmdbHost ||
        uri.hasPort ||
        uri.userInfo.isNotEmpty ||
        uri.query.isNotEmpty ||
        uri.fragment.isNotEmpty ||
        (uri.path != '/3' && uri.path != '/3/')) {
      throw const FormatException(
        'TMDB base URL must be HTTPS https://api.themoviedb.org/3',
      );
    }
  }
}
