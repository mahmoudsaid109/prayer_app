import 'package:flutter/material.dart';
import 'package:prayer/features/layout/presentation/views/main_layout_screen.dart';
import 'package:prayer/features/layout/presentation/views/splash_screen.dart';

class AppRoutes {
  static const String splash = '/';
  static const String mainLayout = '/main';

  static Route<dynamic> onGenerateRoute(RouteSettings settings) {
    switch (settings.name) {
      case splash:
        return MaterialPageRoute(builder: (_) => const SplashScreen());
      case mainLayout:
        return MaterialPageRoute(builder: (_) => const MainLayoutScreen());
      default:
        return MaterialPageRoute(
          builder: (_) => Scaffold(
            body: Center(child: Text('No route defined for ${settings.name}')),
          ),
        );
    }
  }
}