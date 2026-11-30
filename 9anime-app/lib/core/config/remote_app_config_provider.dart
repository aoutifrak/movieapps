import 'dart:convert';

import 'package:dio/dio.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:nineanime/core/config/config_cache_provider.dart';
import 'package:nineanime/core/config/env.dart';
import 'package:nineanime/core/models/remote_app_config.dart';
import 'package:nineanime/core/services/config_cache_service.dart';

const _configCacheAge = Duration(minutes: 5);
const _rawConfigUrl =
    'https://raw.githubusercontent.com/aoutifrak/movieapps/main/movie-app-config/config.json';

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

final remoteAppConfigProvider = FutureProvider<RemoteAppConfig>((ref) {
  return loadRemoteAppConfig(
    client: ref.watch(_runtimeConfigHttpClientProvider),
    cache: ref.watch(configCacheServiceProvider),
    configUrl: Env.adsConfigUrl,
    slug: Env.appSlug,
    packageName: Env.appPackage,
  );
});

/// Fetches and validates the one public runtime document used by 9Anime.
///
/// A document is cached only after it parses successfully. This prevents a
/// transiently malformed response from replacing a known-good configuration.
/// If the URL or fresh response is invalid, a still-fresh cached document is
/// parsed with the same package/slug checks before safe defaults are used.
Future<RemoteAppConfig> loadRemoteAppConfig({
  required Dio client,
  required ConfigCacheService cache,
  required String configUrl,
  required String slug,
  required String packageName,
}) async {
  try {
    _validateConfigUrl(configUrl);
    final response = await client.get<dynamic>(configUrl);
    final document = _decodeDocument(response.data);
    final parsed = RemoteAppConfig.fromDocument(
      document,
      slug: slug,
      packageName: packageName,
    );
    await cache.cacheRuntimeConfig(document);
    return parsed;
  } catch (error) {
    final cached = cache.getCachedRuntimeConfig(maxAge: _configCacheAge);
    if (cached != null) {
      try {
        return RemoteAppConfig.fromDocument(
          cached,
          slug: slug,
          packageName: packageName,
        );
      } catch (cacheError) {
        if (kDebugMode) {
          debugPrint(
            '[CONFIG] cached runtime config rejected: '
            '${cacheError.runtimeType}',
          );
        }
      }
    }
    if (kDebugMode) {
      debugPrint('[CONFIG] runtime config unavailable: ${error.runtimeType}');
    }
    return RemoteAppConfig.safeDefaults();
  }
}

final moviesEnabledProvider = Provider<bool>(
  (ref) => ref
      .watch(remoteAppConfigProvider)
      .maybeWhen(
        data: (config) => config.moviesEnabled,
        // Defaults.features is true in the public contract. Keep the existing
        // shell branch visible while the document is still being fetched; only a
        // resolved false value may hide it.
        loading: () => true,
        orElse: () => false,
      ),
);
final seriesEnabledProvider = Provider<bool>(
  (ref) => ref
      .watch(remoteAppConfigProvider)
      .maybeWhen(
        data: (config) => config.seriesEnabled,
        loading: () => true,
        orElse: () => false,
      ),
);

Map<String, dynamic> _decodeDocument(dynamic data) {
  final decoded = data is String ? jsonDecode(data) : data;
  if (decoded is! Map) {
    throw const FormatException('Runtime config must be a JSON object');
  }
  return Map<String, dynamic>.from(decoded);
}

void _validateConfigUrl(String value) {
  final uri = Uri.tryParse(value);
  if (uri == null ||
      uri.scheme != 'https' ||
      uri.host != 'raw.githubusercontent.com' ||
      value != _rawConfigUrl) {
    throw const FormatException(
      'Runtime config must be fetched only from the project raw GitHub URL',
    );
  }
}
