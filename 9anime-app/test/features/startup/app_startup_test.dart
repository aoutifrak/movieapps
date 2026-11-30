import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:go_router/go_router.dart';
import 'package:nineanime/features/ads/data/ads_config.dart';
import 'package:nineanime/features/ads/providers/ads_providers.dart';
import 'package:nineanime/features/ads/services/ad_service.dart';
import 'package:nineanime/core/config/remote_app_config_provider.dart';
import 'package:nineanime/core/models/remote_app_config.dart';
import 'package:nineanime/features/startup/screens/splash_screen.dart';

void main() {
  testWidgets('startup uses the non-blocking local runtime config', (
    tester,
  ) async {
    final router = GoRouter(
      initialLocation: '/splash',
      routes: [
        GoRoute(path: '/splash', builder: (_, __) => const SplashScreen()),
        GoRoute(
          path: '/home',
          builder: (_, __) => const Scaffold(body: Text('Home Screen')),
        ),
      ],
    );
    await tester.pumpWidget(
      ProviderScope(
        overrides: [
          remoteAppConfigProvider.overrideWith(
            (ref) async => RemoteAppConfig(
              ads: AdsConfig.disabled(),
              moviesEnabled: true,
              seriesEnabled: true,
              tmdbApiKey: 'test-key',
              tmdbBaseUrl: 'https://api.themoviedb.org/3',
              tmdbDirectModeEnabled: true,
              watchMoviesEnabled: false,
              watchSeriesEnabled: false,
              watchBaseUrl: '',
            ),
          ),
          adServiceProvider.overrideWith(
            (ref) async => AdService(config: AdsConfig.disabled()),
          ),
        ],
        child: MaterialApp.router(routerConfig: router),
      ),
    );
    await tester.pumpAndSettle();
    expect(find.text('Home Screen'), findsOneWidget);
  });
}
