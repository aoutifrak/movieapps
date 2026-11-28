import 'package:flutter/foundation.dart';
import 'package:mangabuddy/core/models/movie.dart';
import 'package:mangabuddy/features/movies/data/movies_repository.dart';

class MovieListState {
  final List<Movie> items;
  final int currentPage;
  final int totalPages;
  final bool isLoadingMore;
  final bool hasError;
  final int? selectedGenreId;

  const MovieListState({
    this.items = const [],
    this.currentPage = 0,
    this.totalPages = 1,
    this.isLoadingMore = false,
    this.hasError = false,
    this.selectedGenreId,
  });

  MovieListState copyWith({
    List<Movie>? items,
    int? currentPage,
    int? totalPages,
    bool? isLoadingMore,
    bool? hasError,
    int? selectedGenreId,
  }) {
    return MovieListState(
      items: items ?? this.items,
      currentPage: currentPage ?? this.currentPage,
      totalPages: totalPages ?? this.totalPages,
      isLoadingMore: isLoadingMore ?? this.isLoadingMore,
      hasError: hasError ?? this.hasError,
      selectedGenreId: selectedGenreId ?? this.selectedGenreId,
    );
  }
}

class MovieListNotifier extends ChangeNotifier {
  final MoviesRepository _repository;
  final String category;

  MovieListState _state = const MovieListState();
  MovieListState get currentState => _state;

  set _setState(MovieListState newState) {
    _state = newState;
    notifyListeners();
  }

  MovieListNotifier(this._repository, this.category);

  Future<void> fetchNextPage() async {
    if (_state.isLoadingMore || _state.currentPage >= _state.totalPages) return;

    _setState = _state.copyWith(isLoadingMore: true, hasError: false);
    final nextPage = _state.currentPage + 1;

    try {
      final response = await _repository.getMoviesByCategory(
        category,
        page: nextPage,
        genreId: _state.selectedGenreId,
      );
      final newItems =
          (response['results'] as List<dynamic>?)
              ?.map((json) => Movie.fromJson(json as Map<String, dynamic>))
              .toList() ??
          [];
      _setState = _state.copyWith(
        items: [..._state.items, ...newItems],
        currentPage: nextPage,
        totalPages: response['total_pages'] as int? ?? 1,
        isLoadingMore: false,
      );
    } catch (_) {
      _setState = _state.copyWith(isLoadingMore: false, hasError: true);
    }
  }

  void setGenre(int? genreId) {
    _setState = _state.copyWith(
      selectedGenreId: genreId,
      currentPage: 0,
      items: [],
      totalPages: 1,
    );
    fetchNextPage();
  }

  Future<void> refresh() async {
    _setState = const MovieListState();
    await fetchNextPage();
  }
}
