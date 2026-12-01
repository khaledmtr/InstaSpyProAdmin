import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';

class AuditLogService {
  final FirebaseFirestore _firestore = FirebaseFirestore.instance;
  final FirebaseAuth _auth = FirebaseAuth.instance;

  // تسجيل عملية إدارية
  Future<void> logAction({
    required String action,
    required String targetUserId,
    Map<String, dynamic>? details,
  }) async {
    final user = _auth.currentUser;
    if (user == null) return;

    await _firestore.collection('auditLogs').add({
      'adminId': user.uid,
      'adminEmail': user.email,
      'action': action,
      'targetUserId': targetUserId,
      'details': details ?? {},
      'timestamp': FieldValue.serverTimestamp(),
      'ipAddress': 'Unknown', // يمكن إضافته لاحقاً عبر Cloud Functions
    });
  }

  // جلب سجلات التدقيق للأدمن الحالي
  Stream<QuerySnapshot> getAuditLogs() {
    final user = _auth.currentUser;
    if (user == null) return const Stream.empty();

    return _firestore
        .collection('auditLogs')
        .where('adminId', isEqualTo: user.uid)
        .orderBy('timestamp', descending: true)
        .snapshots();
  }
}
