import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:aniverse/core/providers/shared_preferences_provider.dart';
import 'package:aniverse/core/services/config_cache_service.dart';

final configCacheServiceProvider = Provider<ConfigCacheService>((ref) {
  final prefs = ref.watch(sharedPreferencesProvider);
  return ConfigCacheService(prefs);
});
