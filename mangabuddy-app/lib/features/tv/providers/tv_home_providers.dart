import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:mangabuddy/core/models/tv_show.dart';
import 'package:mangabuddy/features/tv/data/tv_repository.dart';

final trendingTVProvider = FutureProvider<List<TVShow>>((ref) {
  final repo = ref.watch(tvRepositoryProvider);
  return repo.getTrendingTV();
});

final popularTVProvider = FutureProvider<List<TVShow>>((ref) {
  final repo = ref.watch(tvRepositoryProvider);
  return repo.getPopularTV();
});

final topRatedTVProvider = FutureProvider<List<TVShow>>((ref) {
  final repo = ref.watch(tvRepositoryProvider);
  return repo.getTopRatedTV();
});

final airingTodayTVProvider = FutureProvider<List<TVShow>>((ref) {
  final repo = ref.watch(tvRepositoryProvider);
  return repo.getAiringTodayTV();
});

final onTheAirTVProvider = FutureProvider<List<TVShow>>((ref) {
  final repo = ref.watch(tvRepositoryProvider);
  return repo.getOnTheAirTV();
});
