import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:mangabuddy/core/models/movie.dart';
import 'package:mangabuddy/features/home/data/home_repository.dart';

final trendingMoviesProvider = FutureProvider<List<Movie>>((ref) {
  final repo = ref.watch(homeRepositoryProvider);
  return repo.getTrendingMovies();
});

final popularMoviesProvider = FutureProvider<List<Movie>>((ref) {
  final repo = ref.watch(homeRepositoryProvider);
  return repo.getPopularMovies();
});

final topRatedMoviesProvider = FutureProvider<List<Movie>>((ref) {
  final repo = ref.watch(homeRepositoryProvider);
  return repo.getTopRatedMovies();
});

final upcomingMoviesProvider = FutureProvider<List<Movie>>((ref) {
  final repo = ref.watch(homeRepositoryProvider);
  return repo.getUpcomingMovies();
});

final nowPlayingMoviesProvider = FutureProvider<List<Movie>>((ref) {
  final repo = ref.watch(homeRepositoryProvider);
  return repo.getNowPlayingMovies();
});
