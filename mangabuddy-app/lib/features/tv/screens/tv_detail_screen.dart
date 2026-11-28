import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:mangabuddy/core/config/remote_app_config_provider.dart';
import 'package:mangabuddy/shared/widgets/feature_disabled_screen.dart';
import 'package:mangabuddy/core/config/remote_config_provider.dart';
import 'package:mangabuddy/core/models/recently_viewed_item.dart';
import 'package:mangabuddy/core/models/tv_show_detail.dart';
import 'package:mangabuddy/core/theme/app_colors.dart';
import 'package:mangabuddy/core/utils/date_text.dart';
import 'package:mangabuddy/features/ads/providers/ads_providers.dart';
import 'package:mangabuddy/features/ads/widgets/banner_ad_widget.dart';
import 'package:mangabuddy/features/favorites/providers/favorites_providers.dart';
import 'package:mangabuddy/features/favorites/widgets/favorite_toggle_button.dart';
import 'package:mangabuddy/features/home/widgets/content_card.dart';
import 'package:mangabuddy/features/home/widgets/content_row.dart';
import 'package:mangabuddy/features/movies/widgets/cast_list.dart';
import 'package:mangabuddy/features/movies/widgets/detail_header.dart';
import 'package:mangabuddy/features/movies/widgets/detail_hero_background.dart';
import 'package:mangabuddy/features/movies/widgets/detail_skeleton.dart';
import 'package:mangabuddy/features/movies/widgets/episode_selector.dart';
import 'package:mangabuddy/features/movies/widgets/watch_next_section.dart';
import 'package:mangabuddy/features/tv/providers/tv_detail_providers.dart';
import 'package:mangabuddy/features/watch/watch_url_builder.dart';
import 'package:mangabuddy/shared/widgets/error_view.dart';

class TVDetailScreen extends ConsumerStatefulWidget {
  final int tvId;

  const TVDetailScreen({super.key, required this.tvId});

  @override
  ConsumerState<TVDetailScreen> createState() => _TVDetailScreenState();
}

class _TVDetailScreenState extends ConsumerState<TVDetailScreen> {
  int _season = 1;
  int _episode = 1;

  @override
  Widget build(BuildContext context) {
    if (!ref.watch(seriesEnabledProvider)) {
      return const FeatureDisabledScreen(feature: 'Series');
    }
    final detailAsync = ref.watch(tvDetailProvider(widget.tvId));
    final creditsAsync = ref.watch(tvCreditsProvider(widget.tvId));
    final recsAsync = ref.watch(tvRecommendationsProvider(widget.tvId));

    ref.listen(tvDetailProvider(widget.tvId), (prev, next) {
      next.whenOrNull(
        data: (detail) {
          final service = ref.read(recentlyViewedServiceProvider);
          service.addViewed(
            RecentlyViewedItem(
              id: detail.id,
              type: 'tv',
              title: detail.name,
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
                        id: widget.tvId,
                        type: 'tv',
                        title: detail.name,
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
                    title: detail.name,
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
                          if (!config.watchButtonEnabledTv ||
                              config.watchBaseUrl.trim().isEmpty) {
                            return const SizedBox.shrink();
                          }

                          final maxSeason =
                              detail.numberOfSeasons > 0
                                  ? detail.numberOfSeasons
                                  : 1;
                          final maxEpisode =
                              detail.numberOfEpisodes > 0
                                  ? detail.numberOfEpisodes
                                  : 1;

                          final season = _season.clamp(1, maxSeason).toInt();
                          final episode = _episode.clamp(1, maxEpisode).toInt();

                          return WatchNextSection(
                            subtitle: 'Choose an episode to continue watching.',
                            child: Column(
                              children: [
                                Row(
                                  children: [
                                    Expanded(
                                      child: EpisodeSelector(
                                        label: 'Season',
                                        value: season,
                                        onDecrease:
                                            season > 1
                                                ? () => setState(
                                                  () => _season = season - 1,
                                                )
                                                : null,
                                        onIncrease:
                                            season < maxSeason
                                                ? () => setState(
                                                  () => _season = season + 1,
                                                )
                                                : null,
                                      ),
                                    ),
                                    const SizedBox(width: 12),
                                    Expanded(
                                      child: EpisodeSelector(
                                        label: 'Episode',
                                        value: episode,
                                        onDecrease:
                                            episode > 1
                                                ? () => setState(
                                                  () => _episode = episode - 1,
                                                )
                                                : null,
                                        onIncrease:
                                            episode < maxEpisode
                                                ? () => setState(
                                                  () => _episode = episode + 1,
                                                )
                                                : null,
                                      ),
                                    ),
                                  ],
                                ),
                                const SizedBox(height: 14),
                                FilledButton.icon(
                                  onPressed: () async {
                                    try {
                                      final adService = await ref.read(
                                        adServiceProvider.future,
                                      );
                                      await adService.onMeaningfulAction();
                                    } catch (_) {}
                                    final watchUrl =
                                        WatchUrlBuilder.tvEpisodeUrl(
                                          config.watchBaseUrl,
                                          detail.id,
                                          season,
                                          episode,
                                        );
                                    if (context.mounted) {
                                      final routeUri = Uri(
                                        path: '/watch',
                                        queryParameters: {
                                          'url': watchUrl,
                                          'title':
                                              '${detail.name} S$season:E$episode',
                                        },
                                      );
                                      context.push(routeUri.toString());
                                    }
                                  },
                                  icon: const Icon(Icons.play_arrow_rounded),
                                  label: const Text('Watch Episode'),
                                  style: FilledButton.styleFrom(
                                    backgroundColor: AppColors.primary,
                                    foregroundColor: AppColors.background,
                                    minimumSize: const Size.fromHeight(52),
                                  ),
                                ),
                              ],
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
                                            .map((s) => ContentCard.tvShow(s))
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
              onRetry: () => ref.invalidate(tvDetailProvider(widget.tvId)),
            ),
          ),
    );
  }

  String? _buildSubtitle(TVShowDetail detail) {
    final parts = <String>[];
    final year = DateText.year(detail.firstAirDate);
    if (year != null) parts.add(year);
    if (detail.numberOfSeasons > 0) {
      parts.add('${detail.numberOfSeasons} Seasons');
    }
    if (detail.numberOfEpisodes > 0) {
      parts.add('${detail.numberOfEpisodes} Episodes');
    }
    return parts.isNotEmpty ? parts.join(' · ') : null;
  }
}
