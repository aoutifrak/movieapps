import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/material.dart';
import 'package:mangabuddy/core/theme/app_colors.dart';
import 'package:mangabuddy/core/utils/image_url_builder.dart';

class DetailHeroBackground extends StatelessWidget {
  final String? backdropPath;
  final String? posterPath;

  const DetailHeroBackground({super.key, this.backdropPath, this.posterPath});

  @override
  Widget build(BuildContext context) {
    final backdropUrl = ImageUrlBuilder.backdrop(backdropPath);
    final posterUrl = ImageUrlBuilder.poster(posterPath, size: 'w185');

    return Stack(
      fit: StackFit.expand,
      children: [
        if (backdropUrl != null)
          CachedNetworkImage(
            imageUrl: backdropUrl,
            fit: BoxFit.cover,
            color: AppColors.background.withValues(alpha: 0.38),
            colorBlendMode: BlendMode.darken,
            placeholder: (_, __) => const ColoredBox(color: AppColors.surface),
            errorWidget:
                (_, __, ___) => const ColoredBox(
                  color: AppColors.surface,
                  child: Icon(
                    Icons.broken_image_outlined,
                    color: AppColors.textSecondary,
                  ),
                ),
          )
        else
          const ColoredBox(color: AppColors.surface),
        const ColoredBox(color: Color(0x800F100C)),
        if (posterUrl != null)
          Positioned(
            left: 20,
            bottom: 18,
            child: ClipRRect(
              borderRadius: BorderRadius.circular(10),
              child: CachedNetworkImage(
                imageUrl: posterUrl,
                height: 148,
                width: 99,
                fit: BoxFit.cover,
                errorWidget: (_, __, ___) => const SizedBox.shrink(),
              ),
            ),
          ),
      ],
    );
  }
}
