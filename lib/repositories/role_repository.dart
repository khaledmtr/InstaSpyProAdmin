import 'package:cloud_firestore/cloud_firestore.dart';

class RoleRepository {
  final FirebaseFirestore _firestore = FirebaseFirestore.instance;

  Future getRoles() async {
    try {
      final snapshot = await _firestore.collection('roles').get();
      final List result = [];
      for (final doc in snapshot.docs) {
        final rawData = doc.data();
        final Map item = {'id': doc.id};
        rawData.forEach((key, value) {
          item[key] = value;
        });
        result.add(item);
      }
      return result;
    } catch (e) {
      print('Error loading roles: $e');
      rethrow;
    }
  }

  Future updateRolePermissions(String roleId, List permissions) async {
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
