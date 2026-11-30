import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:nineanime/core/monitoring/monitoring_service.dart';
import 'package:nineanime/features/ads/providers/ads_providers.dart';
import 'package:nineanime/features/ads/widgets/banner_ad_widget.dart';
import 'package:nineanime/features/ads/widgets/native_ad_widget.dart';
import 'package:nineanime/features/home/widgets/content_card.dart';
import 'package:nineanime/features/home/widgets/content_row.dart';
import 'package:nineanime/features/home/widgets/content_row_skeleton.dart';
import 'package:nineanime/features/home/widgets/hero_carousel.dart';
import 'package:nineanime/features/home/widgets/hero_skeleton.dart';
import 'package:nineanime/features/home/widgets/section_error.dart';
import 'package:nineanime/features/tv/providers/tv_home_providers.dart';
import 'package:nineanime/features/tv/widgets/tv_hero_carousel_item.dart';
import 'package:nineanime/shared/widgets/feature_disabled_screen.dart';
import 'package:nineanime/core/config/remote_app_config_provider.dart';

class TvHomeScreen extends ConsumerStatefulWidget {
  const TvHomeScreen({super.key});

  @override
  ConsumerState<TvHomeScreen> createState() => _TvHomeScreenState();
}

class _TvHomeScreenState extends ConsumerState<TvHomeScreen> {
  @override
  void initState() {
    super.initState();
    MonitoringService.logScreenView('tv_home');
  }

  Future<void> _onRefresh() async {
    ref.invalidate(trendingTVProvider);
    ref.invalidate(popularTVProvider);
    ref.invalidate(topRatedTVProvider);
    ref.invalidate(airingTodayTVProvider);
    ref.invalidate(onTheAirTVProvider);
    await ref.read(trendingTVProvider.future);
  }

  @override
  Widget build(BuildContext context) {
    if (!ref.watch(seriesEnabledProvider)) {
      return const FeatureDisabledScreen(feature: 'Anime Series');
    }
    return Scaffold(
      body: RefreshIndicator(
        onRefresh: _onRefresh,
        child: CustomScrollView(
          slivers: [
            SliverToBoxAdapter(
              child: ref
                  .watch(trendingTVProvider)
                  .when(
                    data:
                        (shows) => HeroCarousel(
                          itemCount: shows.length,
                          itemBuilder:
                              (index) =>
                                  TvHeroCarouselItem(tvShow: shows[index]),
                        ),
                    loading: () => const HeroSkeleton(),
                    error:
                        (error, _) => SectionError(
                          errorMessage: error.toString(),
                          onRetry: () => ref.invalidate(trendingTVProvider),
                        ),
                  ),
            ),
            SliverToBoxAdapter(
              child: ref
                  .watch(popularTVProvider)
                  .when(
                    data:
                        (shows) => ContentRow(
                          title: 'Anime Series · Popular',
                          cards:
                              shows.map((s) => ContentCard.tvShow(s)).toList(),
                        ),
                    loading: () => const ContentRowSkeleton(),
                    error:
                        (error, _) => SectionError(
                          errorMessage: error.toString(),
                          onRetry: () => ref.invalidate(popularTVProvider),
                        ),
                  ),
            ),
            SliverToBoxAdapter(
              child: ref
                  .watch(adServiceProvider)
                  .when(
                    data:
                        (service) => NativeAdWidget(
                          adUnitId: service.getNativeAdUnitId(),
                        ),
                    loading: () => const SizedBox.shrink(),
                    error: (_, __) => const SizedBox.shrink(),
                  ),
            ),
            SliverToBoxAdapter(
              child: ref
                  .watch(topRatedTVProvider)
                  .when(
                    data:
                        (shows) => ContentRow(
                          title: 'Anime Series · Top Rated',
                          cards:
                              shows.map((s) => ContentCard.tvShow(s)).toList(),
                        ),
                    loading: () => const ContentRowSkeleton(),
                    error:
                        (error, _) => SectionError(
                          errorMessage: error.toString(),
                          onRetry: () => ref.invalidate(topRatedTVProvider),
                        ),
                  ),
            ),
            SliverToBoxAdapter(
              child: ref
                  .watch(airingTodayTVProvider)
                  .when(
                    data:
                        (shows) => ContentRow(
                          title: 'Anime Series · Airing Today',
                          cards:
                              shows.map((s) => ContentCard.tvShow(s)).toList(),
                        ),
                    loading: () => const ContentRowSkeleton(),
                    error:
                        (error, _) => SectionError(
                          errorMessage: error.toString(),
                          onRetry: () => ref.invalidate(airingTodayTVProvider),
                        ),
                  ),
            ),
            SliverToBoxAdapter(
              child: ref
                  .watch(onTheAirTVProvider)
                  .when(
                    data:
                        (shows) => ContentRow(
                          title: 'Anime Series · On The Air',
                          cards:
                              shows.map((s) => ContentCard.tvShow(s)).toList(),
                        ),
                    loading: () => const ContentRowSkeleton(),
                    error:
                        (error, _) => SectionError(
                          errorMessage: error.toString(),
                          onRetry: () => ref.invalidate(onTheAirTVProvider),
                        ),
                  ),
            ),
            SliverToBoxAdapter(
              child: ref
                  .watch(adServiceProvider)
                  .when(
                    data:
                        (service) => BannerAdWidget(
                          adUnitId: service.getBannerAdUnitId(
                            service.config.admobBannerHome,
                          ),
                        ),
                    loading: () => const SizedBox.shrink(),
                    error: (_, __) => const SizedBox.shrink(),
                  ),
            ),
          ],
        ),
      ),
    );
  }
}
