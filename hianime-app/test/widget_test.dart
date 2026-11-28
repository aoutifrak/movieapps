import 'package:flutter_test/flutter_test.dart';

import 'package:hianime/app.dart';

void main() {
  testWidgets('App renders setup complete text', (WidgetTester tester) async {
    await tester.pumpWidget(const DramacoolAppPreview());

    expect(
      find.text('HiAnime - Watch Anime TV - Setup Complete'),
      findsOneWidget,
    );
  });
}
