import 'package:flutter/material.dart';
import '../../repositories/alert_repository.dart';
import '../../models/alert_model.dart';

class AlertsCenterScreen extends StatefulWidget {
  const AlertsCenterScreen({super.key});

  @override
  State<AlertsCenterScreen> createState() => _AlertsCenterScreenState();
}

class _AlertsCenterScreenState extends State<AlertsCenterScreen> {
  String? _filterType;
  String? _filterSeverity;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFF121212),
      appBar: AppBar(
        backgroundColor: const Color(0xFF1A237E),
        title: const Text('Alerts Center'),
        actions: [
          DropdownButton<String>(
            value: _filterType,
            dropdownColor: const Color(0xFF1A237E),
            icon: const Icon(Icons.filter_list),
            items: const [
              DropdownMenuItem(value: null, child: Text('All Types')),
              DropdownMenuItem(value: 'login', child: Text('Login')),
              DropdownMenuItem(value: 'device_link', child: Text('Device Link')),
              DropdownMenuItem(value: 'sos', child: Text('SOS')),
              DropdownMenuItem(value: 'geofence', child: Text('Geofence')),
            ],
            onChanged: (value) {
              setState(() {
                _filterType = value;
              });
            },
          ),
        ],
      ),
      body: StreamBuilder<List<AlertModel>>(
        stream: AlertRepository().getRecentAlertsStream(),
        builder: (context, snapshot) {
          if (snapshot.connectionState == ConnectionState.waiting) {
            return const Center(child: CircularProgressIndicator());
          }

          if (!snapshot.hasData || snapshot.data!.isEmpty) {
            return const Center(child: Text('No alerts'));
          }

          // تصفية النتائج
          final filteredAlerts = snapshot.data!.where((alert) {
            final matchesType = _filterType == null || alert.type == _filterType;
            final matchesSeverity = _filterSeverity == null || alert.severity == _filterSeverity;
            return matchesType && matchesSeverity;
          }).toList();

          if (filteredAlerts.isEmpty) {
            return const Center(child: Text('No matching alerts'));
          }

          return ListView.builder(
            itemCount: filteredAlerts.length,
            itemBuilder: (context, index) {
              final alert = filteredAlerts[index];
              return Card(
                margin: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
                color: alert.isRead ? const Color(0xFF1E1E1E) : const Color(0xFF2C2C2C),
                child: ListTile(
                  leading: CircleAvatar(
                    backgroundColor: _getSeverityColor(alert.severity),
                    child: Icon(
                      _getAlertIcon(alert.type),
                      color: Colors.white,
                    ),
                  ),
                  title: Text(
                    _getTypeName(alert.type),
                    style: TextStyle(
                      color: alert.isRead ? Colors.grey : Colors.white,
                      fontWeight: alert.isRead ? FontWeight.normal : FontWeight.bold,
                    ),
                  ),
                  subtitle: Text(
                    alert.message,
                    style: const TextStyle(color: Colors.grey, fontSize: 12),
                    maxLines: 2,
                    overflow: TextOverflow.ellipsis,
                  ),
                  trailing: Row(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      Container(
                        padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
                        decoration: BoxDecoration(
                          color: _getSeverityColor(alert.severity),
                          borderRadius: BorderRadius.circular(8),
                        ),
                        child: Text(
                          alert.severity.toUpperCase(),
                          style: const TextStyle(color: Colors.white, fontSize: 10),
                        ),
                      ),
                      const SizedBox(width: 8),
                      IconButton(
                        icon: Icon(
                          alert.isRead ? Icons.check_circle_outline : Icons.circle_outlined,
                          color: alert.isRead ? Colors.green : Colors.grey,
                        ),
                        onPressed: () {
                          AlertRepository().markAsRead(alert.id);
                        },
                      ),
                    ],
                  ),
                ),
              );
            },
          );
        },
      ),
    );
  }

  Color _getSeverityColor(String severity) {
    switch (severity) {
      case 'critical':
        return Colors.red;
      case 'high':
        return Colors.orange;
      case 'medium':
        return Colors.yellow;
      case 'low':
        return Colors.green;
      default:
        return Colors.grey;
    }
  }

  IconData _getAlertIcon(String type) {
    switch (type) {
      case 'login':
        return Icons.login;
      case 'device_link':
        return Icons.devices;
      case 'sos':
        return Icons.warning_amber_rounded;
      case 'geofence':
        return Icons.location_on;
      case 'permission_change':
        return Icons.lock_open;
      default:
        return Icons.notifications;
    }
  }

  String _getTypeName(String type) {
    switch (type) {
      case 'login':
        return 'New Login';
      case 'device_link':
        return 'Device Linked';
      case 'sos':
        return 'SOS Alert';
      case 'geofence':
        return 'Geofence Entry/Exit';
      case 'permission_change':
        return 'Permission Changed';
      default:
        return type;
    }
  }
}
