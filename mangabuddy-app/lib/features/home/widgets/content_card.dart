import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:mangabuddy/core/models/movie.dart';
import 'package:mangabuddy/core/models/tv_show.dart';
import 'package:mangabuddy/core/monitoring/monitoring_service.dart';
import 'package:mangabuddy/core/theme/app_colors.dart';
import 'package:mangabuddy/core/utils/date_text.dart';
import 'package:mangabuddy/core/utils/image_url_builder.dart';
import 'package:mangabuddy/features/ads/providers/ads_providers.dart';
import 'package:mangabuddy/shared/widgets/rating_badge.dart';

class ContentCard extends ConsumerWidget {
  final int id;
  final String? posterPath;
  final String title;
  final String? year;
  final num rating;
  final String routePath;

  const ContentCard({
    super.key,
    required this.id,
    this.posterPath,
    required this.title,
    this.year,
    required this.rating,
    required this.routePath,
  });

  factory ContentCard.movie(Movie movie) {
    return ContentCard(
      id: movie.id,
      posterPath: movie.posterPath,
      title: movie.title,
      year: _yearFromDate(movie.releaseDate),
      rating: movie.voteAverage,
      routePath: '/movies/detail/${movie.id}',
    );
  }

  factory ContentCard.tvShow(TVShow tvShow) {
    return ContentCard(
      id: tvShow.id,
      posterPath: tvShow.posterPath,
      title: tvShow.name,
      year: _yearFromDate(tvShow.firstAirDate),
      rating: tvShow.voteAverage,
      routePath: '/tvcat/detail/${tvShow.id}',
    );
  }

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final textTheme = Theme.of(context).textTheme;
    final imageUrl = ImageUrlBuilder.poster(posterPath);

    return GestureDetector(
      onTap: () async {
        await MonitoringService.logEvent(
          'content_opened',
          parameters: {
            'content_type': routePath.startsWith('/movies') ? 'movie' : 'tv',
            'content_id': id.toString(),
          },
        );
        try {
          final adService = await ref.read(adServiceProvider.future);
          await adService.onMeaningfulAction();
        } catch (_) {}
        if (context.mounted) context.push(routePath);
      },
      child: SizedBox(
        width: 138,
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Container(
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(16),
                border: Border.all(
                  color: AppColors.border.withValues(alpha: 0.7),
                ),
                boxShadow: [
                  BoxShadow(
                    color: AppColors.background.withValues(alpha: 0.5),
                    blurRadius: 18,
                    offset: const Offset(0, 10),
                  ),
                ],
              ),
              child: ClipRRect(
                borderRadius: BorderRadius.circular(15),
                child:
                    imageUrl == null
                        ? Container(
                          height: 207,
                          width: 138,
                          color: AppColors.surfaceElevated,
                          child: const Icon(
                            Icons.movie,
                            color: AppColors.textSecondary,
                          ),
                        )
                        : CachedNetworkImage(
                          imageUrl: imageUrl,
                          height: 207,
                          width: 138,
                          fit: BoxFit.cover,
                          placeholder:
                              (context, url) => Container(
                                color: AppColors.surfaceElevated,
                                child: const Center(
                                  child: CircularProgressIndicator(
                                    strokeWidth: 2,
                                  ),
                                ),
                              ),
                          errorWidget:
                              (context, url, error) => Container(
                                color: AppColors.surfaceElevated,
                                child: const Icon(
                                  Icons.movie,
                                  color: AppColors.textSecondary,
                                ),
                              ),
                        ),
              ),
            ),
            const SizedBox(height: 9),
            Text(
              title,
              maxLines: 2,
              overflow: TextOverflow.ellipsis,
              style: textTheme.bodyMedium?.copyWith(
                color: AppColors.textPrimary,
                fontSize: 13,
                fontWeight: FontWeight.w600,
              ),
            ),
            const SizedBox(height: 4),
            Row(
              children: [
                if (year != null)
                  Text(
                    year!,
                    style: textTheme.labelLarge?.copyWith(
                      color: AppColors.textSecondary,
                      fontSize: 11,
                      fontWeight: FontWeight.w500,
                    ),
                  ),
                const Spacer(),
                RatingBadge(rating: rating),
              ],
            ),
          ],
        ),
      ),
    );
  }
}

String? _yearFromDate(String? date) {
  return DateText.year(date);
}
