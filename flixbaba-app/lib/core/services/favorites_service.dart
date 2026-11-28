import 'package:hive/hive.dart';
import '../models/favorite_item.dart';

class FavoritesService {
  final Box<dynamic> _box;
  FavoritesService(this._box);

  List<FavoriteItem> _allItems() {
    return _box.values
        .map((e) => Map<String, dynamic>.from(e as Map))
        .map(FavoriteItem.fromJson)
        .toList();
  }

  bool isFavorite(int id, String type) {
    final key = '${type}_$id';
    return _box.containsKey(key);
  }

  Future<void> addFavorite(FavoriteItem item) async {
    await _box.put(item.key, item.toJson());
  }

  Future<void> removeFavorite(int id, String type) async {
    final key = '${type}_$id';
    await _box.delete(key);
  }

  Future<bool> toggleFavorite(FavoriteItem item) async {
    if (isFavorite(item.id, item.type)) {
      await removeFavorite(item.id, item.type);
      return false;
    } else {
      await addFavorite(item);
      return true;
    }
  }

  List<FavoriteItem> getFavoriteMovies() {
    return _allItems().where((item) => item.type == 'movie').toList()
      ..sort((a, b) => b.addedAt.compareTo(a.addedAt));
  }

  List<FavoriteItem> getFavoriteTVShows() {
    return _allItems().where((item) => item.type == 'tv').toList()
      ..sort((a, b) => b.addedAt.compareTo(a.addedAt));
  }

  Future<void> clearAll() async {
    await _box.clear();
  }
}
