import 'package:flutter_test/flutter_test.dart';

import 'package:mangabuddy/app.dart';

void main() {
  testWidgets('App renders setup complete text', (WidgetTester tester) async {
    await tester.pumpWidget(const DramacoolAppPreview());

    expect(find.text('قصة عشق الأصلي - Setup Complete'), findsOneWidget);
  });
}
