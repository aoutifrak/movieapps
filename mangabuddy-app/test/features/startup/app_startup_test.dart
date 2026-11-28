import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:go_router/go_router.dart';
import 'package:mocktail/mocktail.dart';
import 'package:mangabuddy/core/network/api_client.dart';
import 'package:mangabuddy/core/providers/shared_preferences_provider.dart';
import 'package:mangabuddy/features/startup/screens/splash_screen.dart';
import 'package:mangabuddy/features/ads/data/ads_config.dart';
import 'package:mangabuddy/features/ads/providers/ads_providers.dart';
import 'package:mangabuddy/features/ads/services/ad_service.dart';

import '../../mocks.dart';

void main() {
  late MockApiClient mockApiClient;
  late MockSharedPreferences mockPrefs;

  setUp(() {
    mockApiClient = MockApiClient();
    mockPrefs = MockSharedPreferences();
  });

  Widget buildTestApp() {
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

    return ProviderScope(
      overrides: [
        apiClientProvider.overrideWithValue(mockApiClient),
        sharedPreferencesProvider.overrideWithValue(mockPrefs),
        adServiceProvider.overrideWith((ref) async {
          return AdService(config: AdsConfig.disabled());
        }),
      ],
      child: MaterialApp.router(routerConfig: router),
    );
  }

  group('App Startup', () {
    testWidgets('FL-03: Maintenance mode shows maintenance screen', (
      tester,
    ) async {
      when(() => mockApiClient.get('/api/app/config')).thenAnswer(
        (_) async => {
          'app_name': 'قصة عشق الأصلي',
          'app_version_latest': '1.0.0',
          'app_version_min': '1.0.0',
          'force_update': false,
          'maintenance_mode': true,
          'maintenance_message': 'Scheduled maintenance',
          'privacy_policy_url': '',
          'terms_url': '',
          'support_email': '',
          'default_language': 'en',
          'default_region': 'US',
        },
      );
      when(() => mockPrefs.getString(any())).thenReturn(null);
      when(
        () => mockPrefs.setString(any(), any()),
      ).thenAnswer((_) async => true);
      when(() => mockPrefs.setInt(any(), any())).thenAnswer((_) async => true);

      await tester.pumpWidget(buildTestApp());
      await tester.pumpAndSettle();

      expect(find.text('Scheduled maintenance'), findsOneWidget);
    });
  });
}
