import 'package:flutter/material.dart';

class PaginatedGrid extends StatefulWidget {
  final List<Widget> children;
  final bool isLoadingMore;
  final bool hasMore;
  final VoidCallback onLoadMore;
  final Widget? errorWidget;

  const PaginatedGrid({
    super.key,
    required this.children,
    required this.isLoadingMore,
    required this.hasMore,
    required this.onLoadMore,
    this.errorWidget,
  });

  @override
  State<PaginatedGrid> createState() => _PaginatedGridState();
}

class _PaginatedGridState extends State<PaginatedGrid> {
  final ScrollController _scrollController = ScrollController();

  @override
  void initState() {
    super.initState();
    _scrollController.addListener(_onScroll);
  }

  void _onScroll() {
    if (!_scrollController.hasClients) return;
    final maxScroll = _scrollController.position.maxScrollExtent;
    final currentScroll = _scrollController.position.pixels;
    if (maxScroll - currentScroll <= 200 &&
        widget.hasMore &&
        !widget.isLoadingMore) {
      widget.onLoadMore();
    }
  }

  @override
  void dispose() {
    _scrollController.removeListener(_onScroll);
    _scrollController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return GridView.builder(
      controller: _scrollController,
      shrinkWrap: true,
      physics: const NeverScrollableScrollPhysics(),
      padding: const EdgeInsets.all(16),
      gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
        crossAxisCount: 2,
        mainAxisSpacing: 16,
        crossAxisSpacing: 16,
        childAspectRatio: 0.65,
      ),
      itemCount: widget.children.length + _footerCount,
      itemBuilder: (context, index) {
        if (index >= widget.children.length) {
          return _buildFooter();
        }
        return widget.children[index];
      },
    );
  }

  int get _footerCount {
    if (widget.isLoadingMore) return 1;
    if (widget.errorWidget != null) return 1;
    return 0;
  }

  Widget _buildFooter() {
    if (widget.isLoadingMore) {
      return const Padding(
        padding: EdgeInsets.all(16),
        child: Center(child: CircularProgressIndicator()),
      );
    }
    if (widget.errorWidget != null) {
      return widget.errorWidget!;
    }
    return const SizedBox.shrink();
  }
}
