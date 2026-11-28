import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:mangabuddy/core/theme/app_theme.dart';
import 'package:mangabuddy/features/movies/widgets/episode_selector.dart';
import 'package:mangabuddy/features/movies/widgets/watch_next_section.dart';

void main() {
  testWidgets('watch next section exposes its viewing prompt and action', (
    tester,
  ) async {
    await tester.pumpWidget(
      MaterialApp(
        theme: AppTheme.dark,
        home: const Scaffold(
          body: WatchNextSection(
            subtitle: 'Choose an episode to continue watching.',
            child: SizedBox(
              width: double.infinity,
              child: FilledButton(
                onPressed: null,
                child: Text('Watch Episode'),
              ),
            ),
          ),
        ),
      ),
    );

    expect(find.text('WATCH NEXT'), findsOneWidget);
    expect(
      find.text('Choose an episode to continue watching.'),
      findsOneWidget,
    );
    expect(find.text('Watch Episode'), findsOneWidget);
  });

  testWidgets('episode selector shows context and preserves disabled bounds', (
    tester,
  ) async {
    await tester.pumpWidget(
      MaterialApp(
        theme: AppTheme.dark,
        home: const Scaffold(
          body: Padding(
            padding: EdgeInsets.all(16),
            child: EpisodeSelector(
              label: 'Season',
              value: 1,
              onDecrease: null,
              onIncrease: _noop,
            ),
          ),
        ),
      ),
    );

    expect(find.text('Season 1'), findsOneWidget);
    expect(find.text('Select Season'), findsOneWidget);
    expect(find.byTooltip('Previous Season'), findsOneWidget);
    expect(find.byTooltip('Next Season'), findsOneWidget);
    expect(
      tester.widget<IconButton>(find.byType(IconButton).at(0)).onPressed,
      isNull,
    );
    expect(
      tester.widget<IconButton>(find.byType(IconButton).at(1)).onPressed,
      isNotNull,
    );
  });
}

void _noop() {}
