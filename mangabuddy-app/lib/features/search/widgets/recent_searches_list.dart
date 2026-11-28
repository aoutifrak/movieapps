import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:mangabuddy/features/search/data/recent_searches_service.dart';

class RecentSearchesList extends ConsumerWidget {
  final ValueChanged<String> onQuerySelected;

  const RecentSearchesList({super.key, required this.onQuerySelected});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final recentService = ref.watch(recentSearchesProvider);
    final searches = recentService.getRecentSearches();

    if (searches.isEmpty) return const SizedBox.shrink();

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Padding(
          padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text(
                'Recent Searches',
                style: Theme.of(context).textTheme.titleSmall?.copyWith(
                  color: Theme.of(
                    context,
                  ).colorScheme.onSurface.withValues(alpha: 0.7),
                ),
              ),
              TextButton(
                onPressed: () {
                  recentService.clearAll();
                  ref.invalidate(recentSearchesProvider);
                },
                child: const Text('Clear'),
              ),
            ],
          ),
        ),
        Expanded(
          child: ListView.separated(
            itemCount: searches.length,
            separatorBuilder: (_, __) => const Divider(height: 1, indent: 16),
            itemBuilder: (context, index) {
              return ListTile(
                leading: const Icon(Icons.history_rounded),
                title: Text(searches[index]),
                onTap: () => onQuerySelected(searches[index]),
              );
            },
          ),
        ),
      ],
    );
  }
}
