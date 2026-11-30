import 'package:dio/dio.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:goojara/core/config/config_cache_provider.dart';
import 'package:goojara/core/config/remote_app_config_provider.dart';
import 'package:goojara/core/models/remote_app_config.dart';
import 'package:goojara/core/services/config_cache_service.dart';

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
  }) {
    if (genreId != null) {
      return _request(
        'discover/movie',
        query: {
          'with_genres': genreId,
          'sort_by': _movieSort(category),
          'page': page,
        },
      );
    }
    final path = switch (category) {
      'trending' => 'trending/movie/week',
      'popular' => 'movie/popular',
      'top_rated' => 'movie/top_rated',
      'upcoming' => 'movie/upcoming',
      'now_playing' => 'movie/now_playing',
      _ => 'movie/popular',
    };
    return _request(path, query: {'page': page});
  }

  Future<Map<String, dynamic>> tvCategory(
    String category, {
    int page = 1,
    int? genreId,
  }) {
    if (genreId != null) {
      return _request(
        'discover/tv',
        query: {
          'with_genres': genreId,
          'sort_by': _tvSort(category),
          'page': page,
        },
      );
    }
    final path = switch (category) {
      'trending' => 'trending/tv/week',
      'popular' => 'tv/popular',
      'top_rated' => 'tv/top_rated',
      'airing_today' => 'tv/airing_today',
      'on_the_air' => 'tv/on_the_air',
      _ => 'tv/popular',
    };
    return _request(path, query: {'page': page});
  }

  Future<Map<String, dynamic>> movieDetail(int id) => _request('movie/$id');
  Future<Map<String, dynamic>> tvDetail(int id) => _request('tv/$id');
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
      ...query,
      'api_key': config.tmdbApiKey,
      'language': 'en-US',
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

  static String _movieSort(String category) => switch (category) {
    'top_rated' => 'vote_average.desc',
    'upcoming' => 'primary_release_date.asc',
    'now_playing' => 'popularity.desc',
    _ => 'popularity.desc',
  };

  static String _tvSort(String category) => switch (category) {
    'top_rated' => 'vote_average.desc',
    'airing_today' => 'first_air_date.desc',
    'on_the_air' => 'first_air_date.desc',
    _ => 'popularity.desc',
  };
}
