import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:mangabuddy/core/config/remote_app_config_provider.dart';
import 'package:mangabuddy/shared/widgets/feature_disabled_screen.dart';
import 'package:mangabuddy/features/home/widgets/content_card.dart';
import 'package:mangabuddy/features/movies/data/movies_repository.dart';
import 'package:mangabuddy/features/movies/providers/genre_providers.dart';
import 'package:mangabuddy/features/movies/providers/movies_providers.dart';
import 'package:mangabuddy/features/movies/widgets/genre_chip_row.dart';
import 'package:mangabuddy/shared/widgets/paginated_grid.dart';

class MoviesCategoryScreen extends ConsumerStatefulWidget {
  final String category;

  const MoviesCategoryScreen({super.key, required this.category});

  @override
  ConsumerState<MoviesCategoryScreen> createState() =>
      _MoviesCategoryScreenState();
}

class _MoviesCategoryScreenState extends ConsumerState<MoviesCategoryScreen> {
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
      return const FeatureDisabledScreen(feature: 'Movies');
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
        return 'Popular Movies';
      case 'top-rated':
        return 'Top Rated';
      case 'upcoming':
        return 'Upcoming';
      case 'now-playing':
        return 'Now Playing';
      default:
        return category;
    }
  }
}
