import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:mangabuddy/core/models/movie.dart';
import 'package:mangabuddy/core/theme/app_colors.dart';
import 'package:mangabuddy/core/utils/image_url_builder.dart';
import 'package:mangabuddy/features/ads/providers/ads_providers.dart';
import 'package:mangabuddy/shared/widgets/rating_badge.dart';

class HeroCarouselItem extends ConsumerWidget {
  final Movie movie;

  const HeroCarouselItem({super.key, required this.movie});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final imageUrl = ImageUrlBuilder.backdrop(movie.backdropPath);

    return GestureDetector(
      onTap: () async {
        try {
          final adService = await ref.read(adServiceProvider.future);
          await adService.onMeaningfulAction();
        } catch (_) {}
        if (context.mounted) context.push('/movies/detail/${movie.id}');
      },
      child: Stack(
        fit: StackFit.expand,
        children: [
          imageUrl == null
              ? Container(
                color: AppColors.surface,
                child: const Icon(
                  Icons.broken_image,
                  color: AppColors.textSecondary,
                ),
              )
              : CachedNetworkImage(
                imageUrl: imageUrl,
                fit: BoxFit.cover,
                placeholder:
                    (context, url) => Container(color: AppColors.surface),
                errorWidget:
                    (context, url, error) => Container(
                      color: AppColors.surface,
                      child: const Icon(
                        Icons.broken_image,
                        color: AppColors.textSecondary,
                      ),
                    ),
              ),
          Container(
            decoration: BoxDecoration(
              gradient: LinearGradient(
                begin: Alignment.topRight,
                end: Alignment.bottomLeft,
                colors: [
                  Colors.transparent,
                  AppColors.background.withValues(alpha: 0.42),
                  AppColors.background.withValues(alpha: 0.92),
                ],
              ),
            ),
          ),
          Positioned(
            top: 18,
            left: 18,
            child: Container(
              padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 6),
              decoration: BoxDecoration(
                color: AppColors.overlay,
                borderRadius: BorderRadius.circular(999),
                border: Border.all(
                  color: AppColors.textPrimary.withValues(alpha: 0.14),
                ),
              ),
              child: const Text(
                'TRENDING NOW',
                style: TextStyle(
                  color: AppColors.textPrimary,
                  fontSize: 10,
                  fontWeight: FontWeight.w800,
                  letterSpacing: 0.8,
                ),
              ),
            ),
          ),
          Positioned(
            left: 20,
            right: 20,
            bottom: 54,
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  movie.title,
                  maxLines: 2,
                  overflow: TextOverflow.ellipsis,
                  style: Theme.of(context).textTheme.titleLarge?.copyWith(
                    fontSize: 28,
                    fontWeight: FontWeight.w800,
                    color: AppColors.textPrimary,
                    height: 1.05,
                  ),
                ),
                const SizedBox(height: 12),
                Row(
                  children: [
                    RatingBadge(rating: movie.voteAverage),
                    const SizedBox(width: 10),
                    const Text(
                      'Tap for details',
                      style: TextStyle(
                        color: AppColors.textSecondary,
                        fontSize: 12,
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                  ],
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
