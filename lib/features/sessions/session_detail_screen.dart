import 'package:flutter/material.dart';
import '../../models/session_model.dart';
import '../../repositories/session_repository.dart';

class SessionDetailScreen extends StatelessWidget {
  final SessionModel session;

  const SessionDetailScreen({super.key, required this.session});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFF121212),
      appBar: AppBar(
        backgroundColor: const Color(0xFF1A237E),
        title: const Text('Session Details'),
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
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
                          backgroundColor: Colors.green,
                          child: Icon(
                            _getSessionIcon(session.type),
                            size: 30,
                            color: Colors.white,
                          ),
                        ),
                        const SizedBox(width: 16),
                        Expanded(
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text(
                                _getTypeName(session.type),
                                style: const TextStyle(
                                  fontSize: 20,
                                  fontWeight: FontWeight.bold,
                                  color: Colors.white,
                                ),
                              ),
                              Text(
                                'Session ID: ${session.id}',
                                style: const TextStyle(color: Colors.grey),
                              ),
                            ],
                          ),
                        ),
                      ],
                    ),
                    const Divider(),
                    _buildInfoRow('Device ID', session.deviceId),
                    _buildInfoRow('User ID', session.userId),
                    _buildInfoRow(
                      'Start Time',
                      session.startTime.toString().split(' ')[0],
                    ),
                    _buildInfoRow('Duration', '${session.duration}s'),
                    _buildInfoRow(
                      'User Consent',
                      session.userConsent ? 'Granted' : 'Denied',
                    ),
                  ],
                ),
              ),
            ),
            const SizedBox(height: 24),
            Center(
              child: ElevatedButton.icon(
                onPressed: () {
                  SessionRepository().stopSession(session.id);
                  ScaffoldMessenger.of(context).showSnackBar(
                    const SnackBar(
                      content: Text('Session stopped successfully'),
                    ),
                  );
                  Navigator.pop(context);
                },
                icon: const Icon(Icons.stop_circle),
                label: const Text('Stop Session'),
                style: ElevatedButton.styleFrom(
                  backgroundColor: Colors.red,
                  foregroundColor: Colors.white,
                  padding: const EdgeInsets.symmetric(
                    horizontal: 32,
                    vertical: 16,
                  ),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(12),
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildInfoRow(String label, String value) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 6.0),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Text(
            label,
            style: const TextStyle(color: Colors.grey),
          ),
          Flexible(
            child: Text(
              value,
              textAlign: TextAlign.end,
              style: const TextStyle(
                color: Colors.white,
                fontWeight: FontWeight.w500,
              ),
            ),
          ),
        ],
      ),
    );
  }

  String _getTypeName(String type) {
    switch (type.toLowerCase()) {
      case 'screen':
        return 'Screen Session';
      case 'camera':
        return 'Camera Session';
      default:
        return type.isNotEmpty ? type : 'Active Session';
    }
  }

  IconData _getSessionIcon(String type) {
    switch (type.toLowerCase()) {
      case 'screen':
        return Icons.screen_share;
      case 'camera':
        return Icons.videocam;
      default:
        return Icons.devices;
    }
  }
}
