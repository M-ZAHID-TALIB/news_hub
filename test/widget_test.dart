import 'package:flutter_test/flutter_test.dart';

import 'package:news_reader_app/main.dart';

void main() {
  testWidgets('App load test', (WidgetTester tester) async {
    // Build our app and trigger a frame.
    await tester.pumpWidget(const MyApp());

    // Verify that the login screen is shown
    expect(find.text('Welcome Back'), findsOneWidget);
  });
}
