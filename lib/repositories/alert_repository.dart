import 'package:cloud_firestore/cloud_firestore.dart';
import '../models/alert_model.dart';

class AlertRepository {
  final FirebaseFirestore _firestore = FirebaseFirestore.instance;

  // الحصول على جميع التنبيهات غير المقروءة للأدمن الحالي
  Stream<List<AlertModel>> getUnreadAlertsStream(String adminId) {
    return _firestore.collection('alerts')
        .where('isRead', isEqualTo: false)
        .orderBy('createdAt', descending: true)
        .snapshots()
        .map((snapshot) {
      return snapshot.docs.map((doc) {
        return AlertModel.fromFirestore(doc.data(), doc.id);
      }).toList();
    });
  }

  // الحصول على جميع التنبيهات (مع الفلترة)
  Stream<List<AlertModel>> getAllAlertsStream({String? severity, String? type}) {
    Query query = _firestore.collection('alerts').orderBy('createdAt', descending: true);
    
    if (severity != null) {
      query = query.where('severity', isEqualTo: severity);
    }
    
    if (type != null) {
      query = query.where('type', isEqualTo: type);
    }

    return query.snapshots().map((snapshot) {
      return snapshot.docs.map((doc) {
        return AlertModel.fromFirestore(doc.data(), doc.id);
      }).toList();
    });
  }

  // تحديد تنبيه كمقروء
  Future<void> markAsRead(String alertId) async {
    try {
      await _firestore.collection('alerts').doc(alertId).update({
        'isRead': true,
      });
    } catch (e) {
      print('Error marking alert as read: $e');
      rethrow;
    }
  }

  // حذف تنبيه
  Future<void> deleteAlert(String alertId) async {
    try {
      await _firestore.collection('alerts').doc(alertId).delete();
    } catch (e) {
      print('Error deleting alert: $e');
      rethrow;
    }
  }
}
