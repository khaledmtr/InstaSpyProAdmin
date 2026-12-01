import 'package:flutter/material.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import '../../services/audit_log_service.dart';

class AuditLogsScreen extends StatelessWidget {
  const AuditLogsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final auditService = AuditLogService();

    return Scaffold(
      backgroundColor: const Color(0xFF121212),
      appBar: AppBar(
        backgroundColor: const Color(0xFF1A237E),
        title: const Text('سجل التدقيق'),
      ),
      body: StreamBuilder<QuerySnapshot>(
        stream: auditService.getAuditLogs(),
        builder: (context, snapshot) {
          if (!snapshot.hasData) {
            return const Center(child: CircularProgressIndicator());
          }

          final logs = snapshot.data!.docs;

          if (logs.isEmpty) {
            return const Center(child: Text('لا توجد عمليات مسجلة'));
          }

          return ListView.builder(
            itemCount: logs.length,
            itemBuilder: (context, index) {
              final log = logs[index].data() as Map<String, dynamic>;
              final timestamp = (log['timestamp'] as Timestamp?)?.toDate() ?? DateTime.now();
              
              return Card(
                margin: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
                color: const Color(0xFF1A237E),
                child: ListTile(
                  leading: const Icon(Icons.history, color: Colors.white),
                  title: Text(log['action'], style: const TextStyle(color: Colors.white, fontWeight: FontWeight.bold)),
                  subtitle: Text(
                    'تم في: ${timestamp.toString().split(' ')[0]} | الهدف: ${log['targetUserId']}',
                    style: const TextStyle(color: Colors.white70),
                  ),
                  trailing: const Icon(Icons.arrow_forward_ios, size: 16, color: Colors.white54),
                ),
              );
            },
          );
        },
      ),
    );
  }
}
