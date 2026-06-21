import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'app/core/theme/app_theme.dart';
import 'app/routes/app_pages.dart';

void main() {
  runApp(
    GetMaterialApp(
      title: "Personal Wallet App",
      // Custom Theme Configuration
      theme: AppTheme.lightTheme,
      darkTheme: AppTheme.darkTheme,
      themeMode: ThemeMode.system, // Defaults to system setting

      // Routing Configuration
      initialRoute: AppPages.INITIAL,
      getPages: AppPages.routes,

      debugShowCheckedModeBanner: false,
    ),
  );
}
