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

  Future<void> cacheApiResponse(
    String key,
    Map<String, dynamic> response,
  ) async {
    await _prefs.setString('tmdb_$key', jsonEncode(response));
    await _prefs.setInt(
      'tmdb_${key}_fetched_at',
      DateTime.now().millisecondsSinceEpoch,
    );
  }

  Map<String, dynamic>? getCachedApiResponse(String key, {Duration? maxAge}) {
    if (_isStale('tmdb_${key}_fetched_at', maxAge)) return null;
    final value = _prefs.getString('tmdb_$key');
    if (value == null) return null;
    try {
      final decoded = jsonDecode(value);
      return decoded is Map ? Map<String, dynamic>.from(decoded) : null;
    } on FormatException {
      return null;
    }
  }

  Map<String, dynamic>? getCachedRuntimeConfig({Duration? maxAge}) =>
      getCachedAdsConfig(maxAge: maxAge);
  Map<String, dynamic>? getCachedAppConfig({Duration? maxAge}) {
    if (_isStale(_appConfigFetchedAtKey, maxAge)) return null;
    return _decode(_prefs.getString(_appConfigKey));
  }

  Map<String, dynamic>? getCachedAdsConfig({Duration? maxAge}) {
    if (_isStale(_adsConfigFetchedAtKey, maxAge)) return null;
    return _decode(_prefs.getString(_adsConfigKey));
  }

  Future<void> clearCache() async {
    for (final key in _prefs.getKeys().where(
      (key) => key.startsWith('tmdb_') || key.startsWith('cached_'),
    )) {
      await _prefs.remove(key);
    }
  }

  Map<String, dynamic>? _decode(String? value) {
    if (value == null) return null;
    try {
      final decoded = jsonDecode(value);
      return decoded is Map ? Map<String, dynamic>.from(decoded) : null;
    } on FormatException {
      return null;
    }
  }

  bool _isStale(String fetchedAtKey, Duration? maxAge) {
    if (maxAge == null) return false;
    final fetchedAtMs = _prefs.getInt(fetchedAtKey);
    if (fetchedAtMs == null) return true;
    return DateTime.now().difference(
          DateTime.fromMillisecondsSinceEpoch(fetchedAtMs),
        ) >
        maxAge;
  }
}
