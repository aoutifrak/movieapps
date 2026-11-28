import 'package:dio/dio.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:mangabuddy/core/config/config_cache_provider.dart';
import 'package:mangabuddy/core/config/env.dart';
import 'package:mangabuddy/core/models/remote_app_config.dart';

const _configCacheAge = Duration(minutes: 5);

final _runtimeConfigHttpClientProvider = Provider<Dio>(
  (ref) => Dio(
    BaseOptions(
      connectTimeout: const Duration(seconds: 15),
      receiveTimeout: const Duration(seconds: 15),
      responseType: ResponseType.json,
      headers: const {
        'Accept': 'application/json',
        'Cache-Control': 'no-cache',
      },
    ),
  ),
);

final remoteAppConfigProvider = FutureProvider<RemoteAppConfig>((ref) async {
  final client = ref.watch(_runtimeConfigHttpClientProvider);
  final cache = ref.watch(configCacheServiceProvider);
  Map<String, dynamic>? document;
  try {
    document = await _fetch(client);
  } catch (_) {
    try {
      await Future<void>.delayed(const Duration(milliseconds: 800));
      document = await _fetch(client);
    } catch (_) {
      document = cache.getCachedRuntimeConfig(maxAge: _configCacheAge);
    }
  }
  if (document != null) {
    await cache.cacheRuntimeConfig(document);
    try {
      return RemoteAppConfig.fromDocument(
        document,
        slug: Env.appSlug,
        packageName: Env.appPackage,
      );
    } catch (error) {
      if (kDebugMode)
        debugPrint('[CONFIG] invalid runtime config: ${error.runtimeType}');
    }
  }
  return RemoteAppConfig.safeDefaults();
});

Future<Map<String, dynamic>> _fetch(Dio client) async {
  final response = await client.get<dynamic>(
    Env.adsConfigUrl,
    queryParameters: {'v': DateTime.now().millisecondsSinceEpoch},
    options: Options(headers: const {'If-None-Match': 'no-cache'}),
  );
  final data = response.data;
  if (data is Map) return Map<String, dynamic>.from(data);
  throw const FormatException(
    'Shared runtime config endpoint returned a non-object response',
  );
}

final moviesEnabledProvider = Provider<bool>(
  (ref) => ref.watch(
    remoteAppConfigProvider.select(
      (state) => state.maybeWhen(
        data: (config) => config.moviesEnabled,
        orElse: () => true,
      ),
    ),
  ),
);

final seriesEnabledProvider = Provider<bool>(
  (ref) => ref.watch(
    remoteAppConfigProvider.select(
      (state) => state.maybeWhen(
        data: (config) => config.seriesEnabled,
        orElse: () => true,
      ),
    ),
  ),
);

final tmdbApiKeyProvider = Provider<String>(
  (ref) => ref.watch(
    remoteAppConfigProvider.select(
      (state) => state.maybeWhen(
        data: (config) => config.tmdbApiKey,
        orElse: () => '',
      ),
    ),
  ),
);
