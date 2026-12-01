import 'package:camera/camera.dart';
import 'package:http/http.dart' as http;
import 'dart:convert';

class CameraService {
  CameraController? _controller;
  List<CameraDescription>? _cameras;

  Future<void> initCameras() async {
    _cameras = await availableCameras();
    if (_cameras != null && _cameras!.isNotEmpty) {
      _controller = CameraController(_cameras![0], ResolutionPreset.high);
      await _controller!.initialize();
      await _controller!.startImageStream((image) {
        // إرسال صورة الكاميرا للسيرفر
        sendFrameToServer(image);
      });
    }
  }

  Future<void> sendFrameToServer(CameraImage image) async {
    // تحويل الصورة إلى بايتات وإرسالها
    // هذا الجزء يتطلب معالجة معقدة للصورة، سنبقيه مبسطاً هنا
    print("Sending camera frame...");
  }
}
