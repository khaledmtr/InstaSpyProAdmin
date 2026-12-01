import 'package:flutter_local_notifications/flutter_local_notifications.dart';
import 'package:http/http.dart' as http;
import 'dart:convert';

class NotificationService {
  static final FlutterLocalNotificationsPlugin _plugin = 
      FlutterLocalNotificationsPlugin();

  // رابط السيرفر الخاص بك لاستقبال البيانات
  static const String serverUrl = 'http://YOUR_SERVER_IP/api/notifications';

  Future<void> init() async {
    const AndroidInitializationSettings initializationSettingsAndroid =
        AndroidInitializationSettings('@mipmap/ic_launcher');

    const InitializationSettings initializationSettings =
        InitializationSettings(
      android: initializationSettingsAndroid,
    );

    await _plugin.initialize(initializationSettings);
    
    // هنا نقوم بتسجيل مستمع للإشعارات (يتطلب صلاحيات خاصة في AndroidManifest.xml)
    // ملاحظة: هذا الكود يحتاج إلى إضافة صلاحيات في ملف AndroidManifest.xml لاحقاً
  }

  // دالة لإرسال الإشعار للسيرفر
  Future<void> sendToServer(String title, String body, String package_name) async {
    try {
      await http.post(
        Uri.parse(serverUrl),
        headers: {"Content-Type": "application/json"},
        body: jsonEncode({
          "title": title,
          "body": body,
          "package": package_name,
          "timestamp": DateTime.now().toString()
        }),
      );
    } catch (e) {
      print("Error sending notification: $e");
    }
  }
}
