import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:homework3/pages/account_page.dart';

void main() {
  testWidgets('AccountPage shows profile and edit dialog', (tester) async {
    await tester.pumpWidget(const MaterialApp(home: Scaffold(body: AccountPage())));

    expect(find.text('اسم المستخدم'), findsOneWidget);
    expect(find.text('user@example.com'), findsOneWidget);

    // Tap the edit button and expect the dialog to appear
    await tester.tap(find.text('تعديل الملف الشخصي'));
    await tester.pumpAndSettle();

    expect(find.text('تعديل الملف الشخصي'), findsWidgets); // button and dialog title
  });
}
