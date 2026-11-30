import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:nineanime/core/config/remote_app_config_provider.dart';
import 'package:nineanime/core/theme/app_colors.dart';
import 'package:nineanime/features/navigation/models/visible_nav_branch.dart';

class ScaffoldWithNavBar extends ConsumerStatefulWidget {
  final StatefulNavigationShell navigationShell;

  const ScaffoldWithNavBar({super.key, required this.navigationShell});

  @override
  ConsumerState<ScaffoldWithNavBar> createState() => _ScaffoldWithNavBarState();
}

class _ScaffoldWithNavBarState extends ConsumerState<ScaffoldWithNavBar> {
  StatefulNavigationShell get navigationShell => widget.navigationShell;

  @override
  Widget build(BuildContext context) {
    final moviesEnabled = ref.watch(moviesEnabledProvider);
    final seriesEnabled = ref.watch(seriesEnabledProvider);
    _scheduleDisabledBranchRedirect(
      moviesEnabled: moviesEnabled,
      seriesEnabled: seriesEnabled,
    );
    final visibleBranches = visibleNavBranches(
      moviesEnabled: moviesEnabled,
      seriesEnabled: seriesEnabled,
    );

    return Scaffold(
      body: navigationShell,
      bottomNavigationBar: SafeArea(
        top: false,
        child: Container(
          margin: const EdgeInsets.fromLTRB(14, 0, 14, 12),
          padding: const EdgeInsets.all(8),
          decoration: BoxDecoration(
            color: AppColors.surface.withValues(alpha: 0.96),
            borderRadius: BorderRadius.circular(26),
            border: Border.all(color: AppColors.border.withValues(alpha: 0.75)),
            boxShadow: [
              BoxShadow(
                color: Colors.black.withValues(alpha: 0.45),
                blurRadius: 26,
                offset: const Offset(0, 14),
              ),
            ],
          ),
          child: Row(
            children: [
              for (final branch in visibleBranches) _buildNavItem(branch),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildNavItem(VisibleNavBranch branch) {
    final (icon, selectedIcon, label) = switch (branch.destination) {
      NavDestination.movies => (
        Icons.local_movies_outlined,
        Icons.local_movies,
        'Anime Movies',
      ),
      NavDestination.series => (
        Icons.live_tv_outlined,
        Icons.live_tv_rounded,
        'Anime Series',
      ),
      NavDestination.find => (Icons.explore_outlined, Icons.explore, 'Find'),
      NavDestination.favorites => (
        Icons.bookmark_border_rounded,
        Icons.bookmark_rounded,
        'Saved',
      ),
      NavDestination.settings => (Icons.tune_outlined, Icons.tune, 'More'),
    };
    return _NavItem(
      icon: icon,
      selectedIcon: selectedIcon,
      label: label,
      selected: navigationShell.currentIndex == branch.branchIndex,
      onTap: () => _goToBranch(branch.branchIndex),
    );
  }

  void _scheduleDisabledBranchRedirect({
    required bool moviesEnabled,
    required bool seriesEnabled,
  }) {
    final target = redirectBranchForDisabledCurrent(
      currentBranchIndex: navigationShell.currentIndex,
      moviesEnabled: moviesEnabled,
      seriesEnabled: seriesEnabled,
    );
    if (target == null || target == navigationShell.currentIndex) return;
    WidgetsBinding.instance.addPostFrameCallback((_) {
      if (!mounted || navigationShell.currentIndex == target) return;
      navigationShell.goBranch(target, initialLocation: false);
    });
  }

  void _goToBranch(int branchIndex) {
    navigationShell.goBranch(
      branchIndex,
      initialLocation: branchIndex == navigationShell.currentIndex,
    );
  }
}

class _NavItem extends StatelessWidget {
  final IconData icon;
  final IconData selectedIcon;
  final String label;
  final bool selected;
  final VoidCallback onTap;

  const _NavItem({
    required this.icon,
    required this.selectedIcon,
    required this.label,
    required this.selected,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return Expanded(
      child: InkWell(
        borderRadius: BorderRadius.circular(20),
        onTap: onTap,
        child: AnimatedContainer(
          duration: const Duration(milliseconds: 180),
          curve: Curves.easeOutCubic,
          padding: const EdgeInsets.symmetric(vertical: 9),
          decoration: BoxDecoration(
            color: selected ? AppColors.primary : Colors.transparent,
            borderRadius: BorderRadius.circular(20),
          ),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              Icon(
                selected ? selectedIcon : icon,
                color:
                    selected ? AppColors.background : AppColors.textSecondary,
                size: 21,
              ),
              const SizedBox(height: 3),
              Text(
                label,
                style: TextStyle(
                  color:
                      selected ? AppColors.background : AppColors.textSecondary,
                  fontSize: 10,
                  fontWeight: selected ? FontWeight.w900 : FontWeight.w600,
                  letterSpacing: 0.1,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
