import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:homework3/pages/home_page.dart';

void main() {
  testWidgets('HomePage shows sample items and instructions', (tester) async {
    await tester.pumpWidget(const MaterialApp(home: Scaffold(body: HomePage())));

  // Should show recent articles section
  expect(find.text('مقالات حديثة'), findsOneWidget);
    // Sample article icon items should be present
    expect(find.byIcon(Icons.article), findsWidgets);
  });
}
