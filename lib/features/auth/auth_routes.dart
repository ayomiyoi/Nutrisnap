  import 'package:flutter/material.dart';
  import 'screens/login_page.dart';
  import 'screens/register_page.dart';
  import 'screens/height_input_page.dart';
  import 'screens/weight_input_page.dart';
  import 'screens/diet_goal_screen.dart';
  import '../../core/routes/app_routes.dart';
  import '../setup_profil/setup_profil_screen.dart';

  class AuthRoutes {
    static final Map<String, WidgetBuilder> routes = {
      AppRoutes.login: (_) => const LoginPage(),
      AppRoutes.register: (_) => const RegisterPage(),
      AppRoutes.heightInput: (_) => const HeightInputScreen(),
      AppRoutes.weightInput: (_) => const WeightInputScreen(),
      AppRoutes.dietGoal: (_) => const DietGoalScreen(),
      AppRoutes.setupProfile : (_) => const SetupProfilScreen(),
    };
  }
