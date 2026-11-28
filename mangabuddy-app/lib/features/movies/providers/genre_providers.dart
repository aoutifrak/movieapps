import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:mangabuddy/core/config/remote_app_config_provider.dart';
import 'package:mangabuddy/core/models/genre.dart';
import 'package:mangabuddy/core/network/catalog_client.dart';

final movieGenresProvider = FutureProvider<List<Genre>>((ref) async {
  if (!ref.watch(moviesEnabledProvider)) return const [];
  final data = await ref.watch(catalogClientProvider).genres();
  final genres = (data['genres']?['movie'] as List<dynamic>?) ?? const [];
  return genres
      .whereType<Map>()
      .map((json) => Genre.fromJson(Map<String, dynamic>.from(json)))
      .toList();
});

final tvGenresProvider = FutureProvider<List<Genre>>((ref) async {
  if (!ref.watch(seriesEnabledProvider)) return const [];
  final data = await ref.watch(catalogClientProvider).genres();
  final genres = (data['genres']?['tv'] as List<dynamic>?) ?? const [];
  return genres
      .whereType<Map>()
      .map((json) => Genre.fromJson(Map<String, dynamic>.from(json)))
      .toList();
});
