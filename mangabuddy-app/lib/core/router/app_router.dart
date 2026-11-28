import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:mangabuddy/core/performance/resource_cleanup.dart';
import 'package:mangabuddy/features/favorites/screens/favorites_screen.dart';
import 'package:mangabuddy/features/home/screens/home_screen.dart';
import 'package:mangabuddy/features/movies/screens/movie_detail_screen.dart';
import 'package:mangabuddy/features/movies/screens/movies_category_screen.dart';
import 'package:mangabuddy/features/navigation/screens/scaffold_with_nav_bar.dart';
import 'package:mangabuddy/features/search/screens/search_screen.dart';
import 'package:mangabuddy/features/settings/screens/about_screen.dart';
import 'package:mangabuddy/features/settings/screens/settings_screen.dart';
import 'package:mangabuddy/features/startup/screens/splash_screen.dart';
import 'package:mangabuddy/features/tv/screens/tv_category_screen.dart';
import 'package:mangabuddy/features/tv/screens/tv_detail_screen.dart';
import 'package:mangabuddy/features/tv/screens/tv_home_screen.dart';
import 'package:mangabuddy/features/watch/screens/watch_player_screen.dart';

final GlobalKey<NavigatorState> _rootNavigatorKey = GlobalKey<NavigatorState>(
  debugLabel: 'root',
);

class _AppNavObserver extends NavigatorObserver {
  @override
  void didPush(Route<dynamic> route, Route<dynamic>? previousRoute) {
    ResourceCleanup.trimOnNavigation();
    super.didPush(route, previousRoute);
  }

  @override
  void didPop(Route<dynamic> route, Route<dynamic>? previousRoute) {
    ResourceCleanup.trimOnNavigation();
    super.didPop(route, previousRoute);
  }
}

final appRouter = GoRouter(
  navigatorKey: _rootNavigatorKey,
  observers: [_AppNavObserver()],
  initialLocation: '/splash',
  routes: [
    GoRoute(path: '/splash', builder: (context, state) => const SplashScreen()),
    StatefulShellRoute.indexedStack(
      builder:
          (context, state, navigationShell) =>
              ScaffoldWithNavBar(navigationShell: navigationShell),
      branches: [
        StatefulShellBranch(
          routes: [
            GoRoute(
              path: '/home',
              builder: (context, state) => const HomeScreen(),
            ),
          ],
        ),
        StatefulShellBranch(
          routes: [
            GoRoute(
              path: '/tv',
              builder: (context, state) => const TvHomeScreen(),
            ),
          ],
        ),
        StatefulShellBranch(
          routes: [
            GoRoute(
              path: '/search',
              builder: (context, state) => const SearchScreen(),
            ),
          ],
        ),
        StatefulShellBranch(
          routes: [
            GoRoute(
              path: '/favorites',
              builder: (context, state) => const FavoritesScreen(),
            ),
          ],
        ),
        StatefulShellBranch(
          routes: [
            GoRoute(
              path: '/settings',
              builder: (context, state) => const SettingsScreen(),
            ),
          ],
        ),
      ],
    ),
    GoRoute(
      path: '/movies/:category',
      parentNavigatorKey: _rootNavigatorKey,
      builder: (context, state) {
        final category = state.pathParameters['category']!;
        return MoviesCategoryScreen(category: category);
      },
    ),
    GoRoute(
      path: '/movies/detail/:id',
      parentNavigatorKey: _rootNavigatorKey,
      builder: (context, state) {
        final id = int.parse(state.pathParameters['id']!);
        return MovieDetailScreen(movieId: id);
      },
    ),
    GoRoute(
      path: '/tvcat/:category',
      parentNavigatorKey: _rootNavigatorKey,
      builder: (context, state) {
        final category = state.pathParameters['category']!;
        return TVCategoryScreen(category: category);
      },
    ),
    GoRoute(
      path: '/tvcat/detail/:id',
      parentNavigatorKey: _rootNavigatorKey,
      builder: (context, state) {
        final id = int.parse(state.pathParameters['id']!);
        return TVDetailScreen(tvId: id);
      },
    ),
    GoRoute(
      path: '/about',
      parentNavigatorKey: _rootNavigatorKey,
      builder: (context, state) => const AboutScreen(),
    ),
    GoRoute(
      path: '/watch',
      parentNavigatorKey: _rootNavigatorKey,
      builder: (context, state) {
        final url = state.uri.queryParameters['url'];
        final title = state.uri.queryParameters['title'];
        if (url == null || url.isEmpty) {
          return const Scaffold(body: Center(child: Text('Invalid watch URL')));
        }
        return WatchPlayerScreen(url: url, title: title);
      },
    ),
  ],
);
