import 'package:flutter/foundation.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';
import 'package:mangabuddy/core/config/config_cache_provider.dart';
import 'package:mangabuddy/core/models/app_config.dart';
import 'package:mangabuddy/core/network/api_client.dart';

part 'remote_config_provider.g.dart';

@riverpod
class RemoteConfig extends _$RemoteConfig {
  @override
  Future<AppConfig> build() async {
    final client = ref.watch(apiClientProvider);
    final cacheService = ref.watch(configCacheServiceProvider);
    try {
      final data = await client.get('/api/app/config');
      await cacheService.cacheAppConfig(data);
      return AppConfig.fromJson(data);
    } catch (_) {
      try {
        await Future<void>.delayed(const Duration(milliseconds: 800));
        final retryData = await client.get('/api/app/config');
        await cacheService.cacheAppConfig(retryData);
        return AppConfig.fromJson(retryData);
      } catch (_) {}

      final cached = cacheService.getCachedAppConfig(
        maxAge: const Duration(minutes: 5),
      );
      if (kDebugMode) {
        debugPrint(
          '[CONFIG] app config fetch failed, using recent cache=${cached != null}',
        );
      }
      if (cached != null) {
        return AppConfig.fromJson(cached);
      }
      rethrow;
    }
  }

  Future<void> refresh() async {
    ref.invalidateSelf();
  }
}
