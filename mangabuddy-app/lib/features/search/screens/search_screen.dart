import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:mangabuddy/core/monitoring/monitoring_service.dart';
import 'package:mangabuddy/features/ads/providers/ads_providers.dart';
import 'package:mangabuddy/features/ads/widgets/banner_ad_widget.dart';
import 'package:mangabuddy/features/ads/widgets/native_ad_widget.dart';
import 'package:mangabuddy/features/search/data/recent_searches_service.dart';
import 'package:mangabuddy/core/config/remote_app_config_provider.dart';
import 'package:mangabuddy/features/search/providers/search_providers.dart';
import 'package:mangabuddy/features/search/widgets/recent_searches_list.dart';
import 'package:mangabuddy/features/search/widgets/search_empty_state.dart';
import 'package:mangabuddy/features/search/widgets/search_filter_tabs.dart';
import 'package:mangabuddy/features/search/widgets/search_result_tile.dart';

class SearchScreen extends ConsumerStatefulWidget {
  const SearchScreen({super.key});

  @override
  ConsumerState<SearchScreen> createState() => _SearchScreenState();
}

class _SearchScreenState extends ConsumerState<SearchScreen> {
  final TextEditingController _controller = TextEditingController();

  @override
  void initState() {
    super.initState();
    MonitoringService.logScreenView('search');
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  void _onQuerySelected(String query) {
    _controller.text = query;
    _controller.selection = TextSelection.fromPosition(
      TextPosition(offset: query.length),
    );
    ref.read(searchNotifierProvider.notifier).search(query);
  }

  @override
  Widget build(BuildContext context) {
    final state = ref.watch(searchNotifierProvider);
    final notifier = ref.read(searchNotifierProvider.notifier);
    final moviesEnabled = ref.watch(moviesEnabledProvider);
    final seriesEnabled = ref.watch(seriesEnabledProvider);
    final adService = ref.watch(adServiceProvider);

    return Scaffold(
      appBar: AppBar(
        title: TextField(
          controller: _controller,
          autofocus: false,
          decoration: InputDecoration(
            hintText: 'Search movies, TV shows...',
            prefixIcon: const Icon(Icons.search_rounded),
            suffixIcon:
                _controller.text.isNotEmpty
                    ? IconButton(
                      icon: const Icon(Icons.clear_rounded),
                      onPressed: () {
                        _controller.clear();
                        notifier.search('');
                      },
                    )
                    : null,
            border: InputBorder.none,
            filled: false,
          ),
          onChanged: (text) {
            setState(() {});
            notifier.search(text);
          },
          onSubmitted: (text) {
            if (text.trim().isNotEmpty) {
              MonitoringService.logEvent(
                'search_submitted',
                parameters: {'query_length': text.trim().length},
              );
              ref.read(recentSearchesProvider).addSearch(text);
            }
          },
        ),
      ),
      body: Column(
        children: [
          SearchFilterTabs(
            currentFilter: state.filter,
            moviesEnabled: moviesEnabled,
            seriesEnabled: seriesEnabled,
            onFilterChanged: (filter) {
              notifier.setFilter(filter);
              if (_controller.text.isNotEmpty) {
                ref.read(recentSearchesProvider).addSearch(_controller.text);
              }
            },
          ),
          Expanded(
            child: _buildBody(
              state,
              notifier,
              adService.whenOrNull(
                data: (service) => service.getNativeAdUnitId(),
              ),
            ),
          ),
          adService.when(
            data:
                (service) => BannerAdWidget(
                  adUnitId: service.getBannerAdUnitId(
                    service.config.admobBannerHome,
                  ),
                ),
            loading: () => const SizedBox.shrink(),
            error: (_, __) => const SizedBox.shrink(),
          ),
        ],
      ),
    );
  }

  Widget _buildBody(
    SearchState state,
    SearchNotifier notifier,
    String? nativeAdUnitId,
  ) {
    if (state.query.isEmpty && state.hasError) {
      return _buildErrorView(notifier);
    }

    if (state.query.isEmpty) {
      return RecentSearchesList(onQuerySelected: _onQuerySelected);
    }

    if (state.isLoading) {
      return const Center(child: CircularProgressIndicator());
    }

    if (state.hasError) {
      return _buildErrorView(notifier);
    }

    if (state.results.isEmpty) {
      return const SearchEmptyState(
        message: 'No results found. Try different keywords.',
      );
    }

    final hasNativeAd = nativeAdUnitId != null;
    const adInsertIndex = 4;
    final totalItems =
        state.results.length +
        (state.isLoadingMore ? 1 : 0) +
        (hasNativeAd && state.results.length >= adInsertIndex ? 1 : 0);

    return NotificationListener<ScrollNotification>(
      onNotification: (notification) {
        if (notification is ScrollEndNotification &&
            notification.metrics.pixels >=
                notification.metrics.maxScrollExtent - 200) {
          notifier.loadNextPage();
        }
        return false;
      },
      child: ListView.separated(
        itemCount: totalItems,
        separatorBuilder: (_, __) => const Divider(height: 1, indent: 16),
        itemBuilder: (context, index) {
          if (hasNativeAd &&
              state.results.length >= adInsertIndex &&
              index == adInsertIndex) {
            return NativeAdWidget(adUnitId: nativeAdUnitId);
          }

          final resultIndex =
              (hasNativeAd &&
                      state.results.length >= adInsertIndex &&
                      index > adInsertIndex)
                  ? index - 1
                  : index;

          if (resultIndex == state.results.length) {
            return const Padding(
              padding: EdgeInsets.all(16),
              child: Center(child: CircularProgressIndicator()),
            );
          }
          return SearchResultTile(result: state.results[resultIndex]);
        },
      ),
    );
  }

  Widget _buildErrorView(SearchNotifier notifier) {
    return Center(
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          const Icon(Icons.error_outline, size: 48),
          const SizedBox(height: 16),
          const Text('Search failed'),
          const SizedBox(height: 16),
          FilledButton(
            onPressed: () => notifier.refresh(),
            child: const Text('Retry'),
          ),
        ],
      ),
    );
  }
}
