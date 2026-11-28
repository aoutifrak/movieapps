import 'package:flutter/material.dart';
import 'package:mangabuddy/core/models/genre.dart';

class GenreChipRow extends StatelessWidget {
  final List<Genre> genres;
  final int? selectedGenreId;
  final void Function(int?) onGenreSelected;

  const GenreChipRow({
    super.key,
    required this.genres,
    this.selectedGenreId,
    required this.onGenreSelected,
  });

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      height: 48,
      child: ListView.builder(
        scrollDirection: Axis.horizontal,
        padding: const EdgeInsets.symmetric(horizontal: 16),
        itemCount: 1 + genres.length,
        itemBuilder: (context, index) {
          if (index == 0) {
            return Padding(
              padding: const EdgeInsets.only(right: 8),
              child: ChoiceChip(
                label: const Text('All'),
                selected: selectedGenreId == null,
                onSelected: (_) => onGenreSelected(null),
              ),
            );
          }
          final genre = genres[index - 1];
          return Padding(
            padding: const EdgeInsets.only(right: 8),
            child: ChoiceChip(
              label: Text(genre.name),
              selected: selectedGenreId == genre.id,
              onSelected: (_) => onGenreSelected(genre.id),
            ),
          );
        },
      ),
    );
  }
}
