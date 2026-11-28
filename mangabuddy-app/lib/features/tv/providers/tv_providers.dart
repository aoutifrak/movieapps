import 'package:flutter/foundation.dart';
import 'package:mangabuddy/core/models/tv_show.dart';
import 'package:mangabuddy/features/tv/data/tv_repository.dart';

class TVListState {
  final List<TVShow> items;
  final int currentPage;
  final int totalPages;
  final bool isLoadingMore;
  final bool hasError;
  final int? selectedGenreId;

  const TVListState({
    this.items = const [],
    this.currentPage = 0,
    this.totalPages = 1,
    this.isLoadingMore = false,
    this.hasError = false,
    this.selectedGenreId,
  });

  TVListState copyWith({
    List<TVShow>? items,
    int? currentPage,
    int? totalPages,
    bool? isLoadingMore,
    bool? hasError,
    int? selectedGenreId,
  }) {
    return TVListState(
      items: items ?? this.items,
      currentPage: currentPage ?? this.currentPage,
      totalPages: totalPages ?? this.totalPages,
      isLoadingMore: isLoadingMore ?? this.isLoadingMore,
      hasError: hasError ?? this.hasError,
      selectedGenreId: selectedGenreId ?? this.selectedGenreId,
    );
  }
}

class TVListNotifier extends ChangeNotifier {
  final TVRepository _repository;
  final String category;

  TVListState _state = const TVListState();
  TVListState get currentState => _state;

  void _update(TVListState newState) {
    _state = newState;
    notifyListeners();
  }

  TVListNotifier(this._repository, this.category);

  Future<void> fetchNextPage() async {
    debugPrint(
      '[TV] fetchNextPage called: isLoadingMore=${_state.isLoadingMore}, page=${_state.currentPage}/${_state.totalPages}',
    );
    if (_state.isLoadingMore || _state.currentPage >= _state.totalPages) {
      debugPrint(
        '[TV] returning early: isLoadingMore=${_state.isLoadingMore}, currentPage=${_state.currentPage}, totalPages=${_state.totalPages}',
      );
      return;
    }

    _update(_state.copyWith(isLoadingMore: true, hasError: false));
    final nextPage = _state.currentPage + 1;
    debugPrint('[TV] fetching page $nextPage for category: $category');

    try {
      final response = await _repository.getTVByCategory(
        category,
        page: nextPage,
        genreId: _state.selectedGenreId,
      );
      debugPrint('[TV] got response, keys: ${response.keys}');
      final results = response['results'];
      debugPrint('[TV] results type: ${results.runtimeType}');
      final newItems =
          (results as List<dynamic>?)?.map((json) {
            debugPrint('[TV] item type: ${json.runtimeType}');
            return TVShow.fromJson(json as Map<String, dynamic>);
          }).toList() ??
          [];
      debugPrint('[TV] parsed ${newItems.length} items');
      _update(
        _state.copyWith(
          items: [..._state.items, ...newItems],
          currentPage: nextPage,
          totalPages: response['total_pages'] as int? ?? 1,
          isLoadingMore: false,
        ),
      );
    } catch (e, s) {
      debugPrint('[TV] error: $e\n$s');
      _update(_state.copyWith(isLoadingMore: false, hasError: true));
    }
  }

  void setGenre(int? genreId) {
    _update(
      _state.copyWith(
        selectedGenreId: genreId,
        currentPage: 0,
        items: [],
        totalPages: 1,
      ),
    );
    fetchNextPage();
  }

  Future<void> refresh() async {
    _update(const TVListState());
    await fetchNextPage();
  }
}
