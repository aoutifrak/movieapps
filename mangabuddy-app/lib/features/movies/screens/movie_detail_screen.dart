import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:mangabuddy/core/config/remote_app_config_provider.dart';
import 'package:mangabuddy/shared/widgets/feature_disabled_screen.dart';
import 'package:mangabuddy/core/config/remote_config_provider.dart';
import 'package:mangabuddy/core/models/movie_detail.dart';
import 'package:mangabuddy/core/models/recently_viewed_item.dart';
import 'package:mangabuddy/core/theme/app_colors.dart';
import 'package:mangabuddy/core/utils/date_text.dart';
import 'package:mangabuddy/features/ads/providers/ads_providers.dart';
import 'package:mangabuddy/features/ads/widgets/banner_ad_widget.dart';
import 'package:mangabuddy/features/favorites/providers/favorites_providers.dart';
import 'package:mangabuddy/features/favorites/widgets/favorite_toggle_button.dart';
import 'package:mangabuddy/features/home/widgets/content_card.dart';
import 'package:mangabuddy/features/home/widgets/content_row.dart';
import 'package:mangabuddy/features/movies/providers/movie_detail_providers.dart';
import 'package:mangabuddy/features/movies/widgets/cast_list.dart';
import 'package:mangabuddy/features/movies/widgets/detail_header.dart';
import 'package:mangabuddy/features/movies/widgets/detail_hero_background.dart';
import 'package:mangabuddy/features/movies/widgets/detail_skeleton.dart';
import 'package:mangabuddy/features/movies/widgets/watch_next_section.dart';
import 'package:mangabuddy/features/watch/watch_url_builder.dart';
import 'package:mangabuddy/shared/widgets/error_view.dart';

class MovieDetailScreen extends ConsumerWidget {
  final int movieId;

  const MovieDetailScreen({super.key, required this.movieId});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    if (!ref.watch(moviesEnabledProvider)) {
      return const FeatureDisabledScreen(feature: 'Movies');
    }
    final detailAsync = ref.watch(movieDetailProvider(movieId));
    final creditsAsync = ref.watch(movieCreditsProvider(movieId));
    final recsAsync = ref.watch(movieRecommendationsProvider(movieId));

    ref.listen(movieDetailProvider(movieId), (prev, next) {
      next.whenOrNull(
        data: (detail) {
          final service = ref.read(recentlyViewedServiceProvider);
          service.addViewed(
            RecentlyViewedItem(
              id: detail.id,
              type: 'movie',
              title: detail.title,
              posterPath: detail.posterPath,
              viewedAt: DateTime.now(),
            ),
          );
          ref.invalidate(recentlyViewedProvider);
        },
      );
    });

    return detailAsync.when(
      data:
          (detail) => Scaffold(
            body: CustomScrollView(
              slivers: [
                SliverAppBar(
                  expandedHeight: 320,
                  pinned: true,
                  actions: [
                    Container(
                      margin: const EdgeInsets.only(right: 8),
                      decoration: BoxDecoration(
                        color: AppColors.background.withValues(alpha: 0.72),
                        shape: BoxShape.circle,
                      ),
                      child: FavoriteToggleButton(
                        id: movieId,
                        type: 'movie',
                        title: detail.title,
                        posterPath: detail.posterPath,
                      ),
                    ),
                  ],
                  flexibleSpace: FlexibleSpaceBar(
                    background: DetailHeroBackground(
                      backdropPath: detail.backdropPath,
                      posterPath: detail.posterPath,
                    ),
                  ),
                ),
                SliverToBoxAdapter(
                  child: DetailHeader(
                    title: detail.title,
                    subtitle: _buildSubtitle(detail),
                    rating: detail.voteAverage,
                    voteCount: detail.voteCount,
                    genres: detail.genres,
                    overview: detail.overview,
                  ),
                ),
                SliverToBoxAdapter(
                  child: ref
                      .watch(remoteConfigProvider)
                      .when(
                        data: (config) {
                          if (!config.watchButtonEnabledMovies ||
                              config.watchBaseUrl.trim().isEmpty) {
                            return const SizedBox.shrink();
                          }

                          return WatchNextSection(
                            subtitle: 'Ready when you are.',
                            child: FilledButton.icon(
                              onPressed: () async {
                                try {
                                  final adService = await ref.read(
                                    adServiceProvider.future,
                                  );
                                  await adService.onMeaningfulAction();
                                } catch (_) {}
                                final watchUrl = WatchUrlBuilder.movieUrl(
                                  config.watchBaseUrl,
                                  detail.id,
                                );
                                if (context.mounted) {
                                  final routeUri = Uri(
                                    path: '/watch',
                                    queryParameters: {
                                      'url': watchUrl,
                                      'title': detail.title,
                                    },
                                  );
                                  context.push(routeUri.toString());
                                }
                              },
                              icon: const Icon(Icons.play_arrow_rounded),
                              label: const Text('Watch Now'),
                              style: FilledButton.styleFrom(
                                backgroundColor: AppColors.primary,
                                foregroundColor: AppColors.background,
                                minimumSize: const Size.fromHeight(52),
                              ),
                            ),
                          );
                        },
                        loading: () => const SizedBox.shrink(),
                        error: (_, __) => const SizedBox.shrink(),
                      ),
                ),
                SliverToBoxAdapter(
                  child: creditsAsync.when(
                    data:
                        (cast) =>
                            cast.isNotEmpty
                                ? CastList(cast: cast)
                                : const SizedBox.shrink(),
                    loading: () => const SizedBox.shrink(),
                    error: (_, __) => const SizedBox.shrink(),
                  ),
                ),
                SliverToBoxAdapter(
                  child: recsAsync.when(
                    data:
                        (recs) =>
                            recs.isNotEmpty
                                ? Padding(
                                  padding: const EdgeInsets.only(bottom: 24),
                                  child: ContentRow(
                                    title: 'Recommendations',
                                    cards:
                                        recs
                                            .map((m) => ContentCard.movie(m))
                                            .toList(),
                                  ),
                                )
                                : const SizedBox.shrink(),
                    loading: () => const SizedBox.shrink(),
                    error: (_, __) => const SizedBox.shrink(),
                  ),
                ),
                SliverToBoxAdapter(
                  child: ref
                      .watch(adServiceProvider)
                      .when(
                        data:
                            (service) => BannerAdWidget(
                              adUnitId: service.getBannerAdUnitId(
                                service.config.admobBannerDetails,
                              ),
                            ),
                        loading: () => const SizedBox.shrink(),
                        error: (_, __) => const SizedBox.shrink(),
                      ),
                ),
              ],
            ),
          ),
      loading: () => const Scaffold(body: DetailSkeleton()),
      error:
          (error, _) => Scaffold(
            body: ErrorView(
              message: error.toString(),
              onRetry: () => ref.invalidate(movieDetailProvider(movieId)),
            ),
          ),
    );
  }

  String? _buildSubtitle(MovieDetail detail) {
    final parts = <String>[];
    final year = DateText.year(detail.releaseDate);
    if (year != null) parts.add(year);
    if (detail.runtime > 0) {
      final hours = detail.runtime ~/ 60;
      final minutes = detail.runtime % 60;
      parts.add('${hours}h ${minutes}m');
    }
    return parts.isNotEmpty ? parts.join(' · ') : null;
  }
}
