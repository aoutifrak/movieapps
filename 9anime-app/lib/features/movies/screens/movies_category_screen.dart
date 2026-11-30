import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:nineanime/core/config/remote_app_config_provider.dart';
import 'package:nineanime/shared/widgets/feature_disabled_screen.dart';
import 'package:nineanime/features/home/widgets/content_card.dart';
import 'package:nineanime/features/movies/data/movies_repository.dart';
import 'package:nineanime/features/movies/providers/genre_providers.dart';
import 'package:nineanime/features/movies/providers/movies_providers.dart';
import 'package:nineanime/features/movies/widgets/genre_chip_row.dart';
import 'package:nineanime/shared/widgets/paginated_grid.dart';

class AnimeCategoryScreen extends ConsumerStatefulWidget {
  final String category;

  const AnimeCategoryScreen({super.key, required this.category});

  @override
  ConsumerState<AnimeCategoryScreen> createState() =>
      _AnimeCategoryScreenState();
}

class _AnimeCategoryScreenState extends ConsumerState<AnimeCategoryScreen> {
  late final MovieListNotifier _notifier;

  @override
  void initState() {
    super.initState();
    _notifier = MovieListNotifier(
      ref.read(moviesRepositoryProvider),
      widget.category,
    );
    _notifier.addListener(() {
      if (mounted) setState(() {});
    });
    _notifier.fetchNextPage();
  }

  @override
  void dispose() {
    _notifier.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    if (!ref.watch(moviesEnabledProvider)) {
      return const FeatureDisabledScreen(feature: 'Anime Movies');
    }
    final state = _notifier.currentState;
    final genreAsync = ref.watch(movieGenresProvider);

    return Scaffold(
      appBar: AppBar(title: Text(_titleForCategory(widget.category))),
      body: RefreshIndicator(
        onRefresh: _notifier.refresh,
        child: CustomScrollView(
          slivers: [
            if (genreAsync.when(
              data: (_) => true,
              loading: () => false,
              error: (_, __) => false,
            ))
              SliverToBoxAdapter(
                child: genreAsync.when(
                  data:
                      (genres) => GenreChipRow(
                        genres: genres,
                        selectedGenreId: state.selectedGenreId,
                        onGenreSelected: (id) => _notifier.setGenre(id),
                      ),
                  loading: () => const SizedBox.shrink(),
                  error: (_, __) => const SizedBox.shrink(),
                ),
              ),
            SliverFillRemaining(
              hasScrollBody: false,
              child: PaginatedGrid(
                isLoadingMore: state.isLoadingMore,
                hasMore: state.currentPage < state.totalPages,
                onLoadMore: _notifier.fetchNextPage,
                errorWidget:
                    state.hasError
                        ? TextButton(
                          onPressed: _notifier.fetchNextPage,
                          child: const Text('Retry'),
                        )
                        : null,
                children:
                    state.items
                        .map((movie) => ContentCard.movie(movie))
                        .toList(),
              ),
            ),
          ],
        ),
      ),
    );
  }

  String _titleForCategory(String category) {
    switch (category) {
      case 'popular':
        return 'Anime Movies · Popular';
      case 'top-rated':
        return 'Anime Movies · Top Rated';
      case 'upcoming':
        return 'Anime Movies · Upcoming';
      case 'now-playing':
        return 'Anime Movies · Latest';
      default:
        return category;
    }
  }
}
