import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:mangabuddy/core/models/tv_show.dart';
import 'package:mangabuddy/core/utils/image_url_builder.dart';
import 'package:mangabuddy/features/ads/providers/ads_providers.dart';
import 'package:mangabuddy/shared/widgets/rating_badge.dart';

class TvHeroCarouselItem extends ConsumerWidget {
  final TVShow tvShow;

  const TvHeroCarouselItem({super.key, required this.tvShow});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final imageUrl = ImageUrlBuilder.backdrop(tvShow.backdropPath);

    return GestureDetector(
      onTap: () async {
        try {
          final adService = await ref.read(adServiceProvider.future);
          await adService.onMeaningfulAction();
        } catch (_) {}
        if (context.mounted) context.push('/tvcat/detail/${tvShow.id}');
      },
      child: Stack(
        fit: StackFit.expand,
        children: [
          imageUrl == null
              ? Container(
                color: Colors.grey[900],
                child: const Icon(Icons.broken_image, color: Colors.white54),
              )
              : CachedNetworkImage(
                imageUrl: imageUrl,
                fit: BoxFit.cover,
                placeholder:
                    (context, url) => Container(color: Colors.grey[900]),
                errorWidget:
                    (context, url, error) => Container(
                      color: Colors.grey[900],
                      child: const Icon(
                        Icons.broken_image,
                        color: Colors.white54,
                      ),
                    ),
              ),
          Container(
            decoration: const BoxDecoration(
              gradient: LinearGradient(
                begin: Alignment.topCenter,
                end: Alignment.bottomCenter,
                colors: [Colors.transparent, Colors.black87],
              ),
            ),
          ),
          Positioned(
            left: 16,
            bottom: 24,
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  tvShow.name,
                  style: const TextStyle(
                    color: Colors.white,
                    fontSize: 20,
                    fontWeight: FontWeight.bold,
                  ),
                ),
                const SizedBox(height: 6),
                RatingBadge(rating: tvShow.voteAverage),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
