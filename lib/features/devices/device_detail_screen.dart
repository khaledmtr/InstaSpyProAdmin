import 'package:flutter/material.dart';
import '../../models/device_model.dart';

class DeviceDetailScreen extends StatelessWidget {
  final DeviceModel device;

  const DeviceDetailScreen({super.key, required this.device});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFF121212),
      appBar: AppBar(
        backgroundColor: const Color(0xFF1A237E),
        title: const Text('Device Details'),
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // معلومات الجهاز الأساسية
            Card(
              color: const Color(0xFF1E1E1E),
              child: Padding(
                padding: const EdgeInsets.all(16.0),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Row(
                      children: [
                        CircleAvatar(
                          radius: 30,
                          backgroundColor: device.status == 'online' ? Colors.green : Colors.grey,
                          child: Icon(
                            Icons.phone_iphone,
                            size: 30,
                            color: Colors.white,
                          ),
                        ),
                        const SizedBox(width: 16),
                        Expanded(
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text(device.deviceName, style: const TextStyle(fontSize: 20, fontWeight: FontWeight.bold, color: Colors.white)),
                              Text('${device.manufacturer} ${device.model}', style: const TextStyle(color: Colors.grey)),
                            ],
                          ),
                        ),
                      ],
                    ),
                    const Divider(),
                    _buildInfoRow('Android Version', device.androidVersion),
                    _buildInfoRow('App Version', device.appVersion),
                    _buildInfoRow('Status', device.status),
                    _buildInfoRow('Last Seen', device.lastSeen.toString().split(' ')[0]),
                  ],
                ),
              ),
            ),
            
            const SizedBox(height: 24),
            
            // الأذونات
            const Text('Permissions', style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold, color: Colors.white)),
            const SizedBox(height: 16),
            
            GridView.count(
              crossAxisCount: 2,
              shrinkWrap: true,
              physics: const NeverScrollableScrollPhysics(),
              childAspectRatio: 2.5,
              children: [
                _buildPermissionCard('Camera', device.permissions['camera'] ?? false),
                _buildPermissionCard('Microphone', device.permissions['mic'] ?? false),
                _buildPermissionCard('Location', device.permissions['location'] ?? false),
                _buildPermissionCard('Storage', device.permissions['storage'] ?? false),
              ],
            ),
            
            const SizedBox(height: 24),
            
            // سجل الأحداث الأمنية (محاكاة)
            const Text('Security Events Log', style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold, color: Colors.white)),
            const SizedBox(height: 16),
            
            ListView.builder(
              shrinkWrap: true,
              physics: const NeverScrollableScrollPhysics(),
              itemCount: 5, // محاكاة لـ 5 أحداث
              itemBuilder: (context, index) {
                return ListTile(
                  leading: const Icon(Icons.event_note, color: Colors.blue),
                  title: const Text('New Login Detected', style: TextStyle(color: Colors.white)),
                  subtitle: const Text('From IP 192.168.1.1', style: TextStyle(color: Colors.grey)),
                  trailing: Text('${index + 1}h ago', style: const TextStyle(color: Colors.grey, fontSize: 12)),
                );
              },
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildInfoRow(String label, String value) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 8.0),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Text(label, style: const TextStyle(color: Colors.grey)),
          Text(value, style: const TextStyle(color: Colors.white, fontWeight: FontWeight.bold)),
        ],
      ),
    );
  }

  Widget _buildPermissionCard(String title, bool isGranted) {
    return Card(
      color: isGranted ? const Color(0xFF1B5E20) : const Color(0xFF4A148),
      child: Center(
        child: Text(
          '$title: ${isGranted ? "Granted" : "Denied"}',
          style: const TextStyle(color: Colors.white, fontWeight: FontWeight.bold),
        ),
      ),
    );
  }
}
