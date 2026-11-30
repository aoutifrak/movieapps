import 'package:flutter/material.dart';
import 'package:nineanime/features/search/providers/search_providers.dart';

class SearchFilterTabs extends StatelessWidget {
  final SearchFilter currentFilter;
  final ValueChanged<SearchFilter> onFilterChanged;
  final bool moviesEnabled;
  final bool seriesEnabled;

  const SearchFilterTabs({
    super.key,
    required this.currentFilter,
    required this.onFilterChanged,
    this.moviesEnabled = true,
    this.seriesEnabled = true,
  });

  @override
  Widget build(BuildContext context) {
    final items = [
      (SearchFilter.all, 'All'),
      if (moviesEnabled) (SearchFilter.movies, 'Anime Movies'),
      if (seriesEnabled) (SearchFilter.tv, 'Anime Series'),
      (SearchFilter.people, 'People'),
    ];

    return SingleChildScrollView(
      scrollDirection: Axis.horizontal,
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
      child: Row(
        children:
            items.map((item) {
              final (filter, label) = item;
              final isSelected = currentFilter == filter;
              return Padding(
                padding: const EdgeInsets.only(right: 8),
                child: ChoiceChip(
                  label: Text(label),
                  selected: isSelected,
                  onSelected: (_) => onFilterChanged(filter),
                ),
              );
            }).toList(),
      ),
    );
  }
}
