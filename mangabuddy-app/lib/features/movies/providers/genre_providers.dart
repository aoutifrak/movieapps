import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:mangabuddy/core/config/remote_app_config_provider.dart';
import 'package:mangabuddy/core/models/genre.dart';
import 'package:mangabuddy/core/network/tmdb_client.dart';

final movieGenresProvider = FutureProvider<List<Genre>>((ref) async {
  if (!ref.watch(moviesEnabledProvider)) return const [];
  final data = await ref.watch(tmdbClientProvider).movieGenres();
  final values = data['genres'];
  return values is List
      ? values
          .whereType<Map>()
          .map((item) => Genre.fromJson(Map<String, dynamic>.from(item)))
          .toList()
      : const [];
});
final tvGenresProvider = FutureProvider<List<Genre>>((ref) async {
  if (!ref.watch(seriesEnabledProvider)) return const [];
  final data = await ref.watch(tmdbClientProvider).tvGenres();
  final values = data['genres'];
  return values is List
      ? values
          .whereType<Map>()
          .map((item) => Genre.fromJson(Map<String, dynamic>.from(item)))
          .toList()
      : const [];
});
