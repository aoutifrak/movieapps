import 'package:mangabuddy/features/home/widgets/content_row_skeleton.dart';
import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  testWidgets('content row skeleton leaves room for its card and title', (
    tester,
  ) async {
    final errors = <FlutterErrorDetails>[];
    final previousOnError = FlutterError.onError;
    FlutterError.onError = errors.add;
    try {
      await tester.pumpWidget(const MaterialApp(home: ContentRowSkeleton()));
      await tester.pump();
    } finally {
      FlutterError.onError = previousOnError;
    }

    expect(
      find.byWidgetPredicate(
        (widget) => widget is SizedBox && widget.height == 234,
      ),
      findsOneWidget,
    );
    expect(
      tester.getSize(find.byType(ListView)).height,
      greaterThanOrEqualTo(234),
    );
    expect(
      errors.where((error) => error.exceptionAsString().contains('overflowed')),
      isEmpty,
    );
    expect(tester.takeException(), isNull);
  });
}
