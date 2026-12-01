import 'package:cloud_firestore/cloud_firestore.dart';
import '../models/alert_model.dart';

class AlertRepository {
  final FirebaseFirestore _firestore = FirebaseFirestore.instance;

  Stream<List<AlertModel>> getRecentAlertsStream({int limit = 20}) {
    return _firestore
        .collection('alerts')
        .orderBy('createdAt', descending: true)
        .limit(limit)
        .snapshots()
        .map((snapshot) {
          return snapshot.docs.map((doc) {
            final data = doc.data() as Map<String, dynamic>? ?? <String, dynamic>{};
            return AlertModel.fromFirestore(data, doc.id);
          }).toList();
        });
  }

  Stream<List<AlertModel>> getUnreadAlertsStream(String adminId) {
    return _firestore
        .collection('alerts')
        .where('isRead', isEqualTo: false)
        .orderBy('createdAt', descending: true)
        .snapshots()
        .map((snapshot) {
          return snapshot.docs.map((doc) {
            final data = doc.data() as Map<String, dynamic>? ?? <String, dynamic>{};
            return AlertModel.fromFirestore(data, doc.id);
          }).toList();
        });
  }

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
        final data = doc.data() as Map<String, dynamic>? ?? <String, dynamic>{};
        return AlertModel.fromFirestore(data, doc.id);
      }).toList();
    });
  }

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

  Future<void> deleteAlert(String alertId) async {
    try {
      await _firestore.collection('alerts').doc(alertId).delete();
    } catch (e) {
      print('Error deleting alert: $e');
      rethrow;
    }
  }
}
