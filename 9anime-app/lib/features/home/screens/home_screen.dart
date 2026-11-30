import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:nineanime/core/theme/app_colors.dart';
import 'package:nineanime/core/utils/image_url_builder.dart';
import 'package:nineanime/core/monitoring/monitoring_service.dart';
import 'package:nineanime/features/ads/providers/ads_providers.dart';
import 'package:nineanime/features/ads/widgets/banner_ad_widget.dart';
import 'package:nineanime/features/ads/widgets/native_ad_widget.dart';
import 'package:nineanime/features/favorites/providers/favorites_providers.dart';
import 'package:nineanime/features/home/providers/home_providers.dart';
import 'package:nineanime/features/home/widgets/content_card.dart';
import 'package:nineanime/features/home/widgets/content_row.dart';
import 'package:nineanime/features/home/widgets/content_row_skeleton.dart';
import 'package:nineanime/features/home/widgets/hero_carousel.dart';
import 'package:nineanime/features/home/widgets/hero_carousel_item.dart';
import 'package:nineanime/features/home/widgets/hero_skeleton.dart';
import 'package:nineanime/features/home/widgets/section_error.dart';
import 'package:nineanime/features/home/widgets/section_header.dart';
import 'package:nineanime/shared/widgets/feature_disabled_screen.dart';
import 'package:nineanime/core/config/remote_app_config_provider.dart';

class HomeScreen extends ConsumerStatefulWidget {
  const HomeScreen({super.key});

  @override
  ConsumerState<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends ConsumerState<HomeScreen> {
  @override
  void initState() {
    super.initState();
    MonitoringService.logScreenView('home');
  }

  Future<void> _onRefresh() async {
    ref.invalidate(trendingMoviesProvider);
    ref.invalidate(popularMoviesProvider);
    ref.invalidate(topRatedMoviesProvider);
    ref.invalidate(upcomingMoviesProvider);
    ref.invalidate(nowPlayingMoviesProvider);
    await ref.read(trendingMoviesProvider.future);
  }

  Widget _buildHomeHeader() {
    final textTheme = Theme.of(context).textTheme;
    return Padding(
      padding: const EdgeInsets.fromLTRB(20, 18, 20, 18),
      child: Container(
        padding: const EdgeInsets.all(18),
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(28),
          border: Border.all(color: AppColors.border),
          gradient: const LinearGradient(
            begin: Alignment.topLeft,
            end: Alignment.bottomRight,
            colors: [AppColors.card, AppColors.surface],
          ),
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                Container(
                  padding: const EdgeInsets.symmetric(
                    horizontal: 10,
                    vertical: 6,
                  ),
                  decoration: BoxDecoration(
                    color: AppColors.primary,
                    borderRadius: BorderRadius.circular(999),
                  ),
                  child: const Text(
                    'TONIGHT',
                    style: TextStyle(
                      color: AppColors.background,
                      fontSize: 10,
                      fontWeight: FontWeight.w900,
                      letterSpacing: 0.8,
                    ),
                  ),
                ),
                const Spacer(),
                const Icon(
                  Icons.wb_twilight,
                  color: AppColors.secondary,
                  size: 22,
                ),
              ],
            ),
            const SizedBox(height: 16),
            Text(
              'Find something worth watching.',
              style: textTheme.headlineLarge?.copyWith(
                fontSize: 32,
                fontWeight: FontWeight.w900,
                letterSpacing: -1.1,
                height: 1.02,
              ),
            ),
            const SizedBox(height: 8),
            Text(
              'Curated anime movie and series picks without the endless carousel noise.',
              style: textTheme.bodyMedium?.copyWith(
                color: AppColors.textSecondary,
                fontSize: 14,
                height: 1.35,
              ),
            ),
            const SizedBox(height: 16),
            const Row(
              children: [
                _HeaderChip(label: 'Trailers'),
                SizedBox(width: 8),
                _HeaderChip(label: 'Ratings'),
                SizedBox(width: 8),
                _HeaderChip(label: 'Cast'),
              ],
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildHomeScroll() {
    return RefreshIndicator(
      color: AppColors.primary,
      backgroundColor: AppColors.surface,
      onRefresh: _onRefresh,
      child: CustomScrollView(
        slivers: [
          SliverToBoxAdapter(child: _buildHomeHeader()),
          SliverToBoxAdapter(
            child: ref
                .watch(trendingMoviesProvider)
                .when(
                  data:
                      (movies) => HeroCarousel(
                        itemCount: movies.length,
                        itemBuilder:
                            (index) => HeroCarouselItem(movie: movies[index]),
                      ),
                  loading: () => const HeroSkeleton(),
                  error:
                      (error, _) => SectionError(
                        errorMessage: error.toString(),
                        onRetry: () => ref.invalidate(trendingMoviesProvider),
                      ),
                ),
          ),
          SliverToBoxAdapter(
            child: ref
                .watch(adServiceProvider)
                .when(
                  data:
                      (service) =>
                          NativeAdWidget(adUnitId: service.getNativeAdUnitId()),
                  loading: () => const SizedBox.shrink(),
                  error: (_, __) => const SizedBox.shrink(),
                ),
          ),
          SliverToBoxAdapter(child: _buildRecentlyViewed(ref)),
          SliverToBoxAdapter(
            child: ref
                .watch(popularMoviesProvider)
                .when(
                  data:
                      (movies) => ContentRow(
                        title: 'Anime Movies · Popular',
                        cards: movies.map((m) => ContentCard.movie(m)).toList(),
                      ),
                  loading: () => const ContentRowSkeleton(),
                  error:
                      (error, _) => SectionError(
                        errorMessage: error.toString(),
                        onRetry: () => ref.invalidate(popularMoviesProvider),
                      ),
                ),
          ),
          SliverToBoxAdapter(
            child: ref
                .watch(topRatedMoviesProvider)
                .when(
                  data:
                      (movies) => ContentRow(
                        title: 'Anime Movies · Top Rated',
                        cards: movies.map((m) => ContentCard.movie(m)).toList(),
                      ),
                  loading: () => const ContentRowSkeleton(),
                  error:
                      (error, _) => SectionError(
                        errorMessage: error.toString(),
                        onRetry: () => ref.invalidate(topRatedMoviesProvider),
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
          SliverToBoxAdapter(
            child: ref
                .watch(upcomingMoviesProvider)
                .when(
                  data:
                      (movies) => ContentRow(
                        title: 'Anime Movies · Upcoming',
                        cards: movies.map((m) => ContentCard.movie(m)).toList(),
                      ),
                  loading: () => const ContentRowSkeleton(),
                  error:
                      (error, _) => SectionError(
                        errorMessage: error.toString(),
                        onRetry: () => ref.invalidate(upcomingMoviesProvider),
                      ),
                ),
          ),
          SliverToBoxAdapter(
            child: ref
                .watch(nowPlayingMoviesProvider)
                .when(
                  data:
                      (movies) => ContentRow(
                        title: 'Anime Movies · Latest',
                        cards: movies.map((m) => ContentCard.movie(m)).toList(),
                      ),
                  loading: () => const ContentRowSkeleton(),
                  error:
                      (error, _) => SectionError(
                        errorMessage: error.toString(),
                        onRetry: () => ref.invalidate(nowPlayingMoviesProvider),
                      ),
                ),
          ),
        ],
      ),
    );
  }

  Widget? _buildRecentlyViewed(WidgetRef ref) {
    final textTheme = Theme.of(context).textTheme;
    final items = ref.watch(recentlyViewedProvider);
    if (items.isEmpty) return null;
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const SectionHeader(title: 'Recently Viewed'),
        SizedBox(
          height: 240,
          child: ListView.separated(
            scrollDirection: Axis.horizontal,
            padding: const EdgeInsets.symmetric(horizontal: 16),
            itemCount: items.length,
            separatorBuilder: (_, __) => const SizedBox(width: 12),
            itemBuilder: (context, index) {
              final item = items[index];
              final routePath =
                  item.type == 'movie'
                      ? '/movies/detail/${item.id}'
                      : '/tvcat/detail/${item.id}';
              final imageUrl = ImageUrlBuilder.poster(item.posterPath);
              return SizedBox(
                width: 130,
                child: GestureDetector(
                  onTap: () async {
                    try {
                      final adService = await ref.read(
                        adServiceProvider.future,
                      );
                      await adService.onMeaningfulAction();
                    } catch (_) {}
                    if (context.mounted) context.push(routePath);
                  },
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Expanded(
                        child: ClipRRect(
                          borderRadius: BorderRadius.circular(12),
                          child:
                              imageUrl != null
                                  ? CachedNetworkImage(
                                    imageUrl: imageUrl,
                                    fit: BoxFit.cover,
                                    placeholder:
                                        (_, __) => Container(
                                          color: AppColors.surfaceElevated,
                                          child: const Center(
                                            child: CircularProgressIndicator(
                                              strokeWidth: 2,
                                            ),
                                          ),
                                        ),
                                    errorWidget:
                                        (_, __, ___) => Container(
                                          color: AppColors.surfaceElevated,
                                          child: const Icon(
                                            Icons.movie,
                                            color: AppColors.textSecondary,
                                          ),
                                        ),
                                  )
                                  : Container(
                                    color: AppColors.surfaceElevated,
                                    child: const Icon(
                                      Icons.movie,
                                      color: AppColors.textSecondary,
                                    ),
                                  ),
                        ),
                      ),
                      const SizedBox(height: 6),
                      Text(
                        item.title,
                        maxLines: 2,
                        overflow: TextOverflow.ellipsis,
                        style: textTheme.bodyMedium?.copyWith(
                          color: AppColors.textPrimary,
                          fontSize: 13,
                          fontWeight: FontWeight.w600,
                        ),
                      ),
                      const SizedBox(height: 4),
                      Text(
                        item.type == 'movie' ? 'Anime Movie' : 'Anime Series',
                        style: textTheme.labelLarge?.copyWith(
                          color: AppColors.textSecondary,
                          fontSize: 11,
                          fontWeight: FontWeight.w500,
                        ),
                      ),
                    ],
                  ),
                ),
              );
            },
          ),
        ),
      ],
    );
  }

  @override
  Widget build(BuildContext context) {
    if (!ref.watch(moviesEnabledProvider)) {
      return const FeatureDisabledScreen(feature: 'Movies');
    }
    return Scaffold(
      body: Container(
        decoration: const BoxDecoration(
          gradient: LinearGradient(
            begin: Alignment.topCenter,
            end: Alignment.bottomCenter,
            colors: [Color(0xFF19170F), AppColors.background],
          ),
        ),
        child: _buildHomeScroll(),
      ),
    );
  }
}

class _HeaderChip extends StatelessWidget {
  final String label;

  const _HeaderChip({required this.label});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 7),
      decoration: BoxDecoration(
        color: AppColors.surfaceElevated,
        borderRadius: BorderRadius.circular(999),
        border: Border.all(color: AppColors.border),
      ),
      child: Text(
        label,
        style: const TextStyle(
          color: AppColors.textPrimary,
          fontSize: 12,
          fontWeight: FontWeight.w700,
        ),
      ),
    );
  }
}
