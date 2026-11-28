import 'package:hive/hive.dart';
import '../models/recently_viewed_item.dart';

class RecentlyViewedService {
  static const _maxItems = 20;
  final Box<dynamic> _box;
  RecentlyViewedService(this._box);

  Future<void> addViewed(RecentlyViewedItem item) async {
    await _box.put(item.key, item.toJson());
    if (_box.length > _maxItems) {
      final allItems = getRecentlyViewed();
      final toRemove = allItems.sublist(_maxItems);
      for (final old in toRemove) {
        await _box.delete(old.key);
      }
    }
  }

  List<RecentlyViewedItem> getRecentlyViewed() {
    return _box.values
        .map((e) => Map<String, dynamic>.from(e as Map))
        .map(RecentlyViewedItem.fromJson)
        .toList()
      ..sort((a, b) => b.viewedAt.compareTo(a.viewedAt));
  }

  Future<void> clearAll() async {
    await _box.clear();
  }
}
