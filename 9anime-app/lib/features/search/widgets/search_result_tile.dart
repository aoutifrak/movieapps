import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:nineanime/core/models/search_result.dart';
import 'package:nineanime/core/utils/date_text.dart';
import 'package:nineanime/core/utils/image_url_builder.dart';
import 'package:nineanime/features/ads/providers/ads_providers.dart';

class SearchResultTile extends ConsumerWidget {
  final SearchResult result;

  const SearchResultTile({super.key, required this.result});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    return result.when(
      movie: (id, title, posterPath, releaseDate, voteAverage, overview) {
        return _buildListTile(
          context,
          ref,
          imageUrl: ImageUrlBuilder.poster(posterPath, size: 'w92'),
          title: title,
          subtitle: _formatSubtitle(releaseDate, voteAverage),
          badgeLabel: 'Anime Movie',
          badgeColor: Colors.blue,
          onTap: () async {
            try {
              final adService = await ref.read(adServiceProvider.future);
              await adService.onMeaningfulAction();
            } catch (_) {}
            if (context.mounted) context.push('/movies/detail/$id');
          },
        );
      },
      tv: (id, name, posterPath, firstAirDate, voteAverage, overview) {
        return _buildListTile(
          context,
          ref,
          imageUrl: ImageUrlBuilder.poster(posterPath, size: 'w92'),
          title: name,
          subtitle: _formatSubtitle(firstAirDate, voteAverage),
          badgeLabel: 'Anime Series',
          badgeColor: Colors.green,
          onTap: () async {
            try {
              final adService = await ref.read(adServiceProvider.future);
              await adService.onMeaningfulAction();
            } catch (_) {}
            if (context.mounted) context.push('/tvcat/detail/$id');
          },
        );
      },
      person: (id, name, profilePath, knownForDepartment) {
        return _buildListTile(
          context,
          ref,
          imageUrl: ImageUrlBuilder.profile(profilePath, size: 'w92'),
          title: name,
          subtitle: knownForDepartment ?? '',
          badgeLabel: 'Person',
          badgeColor: Colors.orange,
          isPerson: true,
          onTap: () {
            ScaffoldMessenger.of(context).showSnackBar(
              const SnackBar(content: Text('Person details coming soon')),
            );
          },
        );
      },
    );
  }

  String _formatSubtitle(String? date, double rating) {
    final year = DateText.year(date) ?? '';
    final ratingStr = rating > 0 ? '\u2605 ${rating.toStringAsFixed(1)}' : '';
    if (year.isEmpty && ratingStr.isEmpty) return '';
    if (year.isEmpty) return ratingStr;
    if (ratingStr.isEmpty) return year;
    return '$year \u00b7 $ratingStr';
  }

  Widget _buildListTile(
    BuildContext context,
    WidgetRef ref, {
    required String? imageUrl,
    required String title,
    required String subtitle,
    required String badgeLabel,
    required Color badgeColor,
    required VoidCallback onTap,
    bool isPerson = false,
  }) {
    return ListTile(
      leading: SizedBox(
        width: 48,
        height: 64,
        child:
            isPerson
                ? CircleAvatar(
                  radius: 24,
                  backgroundImage:
                      imageUrl != null
                          ? CachedNetworkImageProvider(imageUrl)
                          : null,
                  child:
                      imageUrl == null
                          ? const Icon(Icons.person, size: 28)
                          : null,
                )
                : ClipRRect(
                  borderRadius: BorderRadius.circular(4),
                  child:
                      imageUrl != null
                          ? CachedNetworkImage(
                            imageUrl: imageUrl,
                            width: 48,
                            height: 64,
                            fit: BoxFit.cover,
                            placeholder:
                                (_, __) => Container(
                                  color: Colors.grey[850],
                                  child: const Center(
                                    child: SizedBox(
                                      width: 16,
                                      height: 16,
                                      child: CircularProgressIndicator(
                                        strokeWidth: 2,
                                      ),
                                    ),
                                  ),
                                ),
                            errorWidget:
                                (_, __, ___) => Container(
                                  color: Colors.grey[850],
                                  child: const Icon(
                                    Icons.broken_image,
                                    size: 24,
                                  ),
                                ),
                          )
                          : Container(
                            color: Colors.grey[850],
                            child: const Icon(Icons.movie, size: 24),
                          ),
                ),
      ),
      title: Text(title, maxLines: 1, overflow: TextOverflow.ellipsis),
      subtitle:
          subtitle.isNotEmpty
              ? Text(
                subtitle,
                maxLines: 1,
                overflow: TextOverflow.ellipsis,
                style: Theme.of(context).textTheme.bodySmall?.copyWith(
                  color: Theme.of(
                    context,
                  ).colorScheme.onSurface.withValues(alpha: 0.6),
                ),
              )
              : null,
      trailing: Container(
        padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 2),
        decoration: BoxDecoration(
          color: badgeColor.withValues(alpha: 0.2),
          borderRadius: BorderRadius.circular(4),
        ),
        child: Text(
          badgeLabel,
          style: TextStyle(
            fontSize: 11,
            color: badgeColor,
            fontWeight: FontWeight.w600,
          ),
        ),
      ),
      onTap: onTap,
    );
  }
}
