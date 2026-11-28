import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:mangabuddy/core/theme/app_colors.dart';

class TvPlaceholderScreen extends StatelessWidget {
  const TvPlaceholderScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.background,
      appBar: AppBar(title: const Text('TV Shows')),
      body: ListView(
        children: [
          _CategoryTile(
            title: 'Popular',
            subtitle: 'Most popular TV shows right now',
            onTap: () => context.push('/tvcat/popular'),
          ),
          _CategoryTile(
            title: 'Top Rated',
            subtitle: 'Highest rated TV shows of all time',
            onTap: () => context.push('/tvcat/top-rated'),
          ),
          _CategoryTile(
            title: 'Airing Today',
            subtitle: 'TV shows airing today',
            onTap: () => context.push('/tvcat/airing-today'),
          ),
          _CategoryTile(
            title: 'On The Air',
            subtitle: 'TV shows currently on air',
            onTap: () => context.push('/tvcat/on-the-air'),
          ),
        ],
      ),
    );
  }
}

class _CategoryTile extends StatelessWidget {
  final String title;
  final String subtitle;
  final VoidCallback onTap;

  const _CategoryTile({
    required this.title,
    required this.subtitle,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return ListTile(
      title: Text(
        title,
        style: const TextStyle(
          color: AppColors.textPrimary,
          fontWeight: FontWeight.w600,
        ),
      ),
      subtitle: Text(
        subtitle,
        style: const TextStyle(color: AppColors.textSecondary),
      ),
      trailing: const Icon(Icons.chevron_right, color: AppColors.textSecondary),
      onTap: onTap,
    );
  }
}
