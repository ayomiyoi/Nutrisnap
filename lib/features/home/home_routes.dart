import 'package:flutter/material.dart';
import 'screens/home_screen.dart';
import '../scan/screens/food_scan_screen.dart';

class HomeRoutes {
  static Map<String, WidgetBuilder> getRoutes() {
    return {
      '/home': (context) => const HomeScreen(),
      '/scan': (context) => const FoodScanScreen(),
    };
  }
}