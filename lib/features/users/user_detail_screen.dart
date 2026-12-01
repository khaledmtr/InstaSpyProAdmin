import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../../models/user_model.dart';
import '../../repositories/user_repository.dart';
import '../../providers/auth_provider.dart';

class UserDetailScreen extends StatelessWidget {
  final UserModel user;

  const UserDetailScreen({super.key, required this.user});

  Future<void> _toggleStatus(BuildContext context) async {
    final newUserStatus = user.status == 'active' ? 'suspended' : 'active';
    
    try {
      await UserRepository().updateUserStatus(user.id, newUserStatus);
      
      // إظهار رسالة نجاح
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text('User ${newUserStatus == 'active' ? 'activated' : 'suspended'} successfully')),
      );
      
      // العودة للخلف لتحديث القائمة
      Navigator.pop(context);
    } catch (e) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text('Error updating user: $e')),
      );
    }
  }

  Future<void> _changeRole(BuildContext context, String newRole) async {
    try {
      await UserRepository().updateUserRole(user.id, newRole);
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text('Role updated to $newRole')),
      );
      Navigator.pop(context);
    } catch (e) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text('Error updating role: $e')),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFF121212),
      appBar: AppBar(
        backgroundColor: const Color(0xFF1A237E),
        title: const Text('User Details'),
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // معلومات المستخدم الأساسية
            Card(
              color: const Color(0xFF1E1E1E),
              child: Padding(
                padding: const EdgeInsets.all(16.0),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Row(
                      children: [
                        CircleAvatar(
                          radius: 30,
                          backgroundColor: user.status == 'active' ? Colors.green : Colors.red,
                          child: Text(user.displayName[0].toUpperCase(), style: const TextStyle(fontSize: 24, color: Colors.white)),
                        ),
                        const SizedBox(width: 16),
                        Expanded(
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text(user.displayName, style: const TextStyle(fontSize: 20, fontWeight: FontWeight.bold, color: Colors.white)),
                              Text(user.email, style: const TextStyle(color: Colors.grey)),
                            ],
                          ),
                        ),
                      ],
                    ),
                    const Divider(),
                    _buildInfoRow('Status', user.status),
                    _buildInfoRow('Role', user.role),
                    _buildInfoRow('Devices', '${user.devicesCount}'),
                    _buildInfoRow('Created At', user.createdAt.toString().split(' ')[0]),
                  ],
                ),
              ),
            ),
            
            const SizedBox(height: 24),
            
            // أجراءات الإدارة
            const Text('Admin Actions', style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold, color: Colors.white)),
            const SizedBox(height: 16),
            
            ElevatedButton.icon(
              onPressed: () => _toggleStatus(context),
              icon: Icon(user.status == 'active' ? Icons.block : Icons.check_circle, color: Colors.white),
              label: Text(user.status == 'active' ? 'Suspend User' : 'Activate User'),
              style: ElevatedButton.styleFrom(
                backgroundColor: user.status == 'active' ? Colors.red : Colors.green,
                minimumSize: const Size(double.infinity, 50),
              ),
            ),
            
            const SizedBox(height: 16),
            
            DropdownButtonFormField<String>(
              value: user.role,
              decoration: const InputDecoration(
                labelText: 'Change Role',
                border: OutlineInputBorder(),
              ),
              items: const [
                DropdownMenuItem(value: 'super_admin', child: Text('Super Admin')),
                DropdownMenuItem(value: 'admin', child: Text('Admin')),
                DropdownMenuItem(value: 'support', child: Text('Support')),
                DropdownMenuItem(value: 'user', child: Text('User')),
              ],
              onChanged: (value) {
                if (value != null) {
                  _changeRole(context, value);
                }
              },
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildInfoRow(String label, String value) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 8.0),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Text(label, style: const TextStyle(color: Colors.grey)),
          Text(value, style: const TextStyle(color: Colors.white, fontWeight: FontWeight.bold)),
        ],
      ),
    );
  }
}
