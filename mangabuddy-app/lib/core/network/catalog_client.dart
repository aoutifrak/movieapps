import 'dart:convert';

import 'package:dio/dio.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:mangabuddy/core/config/config_cache_provider.dart';
import 'package:mangabuddy/core/config/remote_app_config_provider.dart';
import 'package:mangabuddy/core/models/remote_app_config.dart';
import 'package:mangabuddy/core/services/config_cache_service.dart';

const _rawPrefix =
    'https://raw.githubusercontent.com/aoutifrak/movieapps/main/movie-app-config/';
const _cacheAge = Duration(hours: 24);

final catalogClientProvider = Provider<CatalogClient>(
  (ref) => CatalogClient(
    ref.watch(remoteAppConfigProvider.future),
    ref.watch(configCacheServiceProvider),
  ),
);

class CatalogClient {
  final Future<RemoteAppConfig> _config;
  final ConfigCacheService _cache;
  final Dio _dio;

  CatalogClient(this._config, this._cache, {Dio? dio})
    : _dio =
          dio ??
          Dio(
            BaseOptions(
              connectTimeout: const Duration(seconds: 15),
              receiveTimeout: const Duration(seconds: 15),
              responseType: ResponseType.plain,
              headers: const {'Accept': 'application/json'},
            ),
          );

  Future<List<Map<String, dynamic>>> movies() async =>
      _items('movies', (await _config).moviesUrl);
  Future<List<Map<String, dynamic>>> series() async =>
      _items('series', (await _config).seriesUrl);
  Future<Map<String, dynamic>> genres() async =>
      _document('genres', (await _config).genresUrl);

  Future<List<Map<String, dynamic>>> _items(String key, String url) async {
    final document = await _document(key, url);
    final values = document['items'];
    if (values is! List)
      throw const FormatException('Catalog items must be an array');
    return values
        .whereType<Map>()
        .map((item) => Map<String, dynamic>.from(item))
        .toList(growable: false);
  }

  Future<Map<String, dynamic>> _document(String key, String url) async {
    _validateUrl(url);
    final cached = _cache.getCachedCatalog(key, maxAge: _cacheAge);
    if (cached != null) return cached;
    try {
      final response = await _dio.get<String>(url);
      final body = response.data;
      final decoded = body == null ? null : jsonDecode(body);
      if (decoded is! Map)
        throw const FormatException('Catalog response must be an object');
      final document = Map<String, dynamic>.from(decoded);
      await _cache.cacheCatalog(key, document);
      return document;
    } catch (_) {
      final stale = _cache.getCachedCatalog(key);
      if (stale != null) return stale;
      rethrow;
    }
  }

  static void _validateUrl(String url) {
    final uri = Uri.tryParse(url);
    if (uri == null ||
        uri.scheme != 'https' ||
        uri.host != 'raw.githubusercontent.com' ||
        !url.startsWith(_rawPrefix)) {
      throw const FormatException(
        'Catalog URL is not an allowed project raw GitHub URL',
      );
    }
  }
}
