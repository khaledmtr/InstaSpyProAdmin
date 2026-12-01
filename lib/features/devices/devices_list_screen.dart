import 'package:flutter/material.dart';
import '../../repositories/device_repository.dart';
import '../../models/device_model.dart';
import 'device_detail_screen.dart';

class DevicesListScreen extends StatefulWidget {
  const DevicesListScreen({super.key});

  @override
  State<DevicesListScreen> createState() => _DevicesListScreenState();
}

class _DevicesListScreenState extends State<DevicesListScreen> {
  final TextEditingController _searchController = TextEditingController();
  String _searchQuery = '';
  String? _filterStatus; // 'all', 'online', 'offline'

  @override
  void dispose() {
    _searchController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFF121212),
      appBar: AppBar(
        backgroundColor: const Color(0xFF1A237E),
        title: const Text('Manage Devices'),
        actions: [
          DropdownButton<String>(
            value: _filterStatus,
            dropdownColor: const Color(0xFF1A237E),
            icon: const Icon(Icons.filter_list),
            items: const [
              DropdownMenuItem(value: null, child: Text('All')),
              DropdownMenuItem(value: 'online', child: Text('Online')),
              DropdownMenuItem(value: 'offline', child: Text('Offline')),
            ],
            onChanged: (value) {
              setState(() {
                _filterStatus = value;
              });
            },
          ),
        ],
      ),
      body: Column(
        children: [
          Padding(
            padding: const EdgeInsets.all(16.0),
            child: TextField(
              controller: _searchController,
              decoration: InputDecoration(
                hintText: 'Search by device name or model...',
                prefixIcon: const Icon(Icons.search),
                border: OutlineInputBorder(borderRadius: BorderRadius.circular(12)),
                filled: true,
                fillColor: const Color(0xFF1E1E1E),
              ),
              onChanged: (value) {
                setState(() {
                  _searchQuery = value.toLowerCase();
                });
              },
            ),
          ),
          
          Expanded(
            child: StreamBuilder<List<DeviceModel>>(
              stream: DeviceRepository().getDevicesStream(),
              builder: (context, snapshot) {
                if (snapshot.connectionState == ConnectionState.waiting) {
                  return const Center(child: CircularProgressIndicator());
                }

                if (!snapshot.hasData || snapshot.data!.isEmpty) {
                  return const Center(child: Text('No devices found'));
                }

                // تصفية النتائج حسب البحث والحالة
                final filteredDevices = snapshot.data!.where((device) {
                  final matchesSearch = device.deviceName.toLowerCase().contains(_searchQuery) ||
                        device.model.toLowerCase().contains(_searchQuery);
                  final matchesStatus = _filterStatus == null || device.status == _filterStatus;
                  return matchesSearch && matchesStatus;
                }).toList();

                if (filteredDevices.isEmpty) {
                  return const Center(child: Text('No matching devices'));
                }

                return ListView.builder(
                  itemCount: filteredDevices.length,
                  itemBuilder: (context, index) {
                    final device = filteredDevices[index];
                    return Card(
                      margin: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
                      color: const Color(0xFF1E1E1E),
                      child: ListTile(
                        leading: CircleAvatar(
                          backgroundColor: device.status == 'online' ? Colors.green : Colors.grey,
                          child: Icon(
                            device.status == 'online' ? Icons.phone_iphone : Icons.phone_iphone_outlined,
                            color: Colors.white,
                          ),
                        ),
                        title: Text(device.deviceName, style: const TextStyle(color: Colors.white, fontWeight: FontWeight.bold)),
                        subtitle: Text('${device.manufacturer} ${device.model} - ${device.androidVersion}', style: const TextStyle(color: Colors.grey)),
                        trailing: Row(
                          mainAxisSize: MainAxisSize.min,
                          children: [
                            Container(
                              padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
                              decoration: BoxDecoration(
                                color: device.status == 'online' ? Colors.green : Colors.red,
                                borderRadius: BorderRadius.circular(8),
                              ),
                              child: Text(device.status, style: const TextStyle(color: Colors.white, fontSize: 12)),
                            ),
                            const SizedBox(width: 8),
                            IconButton(
                              icon: const Icon(Icons.arrow_forward_ios, size: 16),
                              onPressed: () {
                                Navigator.push(
                                  context,
                                  MaterialPageRoute(builder: (_) => DeviceDetailScreen(device: device)),
                                );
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
          ),
        ],
      ),
    );
  }
}
