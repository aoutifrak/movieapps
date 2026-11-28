import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:mangabuddy/core/models/cast_member.dart';
import 'package:mangabuddy/core/models/tv_show.dart';
import 'package:mangabuddy/core/models/tv_show_detail.dart';
import 'package:mangabuddy/features/tv/data/tv_repository.dart';

final tvDetailProvider = FutureProvider.family<TVShowDetail, int>((
  ref,
  id,
) async {
  final repo = ref.watch(tvRepositoryProvider);
  return repo.getTVDetail(id);
});

final tvCreditsProvider = FutureProvider.family<List<CastMember>, int>((
  ref,
  id,
) async {
  final repo = ref.watch(tvRepositoryProvider);
  return repo.getTVCredits(id);
});

final tvRecommendationsProvider = FutureProvider.family<List<TVShow>, int>((
  ref,
  id,
) async {
  final repo = ref.watch(tvRepositoryProvider);
  return repo.getTVRecommendations(id);
});
