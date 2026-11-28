import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:nineanime/core/models/genre.dart';
import 'package:nineanime/core/network/api_client.dart';
import 'package:nineanime/core/config/remote_app_config_provider.dart';

final movieGenresProvider = FutureProvider<List<Genre>>((ref) async {
  if (!ref.watch(moviesEnabledProvider)) return const [];
  final apiClient = ref.watch(apiClientProvider);
  final data = await apiClient.get(
    '/api/genres/movie',
    queryParameters: {'with_genres': 16},
  );
  final genres = (data['genres'] as List<dynamic>?) ?? [];
  return genres
      .map((json) => Genre.fromJson(json as Map<String, dynamic>))
      .toList();
});

final tvGenresProvider = FutureProvider<List<Genre>>((ref) async {
  if (!ref.watch(seriesEnabledProvider)) return const [];
  final apiClient = ref.watch(apiClientProvider);
  final data = await apiClient.get(
    '/api/genres/tv',
    queryParameters: {'with_genres': 16},
  );
  final genres = (data['genres'] as List<dynamic>?) ?? [];
  return genres
      .map((json) => Genre.fromJson(json as Map<String, dynamic>))
      .toList();
});
