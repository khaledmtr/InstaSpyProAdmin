import 'package:flutter/material.dart';
import '../../repositories/role_repository.dart';
import '../../models/role_model.dart';
import '../../models/role_model.dart' as rm;

class RolesManagementScreen extends StatefulWidget {
  const RolesManagementScreen({super.key});

  @override
  State<RolesManagementScreen> createState() => _RolesManagementScreenState();
}

class _RolesManagementScreenState extends State<RolesManagementScreen> {
  final RoleRepository _roleRepo = RoleRepository();
  Map<String, List<String>> _rolePermissions = {};
  bool _isLoading = true;

  @override
  void initState() {
    super.initState();
    _loadRoles();
  }

  Future<void> _loadRoles() async {
    setState(() => _isLoading = true);
    
    // تحميل الأدوار من Firestore
    final rolesSnapshot = await _roleRepo._firestore.collection('roles').get();
    
    final Map<String, List<String>> tempPermissions = {};
    for (var doc in rolesSnapshot.docs) {
      final role = RoleModel.fromFirestore(doc.data(), doc.id);
      tempPermissions[role.name] = role.permissions;
    }

    setState(() {
      _rolePermissions = tempPermissions;
      _isLoading = false;
    });
  }

  void _togglePermission(String roleName, String permission) {
    setState(() {
      final perms = List<String>.from(_rolePermissions[roleName] ?? []);
      if (perms.contains(permission)) {
        perms.remove(permission);
      } else {
        perms.add(permission);
      }
      _rolePermissions[roleName] = perms;
    });
  }

  Future<void> _saveChanges(String roleName) async {
    final role = await _roleRepo.getRoleByName(roleName);
    if (role != null) {
      await _roleRepo.updateRolePermissions(role.id, _rolePermissions[roleName] ?? []);
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text('تم تحديث صلاحيات $roleName بنجاح')),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    if (_isLoading) {
      return const Center(child: CircularProgressIndicator());
    }

    return Scaffold(
      backgroundColor: const Color(0xFF121212),
      appBar: AppBar(
        backgroundColor: const Color(0xFF1A237E),
        title: const Text('Manage Roles'),
      ),
      body: ListView.builder(
        itemCount: _rolePermissions.keys.length,
        itemBuilder: (context, index) {
          final roleName = _rolePermissions.keys.elementAt(index);
          final permissions = _rolePermissions[roleName] ?? [];

          return Card(
            margin: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
            color: const Color(0xFF1E1E1E),
            child: ExpansionTile(
              title: Text(
                roleName.toUpperCase(),
                style: const TextStyle(color: Colors.white, fontWeight: FontWeight.bold),
              ),
              children: [
                Padding(
                  padding: const EdgeInsets.all(16.0),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      const Text(
                        'Available Permissions:',
                        style: TextStyle(color: Colors.grey),
                      ),
                      const SizedBox(height: 8),
                      Wrap(
                        spacing: 8,
                        runSpacing: 8,
                        children: rm.PermissionConstants.values.map((perm) {
                          final isSelected = permissions.contains(perm);
                          return FilterChip(
                            label: Text(perm),
                            selected: isSelected,
                            onSelected: (_) => _togglePermission(roleName, perm),
                            backgroundColor: const Color(0xFF1E1E1E),
                            selectedColor: const Color(0xFF1A237E),
                            labelStyle: TextStyle(
                              color: isSelected ? Colors.white : Colors.grey,
                            ),
                          );
                        }).toList(),
                      ),
                      const SizedBox(height: 16),
                      ElevatedButton(
                        onPressed: () => _saveChanges(roleName),
                        child: const Text('Save Changes'),
                      ),
                    ],
                  ),
                ),
              ],
            ),
          );
        },
      ),
    );
  }
}
