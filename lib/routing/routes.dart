import 'package:flutter/material.dart';
import 'package:insta_spy_pro_admin/features/authentication/login_screen.dart';
import 'package:insta_spy_pro_admin/features/dashboard/dashboard_screen.dart';

class Routes {
  static const String loginRoute = '/login';
  static const String dashboardRoute = '/dashboard';
  static const String usersRoute = '/users';
  static const String devicesRoute = '/devices';
  static const String sessionsRoute = '/sessions';
  static const String alertsRoute = '/alerts';
  static const String reportsRoute = '/reports';

  static Route<dynamic> generateRoute(RouteSettings settings) {
    switch (settings.name) {
      case loginRoute:
        return MaterialPageRoute(builder: (_) => const LoginScreen());
      
      case dashboardRoute:
        return MaterialPageRoute(builder: (_) => const DashboardScreen());
      
      default:
        return MaterialPageRoute(
          builder: (_) => Scaffold(
            body: Center(child: Text('Page not found: ${settings.name}')),
          ),
        );
    }
  }
}
