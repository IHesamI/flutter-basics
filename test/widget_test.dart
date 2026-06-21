import 'package:flutter_test/flutter_test.dart';
import 'package:personal_dashboard/app/routes/app_pages.dart';
import 'package:get/get.dart';
import 'package:personal_dashboard/app/core/theme/app_theme.dart';

void main() {
  testWidgets('HomeView smoke test', (WidgetTester tester) async {
    // Build our app and trigger a frame.
    await tester.pumpWidget(
      GetMaterialApp(
        initialRoute: AppPages.INITIAL,
        getPages: AppPages.routes,
        theme: AppTheme.lightTheme,
      ),
    );

    // Verify that our welcome message is present
    expect(find.text('Hello, Developer!'), findsOneWidget);

    // Verify that balance is displayed
    expect(find.text('\$12,750.00'), findsOneWidget);

    // Verify transaction section
    expect(find.text('Recent Transactions'), findsOneWidget);
  });
}
