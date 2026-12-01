import 'package:cloud_firestore/cloud_firestore.dart';
import '../models/session_model.dart';

class SessionRepository {
  final FirebaseFirestore _firestore = FirebaseFirestore.instance;

  // الحصول على جميع الجلسات النشطة
  Stream<List<SessionModel>> getActiveSessionsStream() {
    return _firestore.collection('sessions')
        .where('isActive', isEqualTo: true)
        .orderBy('startTime', descending: true)
        .snapshots()
        .map((snapshot) {
      return snapshot.docs.map((doc) {
        return SessionModel.fromFirestore(doc.data(), doc.id);
      }).toList();
    });
  }

  // الحصول على جلسات جهاز معين
  Stream<List<SessionModel>> getSessionsByDeviceId(String deviceId) {
    return _firestore.collection('sessions')
        .where('deviceId', isEqualTo: deviceId)
        .orderBy('startTime', descending: true)
        .snapshots()
        .map((snapshot) {
      return snapshot.docs.map((doc) {
        return SessionModel.fromFirestore(doc.data(), doc.id);
      }).toList();
    });
  }

  // إيقاف جلسة
  Future<void> stopSession(String sessionId) async {
    try {
      await _firestore.collection('sessions').doc(sessionId).update({
        'isActive': false,
      });
    } catch (e) {
      print('Error stopping session: $e');
      rethrow;
    }
  }

  // بدء جلسة جديدة
  Future<void> startSession(SessionModel session) async {
    try {
      await _firestore.collection('sessions').add(session.toMap());
    } catch (e) {
      print('Error starting session: $e');
      rethrow;
    }
  }
}
