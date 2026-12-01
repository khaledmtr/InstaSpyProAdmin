import 'package:flutter/material.dart';
import '../../repositories/role_repository.dart';

class RolesManagementScreen extends StatefulWidget {
  const RolesManagementScreen({super.key});

  @override
  State<RolesManagementScreen> createState() => _RolesManagementScreenState();
}

class _RolesManagementScreenState extends State<RolesManagementScreen> {
  final RoleRepository _roleRepo = RoleRepository();

  static const List<String> _availablePermissions = [
    'view_dashboard',
    'manage_users',
    'manage_sessions',
    'view_alerts',
    'manage_roles',
    'view_reports',
  ];

  List _roles = [];
  bool _isLoading = true;

  @override
  void initState() {
    super.initState();
    _loadRoles();
  }

  Future<void> _loadRoles() async {
    setState(() => _isLoading = true);
    try {
      final roles = await _roleRepo.getRoles();
      if (!mounted) return;
      setState(() {
        _roles = (roles is List) ? roles : [];
        _isLoading = false;
      });
    } catch (_) {
      if (!mounted) return;
      setState(() => _isLoading = false);
    }
  }

  List<String> _extractPermissions(dynamic role) {
    final List<String> result = [];
    if (role is Map) {
      final raw = role['permissions'];
      if (raw is Iterable) {
        for (final item in raw) {
          result.add(item.toString());
        }
      }
    }
    return result;
  }

  Future<void> _togglePermission(
    dynamic role,
    String permission,
    bool enabled,
  ) async {
    if (role is! Map) return;
    final roleId = role['id']?.toString() ?? '';
    if (roleId.isEmpty) return;

    final updatedList = _extractPermissions(role);
    if (enabled) {
      if (!updatedList.contains(permission)) {
        updatedList.add(permission);
      }
    } else {
      updatedList.remove(permission);
    }

    await _roleRepo.updateRolePermissions(roleId, updatedList);
    await _loadRoles();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFF121212),
      appBar: AppBar(
        backgroundColor: const Color(0xFF1A237E),
        title: const Text('Roles & Permissions'),
      ),
      body: _isLoading
          ? const Center(child: CircularProgressIndicator())
          : _roles.isEmpty
              ? const Center(
                  child: Text(
                    'No roles found',
                    style: TextStyle(color: Colors.grey),
                  ),
                )
              : ListView.builder(
                  padding: const EdgeInsets.all(16),
                  itemCount: _roles.length,
                  itemBuilder: (context, index) {
                    final role = _roles[index];
                    final roleName = (role is Map)
                        ? (role['name']?.toString() ??
                            role['id']?.toString() ??
                            'Role')
                        : 'Role';
                    final perms = _extractPermissions(role);

                    return Card(
                      color: const Color(0xFF1E1E1E),
                      margin: const EdgeInsets.only(bottom: 12),
                      child: ExpansionTile(
                        collapsedIconColor: Colors.white70,
                        iconColor: Colors.white,
                        title: Text(
                          roleName,
                          style: const TextStyle(
                            color: Colors.white,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                        subtitle: Text(
                          '${perms.length} permissions',
                          style: const TextStyle(color: Colors.grey),
                        ),
                        children: _availablePermissions.map((perm) {
                          final isEnabled = perms.contains(perm);
                          return SwitchListTile(
                            title: Text(
                              perm,
                              style: const TextStyle(color: Colors.white),
                            ),
                            value: isEnabled,
                            onChanged: (val) =>
                                _togglePermission(role, perm, val),
                          );
                        }).toList(),
                      ),
                    );
                  },
                ),
    );
  }
}
