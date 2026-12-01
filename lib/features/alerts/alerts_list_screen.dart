import 'package:flutter/material.dart';
import '../../repositories/alert_repository.dart';
import '../../models/alert_model.dart';

class AlertsListScreen extends StatefulWidget {
  const AlertsListScreen({super.key});

  @override
  State<AlertsListScreen> createState() => _AlertsListScreenState();
}

class _AlertsListScreenState extends State<AlertsListScreen> {
  String? _filterSeverity;
  String? _filterType;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFF121212),
      appBar: AppBar(
        backgroundColor: const Color(0xFF1A237E),
        title: const Text('Alert Center'),
        actions: [
          IconButton(
            icon: const Icon(Icons.filter_list),
            onPressed: () {
              // يمكن إضافة فلاتر متقدمة هنا
            },
          ),
        ],
      ),
      body: Column(
        children: [
          // شريط الفلترة السريع
          Container(
            padding: const EdgeInsets.all(8.0),
            color: const Color(0xFF1E1E1E),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceEvenly,
              children: [
                FilterChip(
                  label: const Text('All'),
                  selected: _filterSeverity == null && _filterType == null,
                  onSelected: (_) {
                    setState(() {
                      _filterSeverity = null;
                      _filterType = null;
                    });
                  },
                ),
                FilterChip(
                  label: const Text('Critical'),
                  selected: _filterSeverity == 'critical',
                  onSelected: (_) {
                    setState(() {
                      _filterSeverity = 'critical';
                      _filterType = null;
                    });
                  },
                ),
                FilterChip(
                  label: const Text('SOS'),
                  selected: _filterType == 'sos',
                  onSelected: (_) {
                    setState(() {
                      _filterSeverity = null;
                      _filterType = 'sos';
                    });
                  },
                ),
              ],
            ),
          ),

          Expanded(
            child: StreamBuilder<List<AlertModel>>(
              stream: AlertRepository().getAllAlertsStream(severity: _filterSeverity, type: _filterType),
              builder: (context, snapshot) {
                if (snapshot.connectionState == ConnectionState.waiting) {
                  return const Center(child: CircularProgressIndicator());
                }

                if (!snapshot.hasData || snapshot.data!.isEmpty) {
                  return const Center(child: Text('No alerts found'));
                }

                return ListView.builder(
                  itemCount: snapshot.data!.length,
                  itemBuilder: (context, index) {
                    final alert = snapshot.data![index];
                    return ListTile(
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
                          fontWeight: alert.isRead ? FontWeight
