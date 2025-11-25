import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:homework3/pages/settings_page.dart';

void main() {
  testWidgets('SettingsPage contains switches and slider', (tester) async {
    await tester.pumpWidget(const MaterialApp(home: Scaffold(body: SettingsPage())));

    // SwitchListTile labels should exist
    expect(find.text('الإشعارات'), findsOneWidget);
    expect(find.text('الوضع الداكن'), findsOneWidget);

    // Slider (text size) exists via its label in ListTile
    expect(find.text('حجم النص'), findsOneWidget);
  });
}
