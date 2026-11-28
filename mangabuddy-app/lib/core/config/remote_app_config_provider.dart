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
    final response = await client.get<dynamic>(Env.adsConfigUrl);
    if (response.data is Map)
      document = Map<String, dynamic>.from(response.data as Map);
  } catch (_) {
    document = cache.getCachedRuntimeConfig(maxAge: _configCacheAge);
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

final moviesEnabledProvider = Provider<bool>(
  (ref) => ref
      .watch(remoteAppConfigProvider)
      .maybeWhen(data: (config) => config.moviesEnabled, orElse: () => true),
);
final seriesEnabledProvider = Provider<bool>(
  (ref) => ref
      .watch(remoteAppConfigProvider)
      .maybeWhen(data: (config) => config.seriesEnabled, orElse: () => true),
);
