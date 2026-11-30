import 'package:flutter_test/flutter_test.dart';
import 'package:nineanime/features/navigation/models/visible_nav_branch.dart';

void main() {
  test('default-enabled movies and series remain visible in branch order', () {
    final branches = visibleNavBranches(
      moviesEnabled: true,
      seriesEnabled: true,
    );

    expect(branches.map((branch) => branch.destination).toList(), [
      NavDestination.movies,
      NavDestination.series,
      NavDestination.find,
      NavDestination.favorites,
      NavDestination.settings,
    ]);
    expect(branches.map((branch) => branch.branchIndex).toList(), [
      0,
      1,
      2,
      3,
      4,
    ]);
  });

  test('visible entries preserve original shell branch indexes', () {
    final branches = visibleNavBranches(
      moviesEnabled: false,
      seriesEnabled: true,
    );

    expect(branches.map((branch) => branch.branchIndex).toList(), [1, 2, 3, 4]);
    expect(branches.first.destination, NavDestination.series);
  });

  test('disabled current content branch redirects after config changes', () {
    expect(
      redirectBranchForDisabledCurrent(
        currentBranchIndex: 0,
        moviesEnabled: false,
        seriesEnabled: true,
      ),
      1,
    );
    expect(
      redirectBranchForDisabledCurrent(
        currentBranchIndex: 1,
        moviesEnabled: false,
        seriesEnabled: false,
      ),
      2,
    );
    expect(
      redirectBranchForDisabledCurrent(
        currentBranchIndex: 3,
        moviesEnabled: false,
        seriesEnabled: false,
      ),
      isNull,
    );
  });
}
