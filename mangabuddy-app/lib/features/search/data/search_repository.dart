import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:mangabuddy/core/network/api_client.dart';
import 'package:mangabuddy/core/config/remote_app_config_provider.dart';
import 'package:mangabuddy/core/models/remote_app_config.dart';

final searchRepositoryProvider = Provider<SearchRepository>((ref) {
  return SearchRepository(
    ref.watch(apiClientProvider),
    ref.watch(remoteAppConfigProvider.future),
  );
});

class SearchRepository {
  final ApiClient _apiClient;
  final Future<RemoteAppConfig>? _runtimeConfig;

  SearchRepository(this._apiClient, [this._runtimeConfig]);

  Future<RemoteAppConfig> get _config async =>
      _runtimeConfig ?? Future.value(RemoteAppConfig.safeDefaults());

  Future<Map<String, dynamic>> get _empty async => {
    'results': <dynamic>[],
    'total_pages': 0,
  };

  Future<Map<String, dynamic>> searchMulti(String query, {int page = 1}) async {
    final config = await _config;
    if (!config.moviesEnabled && !config.seriesEnabled) return await _empty;
    return _apiClient.get(
      '/api/search',
      queryParameters: {'query': query, 'page': page},
    );
  }

  Future<Map<String, dynamic>> searchMovies(
    String query, {
    int page = 1,
  }) async {
    return _apiClient.get(
      '/api/search',
      queryParameters: {'query': query, 'page': page},
    );
  }

  Future<Map<String, dynamic>> searchTV(String query, {int page = 1}) async {
    if (!(await _config).seriesEnabled) return await _empty;
    return _apiClient.get(
      '/api/search',
      queryParameters: {'query': query, 'page': page},
    );
  }

  Future<Map<String, dynamic>> searchPeople(
    String query, {
    int page = 1,
  }) async {
    final config = await _config;
    if (!config.moviesEnabled && !config.seriesEnabled) return await _empty;
    return _apiClient.get(
      '/api/search',
      queryParameters: {'query': query, 'page': page},
    );
  }
}
