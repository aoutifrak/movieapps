import 'package:flutter/material.dart';
import 'package:mangabuddy/core/models/genre.dart';
import 'package:mangabuddy/core/theme/app_colors.dart';
import 'package:mangabuddy/shared/widgets/rating_badge.dart';

class DetailHeader extends StatelessWidget {
  final String title;
  final String? subtitle;
  final num rating;
  final int voteCount;
  final List<Genre> genres;
  final String? overview;

  const DetailHeader({
    super.key,
    required this.title,
    this.subtitle,
    required this.rating,
    required this.voteCount,
    required this.genres,
    this.overview,
  });

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.fromLTRB(20, 22, 20, 8),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(title, style: Theme.of(context).textTheme.headlineLarge),
          if (subtitle != null) ...[
            const SizedBox(height: 6),
            Text(
              subtitle!,
              style: Theme.of(
                context,
              ).textTheme.bodyMedium?.copyWith(color: AppColors.textSecondary),
            ),
          ],
          const SizedBox(height: 14),
          Row(
            children: [
              const Icon(
                Icons.star_rounded,
                color: AppColors.primary,
                size: 18,
              ),
              const SizedBox(width: 5),
              RatingBadge(rating: rating),
              const SizedBox(width: 8),
              Text(
                '${_compactCount(voteCount)} ratings',
                style: Theme.of(context).textTheme.labelLarge?.copyWith(
                  color: AppColors.textSecondary,
                ),
              ),
            ],
          ),
          if (genres.isNotEmpty) ...[
            const SizedBox(height: 14),
            Wrap(
              spacing: 6,
              runSpacing: 4,
              children:
                  genres
                      .map(
                        (g) => Chip(
                          label: Text(
                            g.name,
                            style: const TextStyle(
                              color: AppColors.textSecondary,
                              fontSize: 12,
                              fontWeight: FontWeight.w600,
                            ),
                          ),
                          materialTapTargetSize:
                              MaterialTapTargetSize.shrinkWrap,
                          visualDensity: VisualDensity.compact,
                        ),
                      )
                      .toList(),
            ),
          ],
          if (overview != null && overview!.isNotEmpty) ...[
            const SizedBox(height: 20),
            const Text(
              'Story',
              style: TextStyle(
                color: AppColors.primary,
                fontSize: 12,
                fontWeight: FontWeight.w800,
                letterSpacing: 1.1,
              ),
            ),
            const SizedBox(height: 7),
            Text(
              overview!,
              style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                color: AppColors.textPrimary.withValues(alpha: 0.82),
                height: 1.55,
              ),
            ),
          ],
        ],
      ),
    );
  }

  String _compactCount(int count) {
    if (count >= 1000000) return '${(count / 1000000).toStringAsFixed(1)}M';
    if (count >= 1000) return '${(count / 1000).toStringAsFixed(1)}K';
    return '$count';
  }
}
