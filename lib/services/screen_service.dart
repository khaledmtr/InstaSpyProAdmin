import 'package:flutter_webrtc/flutter_webrtc.dart';
import 'package:http/http.dart' as http;

class ScreenService {
  static RTCPeerConnection? _peerConnection;
  static RTCDataChannel? _dataChannel;

  // تهيئة الاتصال بالسيرفر
  Future<void> startScreenCapture() async {
    // إنشاء اتصال WebRTC
    _peerConnection = await createPeerConnection({
      'iceServers': [{'urls': ['stun:stun.l.google.com:19302']}]
    });

    // إضافة قناة بيانات للتحكم عن بعد (Remote Touch)
    _dataChannel = _peerConnection!.createDataChannel('control');
    
    _dataChannel!.onMessage = (RTCDataChannelMessage event) {
      // استقبال نقرات الشاشة من الأدمن
      var data = utf8.decode(event.data.buffer.asUint8List());
      print("Received touch command: $data");
      // هنا يتم محاكاة النقر على الشاشة
    };
  }

  // إيقاف البث
  Future<void> stopScreenCapture() async {
    await _peerConnection?.close();
    _peerConnection = null;
  }
}
