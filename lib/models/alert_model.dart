class AlertModel {
  final String id;
  final String type; // 'login', 'device_link', 'permission_change', 'sos', 'geofence'
  final String severity; // 'low', 'medium', 'high', 'critical'
  final String message;
  final String? relatedUserId;
  final String? relatedDeviceId;
  final bool isRead;
  final DateTime createdAt;

  AlertModel({
    required this.id,
    required this.type,
    required this.severity,
    required this.message,
    this.relatedUserId,
    this.relatedDeviceId,
    required this.isRead,
    required this.createdAt,
  });

  // تحويل من Firestore DocumentSnapshot إلى AlertModel
  factory AlertModel.fromFirestore(Map<String, dynamic> data, String id) {
    return AlertModel(
      id: id,
      type: data['type'] ?? '',
      severity: data['severity'] ?? 'low',
      message: data['message'] ?? '',
      relatedUserId: data['relatedUserId'],
      relatedDeviceId: data['relatedDeviceId'],
      isRead: data['isRead'] ?? false,
      createdAt: (data['createdAt'] as dynamic)?.toDate() ?? DateTime.now(),
    );
  }

  // تحويل AlertModel إلى Map لعمليات الكتابة
  Map<String, dynamic> toMap() {
    return {
      'type': type,
      'severity': severity,
      'message': message,
      'relatedUserId': relatedUserId,
      'relatedDeviceId': relatedDeviceId,
      'isRead': isRead,
      'createdAt': FieldValue.serverTimestamp(),
    };
  }
}
