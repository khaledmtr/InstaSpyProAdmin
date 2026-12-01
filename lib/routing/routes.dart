import 'package:flutter/material.dart';
import 'package:insta_spy_pro_admin/features/authentication/login_screen.dart';
import 'package:insta_spy_pro_admin/features/dashboard/dashboard_screen.dart';
import 'package:insta_spy_pro_admin/features/users/users_list_screen.dart';
import 'package:insta_spy_pro_admin/features/sessions/sessions_list_screen.dart';
import 'package:insta_spy_pro_admin/features/alerts/alerts_center_screen.dart';
import 'package:insta_spy_pro_admin/features/roles/roles_management_screen.dart';
import 'package:insta_spy_pro_admin/features/reports/reports_screen.dart';

class Routes {
  static const String loginRoute = '/login';
  static const String dashboardRoute = '/dashboard';
  static const String usersRoute = '/users';
  static const String sessionsRoute = '/sessions';
  static const String alertsRoute = '/alerts';
  static const String rolesRoute = '/roles';
  static const String reportsRoute = '/reports';

  static Route<dynamic> generateRoute(RouteSettings settings) {
    switch (settings.name) {
      case loginRoute:
        return MaterialPageRoute(builder: (_) => const LoginScreen());
      case dashboardRoute:
        return MaterialPageRoute(builder: (_) => const DashboardScreen());
      case usersRoute:
        return MaterialPageRoute(builder: (_) => const UsersListScreen());
      case sessionsRoute:
        return MaterialPageRoute(builder: (_) => const SessionsListScreen());
      case alertsRoute:
        return MaterialPageRoute(builder: (_) => const AlertsCenterScreen());
      case rolesRoute:
        return MaterialPageRoute(builder: (_) => const RolesManagementScreen());
      case reportsRoute:
        return MaterialPageRoute(builder: (_) => const ReportsScreen());
      default:
        return MaterialPageRoute(builder: (_) => const LoginScreen());
    }
  }
}
