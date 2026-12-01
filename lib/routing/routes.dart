import 'package:flutter/material.dart';
import 'package:insta_spy_pro_admin/features/authentication/login_screen.d>
import 'package:insta_spy_pro_admin/features/dashboard/dashboard_screen.da>
import 'package:insta_spy_pro_pro/admin/features/users/users_list_screen.d>
import 'package:insta_spy_pro_pro/admin/features/sessions/sessions_list_sc>
import 'package:insta_spy_pro_pro/admin/features/alerts/alerts_center_scre>
import 'package:insta_spy_pro_pro/admin/features/roles/roles_management_sc>
import 'package:insta_spy_pro_pro/admin/features/reports/reports_screen.dart';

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

case Routes.usersRoute:
  return MaterialPageRoute(builder: (_) => const UsersListScreen());

case Routes.sessionsRoute:
  return MaterialPageRoute(builder: (_) => const SessionsListScreen());

case Routes.alertsRoute:
  return MaterialPageRoute(builder: (_) => const AlertsCenterScreen());

case Routes.rolesRoute:
  return MaterialPageRoute(builder: (_) => const RolesManagementScreen());

case Routes.reportsRoute:
  return MaterialPageRoute(builder: (_) => const ReportsScreen());

      default:
        return MaterialPageRoute(
          builder: (_) => Scaffold(
            body: Center(child: Text('Page not found: ${settings.name}')),
          ),
        );
    }
  }
}

