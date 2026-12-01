class RoleModel {
  final String id;
  final String name; // 'super_admin', 'admin', 'support'
  final List<String> permissions; // قائمة الصلاحيات الممنوحة لهذا الدور
  final bool isActive;

  RoleModel({
    required this.id,
    required this.name,
    required this.permissions,
    required this.isActive,
  });

  factory RoleModel.fromFirestore(Map<String, dynamic> data, String id) {
    return RoleModel(
      id: id,
      name: data['name'] ?? '',
      permissions: List<String>.from(data['permissions'] ?? []),
      isActive: data['isActive'] ?? true,
    );
  }

  Map<String, dynamic> toMap() {
    return {
      'name': name,
      'permissions': permissions,
      'isActive': isActive,
    };
  }
}

// تعريف ثابت للصلاحيات المتاحة في النظام
class PermissionConstants {
  static const String viewUsers = 'view_users';
  static const String manageUsers = 'manage_users';
  static const String viewDevices = 'view_devices';
  static const String manageDevices = 'manage_devices';
  static const String viewSessions = 'view_sessions';
  static const String manageSessions = 'manage_sessions';
  static const String viewAlerts = 'view_alerts';
  static const String manageAlerts = 'manage_alerts';
  static const String viewReports = 'view_reports';
  static const String manageRoles = 'manage_roles';
}
