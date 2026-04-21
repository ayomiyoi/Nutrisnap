import 'package:flutter/material.dart';
import '../features/auth/auth_routes.dart';
import '../features/home/home_routes.dart';
import '../core/routes/app_routes.dart';

class AppRouter {
  // Gunakan constant untuk initial route agar konsisten
  static const String initialRoute = AppRoutes.login;

  static Map<String, WidgetBuilder> get allRoutes => {
    ...AuthRoutes.routes,          // Ini variabel (tanpa kurung)
    ...HomeRoutes.getRoutes(),     // Ini method (pakai kurung)
  };
}