import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flixbaba/core/providers/shared_preferences_provider.dart';
import 'package:flixbaba/core/services/config_cache_service.dart';

final configCacheServiceProvider = Provider<ConfigCacheService>((ref) {
  final prefs = ref.watch(sharedPreferencesProvider);
  return ConfigCacheService(prefs);
});
