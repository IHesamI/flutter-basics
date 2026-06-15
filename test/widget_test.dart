import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';

import 'package:personal_dashboard/main.dart';

void main() {
  testWidgets('Dashboard basic smoke test', (WidgetTester tester) async {
    // Build our app and trigger a frame.
    await tester.pumpWidget(const PersonalDashboardApp());

    // Verify that our welcome message is present
    expect(find.text('Hello, Developer!'), findsOneWidget);

    // Verify that our goal progress starts at 0 / 10.
    expect(find.text('0 / 10'), findsOneWidget);

    // Tap the 'Complete a Task' button and trigger a frame.
    await tester.tap(find.byType(ElevatedButton));
    await tester.pump();

    // Verify that our counter has incremented.
    expect(find.text('1 / 10'), findsOneWidget);
  });
}
