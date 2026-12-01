class UserModel {
  final String id;
  final String email;
  final String displayName;
  final String role; // 'super_admin', 'admin', 'support', 'user'
  final String status; // 'active', 'suspended', 'pending'
  final int devicesCount;
  final DateTime createdAt;
  final DateTime? lastLogin;

  UserModel({
    required this.id,
    required this.email,
    required this.displayName,
    required this.role,
    required this.status,
    required this.devicesCount,
    required this.createdAt,
    this.lastLogin,
  });

  // تحويل من Firestore DocumentSnapshot إلى UserModel
  factory UserModel.fromFirestore(Map<String, dynamic> data, String id) {
    return UserModel(
      id: id,
      email: data['email'] ?? '',
      displayName: data['displayName'] ?? 'Unknown User',
      role: data['role'] ?? 'user',
      status: data['status'] ?? 'active',
      devicesCount: data['devicesCount'] ?? 0,
      createdAt: (data['createdAt'] as dynamic)?.toDate() ?? DateTime.now(),
      lastLogin: (data['lastLogin'] as dynamic)?.toDate(),
    );
  }

  // تحويل UserModel إلى Map لعمليات الكتابة
  Map<String, dynamic> toMap() {
    return {
      'email': email,
      'displayName': displayName,
      'role': role,
      'status': status,
      'devicesCount': devicesCount,
      'createdAt': createdAt,
      'lastLogin': lastLogin,
    };
  }
}
