import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:homework3/pages/search_page.dart';

void main() {
  testWidgets('SearchPage filters results based on query', (tester) async {
    await tester.pumpWidget(const MaterialApp(home: Scaffold(body: SearchPage())));

    // Initially should show all items
  expect(find.byKey(const Key('results-list')), findsOneWidget);

    // Enter a query that matches one item
    await tester.enterText(find.byKey(const Key('search-field')), 'تفاحة');
    await tester.pumpAndSettle();

    // Ensure the results list contains the expected item (exclude the TextField)
    expect(
      find.descendant(of: find.byKey(const Key('results-list')), matching: find.text('تفاحة')),
      findsOneWidget,
    );
  });
}
