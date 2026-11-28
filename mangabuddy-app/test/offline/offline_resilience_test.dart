import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:mocktail/mocktail.dart';
import 'package:mangabuddy/core/network/api_client.dart';
import 'package:mangabuddy/core/providers/shared_preferences_provider.dart';
import 'package:mangabuddy/features/startup/screens/splash_screen.dart';

import '../mocks.dart';

void main() {
  late MockApiClient mockApiClient;
  late MockSharedPreferences mockPrefs;

  setUp(() {
    mockApiClient = MockApiClient();
    mockPrefs = MockSharedPreferences();
  });

  Widget buildTestApp() {
    return ProviderScope(
      overrides: [
        apiClientProvider.overrideWithValue(mockApiClient),
        sharedPreferencesProvider.overrideWithValue(mockPrefs),
      ],
      child: const MaterialApp(home: SplashScreen()),
    );
  }

  group('Offline Resilience', () {
    testWidgets('FL-13: App shows error when offline with no cache', (
      tester,
    ) async {
      when(
        () => mockApiClient.get(any()),
      ).thenThrow(Exception('Network error'));
      when(() => mockPrefs.getString(any())).thenReturn(null);

      await tester.pumpWidget(buildTestApp());
      await tester.pumpAndSettle();

      expect(
        find.text('Failed to connect to server. Please check your connection.'),
        findsOneWidget,
      );
      expect(find.text('Retry'), findsOneWidget);
    });
  });
}
