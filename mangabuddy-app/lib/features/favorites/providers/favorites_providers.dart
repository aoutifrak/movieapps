import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:hive/hive.dart';
import 'package:mangabuddy/core/models/favorite_item.dart';
import 'package:mangabuddy/core/models/recently_viewed_item.dart';
import 'package:mangabuddy/core/services/favorites_service.dart';
import 'package:mangabuddy/core/services/recently_viewed_service.dart';

final favoritesBoxProvider = Provider<Box<dynamic>>((ref) {
  return Hive.box<dynamic>('favorites');
});

final recentlyViewedBoxProvider = Provider<Box<dynamic>>((ref) {
  return Hive.box<dynamic>('recently_viewed');
});

final favoritesServiceProvider = Provider<FavoritesService>((ref) {
  final box = ref.watch(favoritesBoxProvider);
  return FavoritesService(box);
});

final recentlyViewedServiceProvider = Provider<RecentlyViewedService>((ref) {
  final box = ref.watch(recentlyViewedBoxProvider);
  return RecentlyViewedService(box);
});

final isFavoriteProvider = Provider.family<bool, (String, int)>((ref, params) {
  final service = ref.watch(favoritesServiceProvider);
  return service.isFavorite(params.$2, params.$1);
});

final favoriteMoviesProvider = Provider<List<FavoriteItem>>((ref) {
  final service = ref.watch(favoritesServiceProvider);
  return service.getFavoriteMovies();
});

final favoriteTVShowsProvider = Provider<List<FavoriteItem>>((ref) {
  final service = ref.watch(favoritesServiceProvider);
  return service.getFavoriteTVShows();
});

final recentlyViewedProvider = Provider<List<RecentlyViewedItem>>((ref) {
  final service = ref.watch(recentlyViewedServiceProvider);
  return service.getRecentlyViewed();
});
