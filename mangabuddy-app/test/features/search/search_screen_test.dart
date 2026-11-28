import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:mocktail/mocktail.dart';
import 'package:mangabuddy/core/providers/shared_preferences_provider.dart';
import 'package:mangabuddy/features/ads/data/ads_config.dart';
import 'package:mangabuddy/features/ads/providers/ads_providers.dart';
import 'package:mangabuddy/features/ads/services/ad_service.dart';
import 'package:mangabuddy/features/search/data/search_repository.dart';
import 'package:mangabuddy/features/search/screens/search_screen.dart';

import '../../mocks.dart';

void main() {
  late MockSearchRepository mockSearchRepo;
  late MockAdService mockAdService;
  late MockSharedPreferences mockPrefs;

  setUp(() {
    mockSearchRepo = MockSearchRepository();
    mockAdService = MockAdService();
    mockPrefs = MockSharedPreferences();
    when(() => mockAdService.config).thenReturn(AdsConfig.disabled());
    when(() => mockPrefs.getStringList(any())).thenReturn([]);
    when(
      () => mockPrefs.setStringList(any(), any()),
    ).thenAnswer((_) async => true);
  });

  Widget buildTestApp() {
    return ProviderScope(
      overrides: [
        sharedPreferencesProvider.overrideWithValue(mockPrefs),
        searchRepositoryProvider.overrideWithValue(mockSearchRepo),
        adServiceProvider.overrideWith((ref) => mockAdService as AdService),
      ],
      child: const MaterialApp(home: SearchScreen()),
    );
  }

  testWidgets('FL-07: Search returns and displays results', (tester) async {
    when(() => mockSearchRepo.searchMulti('Avengers', page: 1)).thenAnswer(
      (_) async => {
        'results': [
          {
            'id': 1,
            'media_type': 'movie',
            'title': 'Avengers: Endgame',
            'vote_average': 8.4,
            'overview': 'The Avengers assemble once more.',
          },
          {
            'id': 2,
            'media_type': 'movie',
            'title': 'Avengers: Infinity War',
            'vote_average': 8.5,
            'overview': 'The Avengers face Thanos.',
          },
        ],
        'total_pages': 1,
      },
    );

    await tester.pumpWidget(buildTestApp());

    final textField = find.byType(TextField);
    expect(textField, findsOneWidget);

    await tester.enterText(textField, 'Avengers');
    await tester.pump(const Duration(milliseconds: 600));
    await tester.pumpAndSettle();

    expect(find.text('Avengers: Endgame'), findsOneWidget);
    expect(find.text('Avengers: Infinity War'), findsOneWidget);
  });
}
