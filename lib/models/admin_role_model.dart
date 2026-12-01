enum UserRole {
  superAdmin,
  admin,
  support;

  bool get isSuperAdmin => this == UserRole.superAdmin;
  bool get canManageUsers => this == UserRole.superAdmin || this == UserRole.admin;
  bool get canViewLogs => this == UserRole.superAdmin;
}

class AdminProfile {
  final String id;
  final String email;
  final UserRole role;
  final DateTime createdAt;

  AdminProfile({
    required this.id,
    required this.email,
    required this.role,
    required this.createdAt,
  });

  // طريقة للتحقق من الصلاحيات ديناميكياً
  bool hasPermission(String permission) {
    switch (permission) {
      case 'manage_users':
        return role.canManageUsers;
      case 'view_audit_logs':
        return role.canViewLogs;
      default:
        return false;
    }
  }
}
