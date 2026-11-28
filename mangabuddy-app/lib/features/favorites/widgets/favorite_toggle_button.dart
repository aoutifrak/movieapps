import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:mangabuddy/core/models/favorite_item.dart';
import 'package:mangabuddy/core/monitoring/monitoring_service.dart';
import 'package:mangabuddy/features/ads/providers/ads_providers.dart';
import 'package:mangabuddy/features/favorites/providers/favorites_providers.dart';

class FavoriteToggleButton extends ConsumerWidget {
  final int id;
  final String type;
  final String title;
  final String? posterPath;

  const FavoriteToggleButton({
    super.key,
    required this.id,
    required this.type,
    required this.title,
    this.posterPath,
  });

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final isFav = ref.watch(isFavoriteProvider((type, id)));

    return IconButton(
      icon: Icon(
        isFav ? Icons.favorite : Icons.favorite_border,
        color: isFav ? Colors.red : null,
      ),
      onPressed: () async {
        final service = ref.read(favoritesServiceProvider);
        final item = FavoriteItem(
          id: id,
          type: type,
          title: title,
          posterPath: posterPath,
          addedAt: DateTime.now(),
        );
        final nowFavorited = await service.toggleFavorite(item);
        await MonitoringService.logEvent(
          'favorite_toggled',
          parameters: {
            'content_type': type,
            'action': nowFavorited ? 'add' : 'remove',
          },
        );
        // A completed favorite toggle is a meaningful action. The ad service
        // enforces the server-provided frequency and cooldown before showing.
        try {
          final adService = await ref.read(adServiceProvider.future);
          await adService.onMeaningfulAction();
        } catch (_) {
          // Ads must never block the completed favorite action.
        }
        ref.invalidate(isFavoriteProvider((type, id)));
        ref.invalidate(favoriteMoviesProvider);
        ref.invalidate(favoriteTVShowsProvider);
        if (context.mounted) {
          ScaffoldMessenger.of(context).showSnackBar(
            SnackBar(
              content: Text(
                nowFavorited ? 'Added to favorites' : 'Removed from favorites',
              ),
            ),
          );
        }
      },
    );
  }
}
