import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:mangabuddy/core/providers/shared_preferences_provider.dart';

final recentSearchesProvider = Provider<RecentSearchesService>((ref) {
  final prefs = ref.watch(sharedPreferencesProvider);
  return RecentSearchesService(prefs);
});

class RecentSearchesService {
  static const _key = 'recent_searches';
  static const _maxItems = 10;

  final SharedPreferences _prefs;
  RecentSearchesService(this._prefs);

  List<String> getRecentSearches() {
    return _prefs.getStringList(_key) ?? [];
  }

  Future<void> addSearch(String query) async {
    final trimmed = query.trim();
    if (trimmed.isEmpty) return;
    final searches = getRecentSearches();
    searches.remove(trimmed);
    searches.insert(0, trimmed);
    if (searches.length > _maxItems) {
      searches.removeRange(_maxItems, searches.length);
    }
    await _prefs.setStringList(_key, searches);
  }

  Future<void> clearAll() async {
    await _prefs.remove(_key);
  }
}
