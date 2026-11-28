enum NavDestination { movies, series, find, favorites, settings }

class VisibleNavBranch {
  final NavDestination destination;
  final int branchIndex;

  const VisibleNavBranch(this.destination, this.branchIndex);
}

List<VisibleNavBranch> visibleNavBranches({
  required bool moviesEnabled,
  required bool seriesEnabled,
}) => [
  if (moviesEnabled) const VisibleNavBranch(NavDestination.movies, 0),
  if (seriesEnabled) const VisibleNavBranch(NavDestination.series, 1),
  const VisibleNavBranch(NavDestination.find, 2),
  const VisibleNavBranch(NavDestination.favorites, 3),
  const VisibleNavBranch(NavDestination.settings, 4),
];

int? redirectBranchForDisabledCurrent({
  required int currentBranchIndex,
  required bool moviesEnabled,
  required bool seriesEnabled,
}) {
  final currentIsDisabled =
      (currentBranchIndex == 0 && !moviesEnabled) ||
      (currentBranchIndex == 1 && !seriesEnabled);
  if (!currentIsDisabled) return null;
  if (moviesEnabled) return 0;
  if (seriesEnabled) return 1;
  return 2;
}
