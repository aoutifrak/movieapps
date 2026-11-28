import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:mangabuddy/core/config/remote_app_config_provider.dart';
import 'package:mangabuddy/core/models/favorite_item.dart';
import 'package:mangabuddy/core/utils/image_url_builder.dart';
import 'package:mangabuddy/features/ads/providers/ads_providers.dart';
import 'package:mangabuddy/features/favorites/providers/favorites_providers.dart';
import 'package:mangabuddy/features/favorites/widgets/favorites_empty_state.dart';

class FavoritesScreen extends ConsumerWidget {
  const FavoritesScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final moviesEnabled = ref.watch(moviesEnabledProvider);
    final seriesEnabled = ref.watch(seriesEnabledProvider);
    final tabs = <({String label, Provider<List<FavoriteItem>> provider})>[
      if (moviesEnabled) (label: 'Movies', provider: favoriteMoviesProvider),
      if (seriesEnabled) (label: 'Series', provider: favoriteTVShowsProvider),
    ];
    if (tabs.isEmpty) {
      return const FavoritesEmptyState();
    }
    return DefaultTabController(
      length: tabs.length,
      child: Scaffold(
        appBar: AppBar(
          title: const Text('Favorites'),
          bottom: TabBar(tabs: [for (final tab in tabs) Tab(text: tab.label)]),
        ),
        body: TabBarView(
          children: [
            for (final tab in tabs) _FavoritesTab(provider: tab.provider),
          ],
        ),
      ),
    );
  }
}

class _FavoritesTab extends ConsumerWidget {
  final Provider<List<FavoriteItem>> provider;

  const _FavoritesTab({required this.provider});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final items = ref.watch(provider);
    if (items.isEmpty) return const FavoritesEmptyState();
    return GridView.builder(
      padding: const EdgeInsets.all(16),
      gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
        crossAxisCount: 3,
        crossAxisSpacing: 12,
        mainAxisSpacing: 12,
        childAspectRatio: 0.67,
      ),
      itemCount: items.length,
      itemBuilder: (context, index) {
        final item = items[index];
        final routePath =
            item.type == 'movie'
                ? '/movies/detail/${item.id}'
                : '/tvcat/detail/${item.id}';
        final imageUrl = ImageUrlBuilder.poster(item.posterPath);
        return GestureDetector(
          onTap: () async {
            try {
              final adService = await ref.read(adServiceProvider.future);
              await adService.onMeaningfulAction();
            } catch (_) {}
            if (context.mounted) context.push(routePath);
          },
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Expanded(
                child: ClipRRect(
                  borderRadius: BorderRadius.circular(8),
                  child:
                      imageUrl != null
                          ? CachedNetworkImage(
                            imageUrl: imageUrl,
                            fit: BoxFit.cover,
                            placeholder:
                                (_, __) => const Center(
                                  child: CircularProgressIndicator(
                                    strokeWidth: 2,
                                  ),
                                ),
                            errorWidget:
                                (_, __, ___) => const Icon(
                                  Icons.movie,
                                  color: Colors.white54,
                                ),
                          )
                          : const Icon(Icons.movie, color: Colors.white54),
                ),
              ),
              const SizedBox(height: 4),
              Text(item.title, maxLines: 2, overflow: TextOverflow.ellipsis),
            ],
          ),
        );
      },
    );
  }
}
