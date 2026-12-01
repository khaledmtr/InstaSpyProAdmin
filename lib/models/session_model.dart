class SessionModel {
  final String id;
  final String deviceId;
  final String userId;
  final String type; // 'screen', 'camera', 'mic', 'location'
  final DateTime startTime;
  final int duration; // بالثواني
  final bool isActive;
  final bool userConsent;
  final String adminId;

  SessionModel({
    required this.id,
    required this.deviceId,
    required this.userId,
    required this.type,
    required this.startTime,
    required this.duration,
    required this.isActive,
    required this.userConsent,
    required this.adminId,
  });

  // تحويل من Firestore DocumentSnapshot إلى SessionModel
  factory SessionModel.fromFirestore(Map<String, dynamic> data, String id) {
    return SessionModel(
      id: id,
      deviceId: data['deviceId'] ?? '',
      userId: data['userId'] ?? '',
      type: data['type'] ?? '',
      startTime: (data['startTime'] as dynamic)?.toDate() ?? DateTime.now(),
      duration: data['duration'] ?? 0,
      isActive: data['isActive'] ?? false,
      userConsent: data['userConsent'] ?? false,
      adminId: data['adminId'] ?? '',
    );
  }

  // تحويل SessionModel إلى Map لعمليات الكتابة
  Map<String, dynamic> toMap() {
    return {
      'deviceId': deviceId,
      'userId': userId,
      'type': type,
      'startTime': FieldValue.serverTimestamp(),
      'duration': duration,
      'isActive': isActive,
      'userConsent': userConsent,
      'adminId': adminId,
    };
  }
}
