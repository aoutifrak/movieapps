import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:mangabuddy/core/config/remote_app_config_provider.dart';
import 'package:mangabuddy/shared/widgets/feature_disabled_screen.dart';
import 'package:mangabuddy/features/home/widgets/content_card.dart';
import 'package:mangabuddy/features/movies/providers/genre_providers.dart';
import 'package:mangabuddy/features/movies/widgets/genre_chip_row.dart';
import 'package:mangabuddy/features/tv/data/tv_repository.dart';
import 'package:mangabuddy/features/tv/providers/tv_providers.dart';
import 'package:mangabuddy/shared/widgets/paginated_grid.dart';

class TVCategoryScreen extends ConsumerStatefulWidget {
  final String category;

  const TVCategoryScreen({super.key, required this.category});

  @override
  ConsumerState<TVCategoryScreen> createState() => _TVCategoryScreenState();
}

class _TVCategoryScreenState extends ConsumerState<TVCategoryScreen> {
  late final TVListNotifier _notifier;

  @override
  void initState() {
    super.initState();
    debugPrint('[TV] TVCategoryScreen.initState() category=${widget.category}');
    _notifier = TVListNotifier(ref.read(tvRepositoryProvider), widget.category);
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
    if (!ref.watch(seriesEnabledProvider)) {
      return const FeatureDisabledScreen(feature: 'Series');
    }
    final state = _notifier.currentState;
    final genreAsync = ref.watch(tvGenresProvider);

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
                        .map((show) => ContentCard.tvShow(show))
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
        return 'Popular TV';
      case 'top-rated':
        return 'Top Rated TV';
      case 'airing-today':
        return 'Airing Today';
      case 'on-the-air':
        return 'On The Air';
      default:
        return category;
    }
  }
}
