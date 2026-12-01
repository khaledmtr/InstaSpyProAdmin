import 'package:cloud_firestore/cloud_firestore.dart';

class RoleRepository {
  final FirebaseFirestore _firestore = FirebaseFirestore.instance;

  Future<List>> getRoles() async {
    try {
      final snapshot = await _firestore.collection('roles').get();
      return snapshot.docs.map((doc) {
        final data = doc.data();
        return {
          'id': doc.id,
          ...data,
        };
      }).toList();
    } catch (e) {
      print('Error loading roles: $e');
      rethrow;
    }
  }

  Future<void> updateRolePermissions(
    String roleId,
    List<String> permissions,
  ) async {
    try {
      await _firestore.collection('roles').doc(roleId).set(
        {'permissions': permissions},
        SetOptions(merge: true),
      );
    } catch (e) {
      print('Error updating permissions: $e');
      rethrow;
    }
  }
}
