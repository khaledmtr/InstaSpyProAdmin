import 'package:cloud_firestore/cloud_firestore.dart';
import '../models/device_model.dart';

class DeviceRepository {
  final FirebaseFirestore _firestore = FirebaseFirestore.instance;

  // الحصول على جميع الأجهزة
  Stream<List<DeviceModel>> getDevicesStream() {
    return _firestore.collection('devices')
        .orderBy('lastSeen', descending: true)
        .snapshots()
        .map((snapshot) {
      return snapshot.docs.map((doc) {
        return DeviceModel.fromFirestore(doc.data(), doc.id);
      }).toList();
    });
  }

  // الحصول على أجهزة مستخدم معين
  Stream<List<DeviceModel>> getDevicesByUserId(String userId) {
    return _firestore.collection('devices')
        .where('userId', isEqualTo: userId)
        .orderBy('lastSeen', descending: true)
        .snapshots()
        .map((snapshot) {
      return snapshot.docs.map((doc) {
        return DeviceModel.fromFirestore(doc.data(), doc.id);
      }).toList();
    });
  }

  // تحديث حالة الجهاز
  Future<void> updateDeviceStatus(String deviceId, String status) async {
    try {
      await _firestore.collection('devices').doc(deviceId).update({
        'status': status,
        'lastSeen': FieldValue.serverTimestamp(),
      });
    } catch (e) {
      print('Error updating device status: $e');
      rethrow;
    }
  }

  // تحديث الأذونات
  Future<void> updatePermissions(String deviceId, Map<String, dynamic> permissions) async {
    try {
      await _firestore.collection('devices').doc(deviceId).update({
        'permissions': permissions,
      });
    } catch (e) {
      print('Error updating permissions: $e');
      rethrow;
    }
  }
}
