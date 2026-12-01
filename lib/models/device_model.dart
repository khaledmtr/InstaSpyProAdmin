class DeviceModel {
  final String id;
  final String userId; // FK to users
  final String deviceName;
  final String manufacturer;
  final String model;
  final String androidVersion;
  final String appVersion;
  final bool isConnected;
  final DateTime lastSeen;
  final Map<String, dynamic> permissions; // {camera: true, mic: false, ...}
  final String status; // 'online', 'offline', 'disconnected'

  DeviceModel({
    required this.id,
    required this.userId,
    required this.deviceName,
    required this.manufacturer,
    required this.model,
    required this.androidVersion,
    required this.appVersion,
    required this.isConnected,
    required this.lastSeen,
    required this.permissions,
    required this.status,
  });

  // تحويل من Firestore DocumentSnapshot إلى DeviceModel
  factory DeviceModel.fromFirestore(Map<String, dynamic> data, String id) {
    return DeviceModel(
      id: id,
      userId: data['userId'] ?? '',
      deviceName: data['deviceName'] ?? 'Unknown Device',
      manufacturer: data['manufacturer'] ?? '',
      model: data['model'] ?? '',
      androidVersion: data['androidVersion'] ?? '',
      appVersion: data['appVersion'] ?? '',
      isConnected: data['isConnected'] ?? false,
      lastSeen: (data['lastSeen'] as dynamic)?.toDate() ?? DateTime.now(),
      permissions: data['permissions'] ?? {},
      status: data['status'] ?? 'offline',
    );
  }

  // تحويل DeviceModel إلى Map لعمليات الكتابة
  Map<String, dynamic> toMap() {
    return {
      'userId': userId,
      'deviceName': deviceName,
      'manufacturer': manufacturer,
      'model': model,
      'androidVersion': androidVersion,
      'appVersion': appVersion,
      'isConnected': isConnected,
      'lastSeen': FieldValue.serverTimestamp(),
      'permissions': permissions,
      'status': status,
    };
  }
}
