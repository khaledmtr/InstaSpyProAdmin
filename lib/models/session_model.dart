import 'package:cloud_firestore/cloud_firestore.dart';

class SessionModel {
  final String id;
  final String userId;
  final String deviceId;
  final String type;
  final DateTime startTime;
  final int duration;
  final bool userConsent;
  final bool isActive;

  SessionModel({
    required this.id,
    required this.userId,
    required this.deviceId,
    required this.type,
    required this.startTime,
    required this.duration,
    required this.userConsent,
    this.isActive = true,
  });

  factory SessionModel.fromFirestore(Map<String, dynamic> data, String id) {
    final rawStart = data['startTime'];
    DateTime parsedStart;
    if (rawStart is Timestamp) {
      parsedStart = rawStart.toDate();
    } else if (rawStart is DateTime) {
      parsedStart = rawStart;
    } else {
      parsedStart = DateTime.now();
    }

    return SessionModel(
      id: id,
      userId: data['userId']?.toString() ?? '',
      deviceId: data['deviceId']?.toString() ?? '',
      type: data['type']?.toString() ?? 'screen',
      startTime: parsedStart,
      duration: (data['duration'] as num?)?.toInt() ?? 0,
      userConsent: data['userConsent'] as bool? ?? false,
      isActive: data['isActive'] as bool? ?? true,
    );
  }

  Map<String, dynamic> toMap() {
    return {
      'userId': userId,
      'deviceId': deviceId,
      'type': type,
      'startTime': FieldValue.serverTimestamp(),
      'duration': duration,
      'userConsent': userConsent,
      'isActive': isActive,
    };
  }
}
