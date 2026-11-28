import 'dart:async';

import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:mangabuddy/core/models/search_result.dart';
import 'package:mangabuddy/features/search/data/search_repository.dart';

enum SearchFilter { all, movies, tv, people }

class SearchState {
  final String query;
  final SearchFilter filter;
  final List<SearchResult> results;
  final int currentPage;
  final int totalPages;
  final bool isLoading;
  final bool isLoadingMore;
  final bool hasError;
  final String? errorMessage;

  const SearchState({
    this.query = '',
    this.filter = SearchFilter.all,
    this.results = const [],
    this.currentPage = 0,
    this.totalPages = 1,
    this.isLoading = false,
    this.isLoadingMore = false,
    this.hasError = false,
    this.errorMessage,
  });

  SearchState copyWith({
    String? query,
    SearchFilter? filter,
    List<SearchResult>? results,
    int? currentPage,
    int? totalPages,
    bool? isLoading,
    bool? isLoadingMore,
    bool? hasError,
    String? errorMessage,
  }) {
    return SearchState(
      query: query ?? this.query,
      filter: filter ?? this.filter,
      results: results ?? this.results,
      currentPage: currentPage ?? this.currentPage,
      totalPages: totalPages ?? this.totalPages,
      isLoading: isLoading ?? this.isLoading,
      isLoadingMore: isLoadingMore ?? this.isLoadingMore,
      hasError: hasError ?? this.hasError,
      errorMessage: errorMessage ?? this.errorMessage,
    );
  }
}

class SearchNotifier extends StateNotifier<SearchState> {
  final SearchRepository _repository;
  Timer? _debounceTimer;

  SearchNotifier(this._repository) : super(const SearchState());

  SearchState get currentState => state;

  void search(String query) {
    state = state.copyWith(
      query: query,
      isLoading: query.isNotEmpty,
      hasError: false,
    );

    _debounceTimer?.cancel();
    if (query.isEmpty) {
      state = state.copyWith(
        isLoading: false,
        results: [],
        currentPage: 0,
        totalPages: 1,
      );
      return;
    }

    _debounceTimer = Timer(const Duration(milliseconds: 500), () {
      _executeSearch(reset: true);
    });
  }

  void setFilter(SearchFilter filter) {
    if (state.filter == filter) return;
    state = state.copyWith(filter: filter, isLoading: true, hasError: false);
    if (state.query.isNotEmpty) {
      _executeSearch(reset: true);
    }
  }

  Future<void> loadNextPage() async {
    if (state.isLoadingMore || state.currentPage >= state.totalPages) return;
    state = state.copyWith(isLoadingMore: true, hasError: false);
    await _executeSearch(reset: false);
  }

  Future<void> refresh() async {
    state = state.copyWith(isLoading: true, hasError: false);
    await _executeSearch(reset: true);
  }

  Future<void> _executeSearch({required bool reset}) async {
    final page = reset ? 1 : state.currentPage + 1;
    if (reset) {
      state = state.copyWith(results: [], currentPage: 0, totalPages: 1);
    }

    try {
      final Map<String, dynamic> response;
      switch (state.filter) {
        case SearchFilter.all:
          response = await _repository.searchMulti(state.query, page: page);
          break;
        case SearchFilter.movies:
          response = await _repository.searchMovies(state.query, page: page);
          break;
        case SearchFilter.tv:
          response = await _repository.searchTV(state.query, page: page);
          break;
        case SearchFilter.people:
          response = await _repository.searchPeople(state.query, page: page);
          break;
      }

      final resultsList =
          (response['results'] as List<dynamic>?)
              ?.map(
                (json) => searchResultFromJson(json as Map<String, dynamic>),
              )
              .toList() ??
          [];

      if (reset) {
        state = state.copyWith(
          results: resultsList,
          currentPage: page,
          totalPages: response['total_pages'] as int? ?? 1,
          isLoading: false,
          isLoadingMore: false,
        );
      } else {
        state = state.copyWith(
          results: [...state.results, ...resultsList],
          currentPage: page,
          totalPages: response['total_pages'] as int? ?? 1,
          isLoadingMore: false,
        );
      }
    } catch (e) {
      state = state.copyWith(
        isLoading: false,
        isLoadingMore: false,
        hasError: true,
        errorMessage: e.toString(),
      );
    }
  }

  @override
  void dispose() {
    _debounceTimer?.cancel();
    super.dispose();
  }
}

final searchNotifierProvider =
    StateNotifierProvider<SearchNotifier, SearchState>((ref) {
      return SearchNotifier(ref.watch(searchRepositoryProvider));
    });
