import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:mangabuddy/core/models/cast_member.dart';
import 'package:mangabuddy/core/models/movie.dart';
import 'package:mangabuddy/core/models/movie_detail.dart';
import 'package:mangabuddy/features/movies/data/movies_repository.dart';

final movieDetailProvider = FutureProvider.family<MovieDetail, int>((
  ref,
  id,
) async {
  final repo = ref.watch(moviesRepositoryProvider);
  return repo.getMovieDetail(id);
});

final movieCreditsProvider = FutureProvider.family<List<CastMember>, int>((
  ref,
  id,
) async {
  final repo = ref.watch(moviesRepositoryProvider);
  return repo.getMovieCredits(id);
});

final movieRecommendationsProvider = FutureProvider.family<List<Movie>, int>((
  ref,
  id,
) async {
  final repo = ref.watch(moviesRepositoryProvider);
  return repo.getMovieRecommendations(id);
});
