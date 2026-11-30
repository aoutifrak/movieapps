import 'dart:convert';

import 'package:dio/dio.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:goojara/core/config/config_cache_provider.dart';
import 'package:goojara/core/models/remote_app_config.dart';
import 'package:goojara/core/services/config_cache_service.dart';

const _configCacheAge = Duration(minutes: 5);
const _rawConfigUrl =
    'https://raw.githubusercontent.com/aoutifrak/movieapps/main/movie-app-config/config.json';
const _appSlug = 'goojara';
const _appPackage = 'com.goojara.moviesseries';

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
    configUrl: _rawConfigUrl,
    slug: _appSlug,
    packageName: _appPackage,
  );
});

/// Fetches and validates the one public runtime document used by Goojara.
///
/// A document is cached only after it parses successfully. This prevents a
/// transiently malformed response from replacing a known-good configuration.
/// Invalid or malformed cache data is ignored and resolves to safe defaults.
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
    if (kDebugMode) {
      debugPrint(
        '[CONFIG] loaded slug=$slug movies=${parsed.moviesEnabled} '
        'series=${parsed.seriesEnabled} watchMovies=${parsed.watchMoviesEnabled} '
        'watchSeries=${parsed.watchSeriesEnabled} ads=${parsed.ads.adsEnabled}',
      );
    }
    return parsed;
  } catch (error) {
    Map<String, dynamic>? cached;
    try {
      cached = cache.getCachedRuntimeConfig(maxAge: _configCacheAge);
    } catch (cacheReadError) {
      if (kDebugMode) {
        debugPrint(
          '[CONFIG] cached runtime config unreadable: '
          '${cacheReadError.runtimeType}',
        );
      }
    }

    if (cached != null) {
      try {
        final parsed = RemoteAppConfig.fromDocument(
          cached,
          slug: slug,
          packageName: packageName,
        );
        if (kDebugMode) {
          debugPrint('[CONFIG] using validated cached runtime config');
        }
        return parsed;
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
        // Keep the shell visible while the document is still being fetched.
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
      uri.hasPort ||
      uri.userInfo.isNotEmpty ||
      uri.query.isNotEmpty ||
      uri.fragment.isNotEmpty ||
      value != _rawConfigUrl) {
    throw const FormatException(
      'Runtime config must be fetched only from the project raw GitHub URL',
    );
  }
}
