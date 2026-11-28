import 'dart:convert';
import 'package:shared_preferences/shared_preferences.dart';

class ConfigCacheService {
  static const _appConfigKey = 'cached_app_config';
  static const _adsConfigKey = 'cached_ads_config';
  static const _appConfigFetchedAtKey = 'cached_app_config_fetched_at';
  static const _adsConfigFetchedAtKey = 'cached_ads_config_fetched_at';
  final SharedPreferences _prefs;
  ConfigCacheService(this._prefs);

  Future<void> cacheAppConfig(Map<String, dynamic> config) async {
    await _prefs.setString(_appConfigKey, jsonEncode(config));
    await _prefs.setInt(
      _appConfigFetchedAtKey,
      DateTime.now().millisecondsSinceEpoch,
    );
  }

  Future<void> cacheAdsConfig(Map<String, dynamic> config) async {
    await _prefs.setString(_adsConfigKey, jsonEncode(config));
    await _prefs.setInt(
      _adsConfigFetchedAtKey,
      DateTime.now().millisecondsSinceEpoch,
    );
  }

  Future<void> cacheRuntimeConfig(Map<String, dynamic> config) =>
      cacheAdsConfig(config);

  Future<void> cacheCatalog(String key, Map<String, dynamic> document) async {
    await _prefs.setString('catalog_$key', jsonEncode(document));
    await _prefs.setInt(
      'catalog_${key}_fetched_at',
      DateTime.now().millisecondsSinceEpoch,
    );
  }

  Map<String, dynamic>? getCachedCatalog(String key, {Duration? maxAge}) {
    if (_isStale('catalog_${key}_fetched_at', maxAge)) return null;
    final jsonString = _prefs.getString('catalog_$key');
    if (jsonString == null) return null;
    final decoded = jsonDecode(jsonString);
    return decoded is Map ? Map<String, dynamic>.from(decoded) : null;
  }

  Map<String, dynamic>? getCachedRuntimeConfig({Duration? maxAge}) =>
      getCachedAdsConfig(maxAge: maxAge);

  Map<String, dynamic>? getCachedAppConfig({Duration? maxAge}) {
    if (_isStale(_appConfigFetchedAtKey, maxAge)) return null;
    final jsonString = _prefs.getString(_appConfigKey);
    if (jsonString == null) return null;
    final decoded = jsonDecode(jsonString);
    if (decoded is Map) {
      return Map<String, dynamic>.from(decoded);
    }
    return null;
  }

  Map<String, dynamic>? getCachedAdsConfig({Duration? maxAge}) {
    if (_isStale(_adsConfigFetchedAtKey, maxAge)) return null;
    final jsonString = _prefs.getString(_adsConfigKey);
    if (jsonString == null) return null;
    final decoded = jsonDecode(jsonString);
    if (decoded is Map) {
      return Map<String, dynamic>.from(decoded);
    }
    return null;
  }

  Future<void> clearCache() async {
    for (final key in const ['movies', 'series', 'genres']) {
      await _prefs.remove('catalog_$key');
      await _prefs.remove('catalog_${key}_fetched_at');
    }
    await _prefs.remove(_appConfigKey);
    await _prefs.remove(_adsConfigKey);
    await _prefs.remove(_appConfigFetchedAtKey);
    await _prefs.remove(_adsConfigFetchedAtKey);
  }

  bool _isStale(String fetchedAtKey, Duration? maxAge) {
    if (maxAge == null) return false;
    final fetchedAtMs = _prefs.getInt(fetchedAtKey);
    if (fetchedAtMs == null) return true;
    final fetchedAt = DateTime.fromMillisecondsSinceEpoch(fetchedAtMs);
    return DateTime.now().difference(fetchedAt) > maxAge;
  }
}
