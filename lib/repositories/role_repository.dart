import 'package:cloud_firestore/cloud_firestore.dart';
import '../models/role_model.dart';

class RoleRepository {
  final FirebaseFirestore _firestore = FirebaseFirestore.instance;

  // الحصول على جميع الأدوار النشطة
  Stream<List<RoleModel>> getActiveRolesStream() {
    return _firestore.collection('roles')
        .where('isActive', isEqualTo: true)
        .snapshots()
        .map((snapshot) {
      return snapshot.docs.map((doc) {
        return RoleModel.fromFirestore(doc.data(), doc.id);
      }).toList();
    });
  }

  // الحصول على دور معين حسب الاسم
  Future<RoleModel?> getRoleByName(String roleName) async {
    try {
      final snapshot = await _firestore.collection('roles')
          .where('name', isEqualTo: roleName)
          .limit(1)
          .get();
      
      if (snapshot.docs.isEmpty) return null;
      
      return RoleModel.fromFirestore(snapshot.docs.first.data(), snapshot.docs.first.id);
    } catch (e) {
      print('Error fetching role: $e');
      return null;
    }
  }

  // تحديث صلاحيات دور معين
  Future<void> updateRolePermissions(String roleId, List<String> permissions) async {
    try {
      await _firestore.collection('roles').doc(roleId).update({
        'permissions': permissions,
      });
    } catch (e) {
      print('Error updating role permissions: $e');
      rethrow;
    }
  }
}
