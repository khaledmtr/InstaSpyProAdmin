import 'package:flutter/material.dart';
import '../../repositories/session_repository.dart';
import '../../models/session_model.dart';
import 'session_detail_screen.dart';

class SessionsListScreen extends StatefulWidget {
  const SessionsListScreen({super.key});

  @override
  State<SessionsListScreen> createState() => _SessionsListScreenState();
}

class _SessionsListScreenState extends State<SessionsListScreen> {
  final TextEditingController _searchController = TextEditingController();
  String _searchQuery = '';
  String? _filterType; // 'all', 'screen', 'camera', 'mic', 'location'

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
        title: const Text('Active Sessions'),
        actions: [
          DropdownButton<String>(
            value: _filterType,
            dropdownColor: const Color(0xFF1A237E),
            icon: const Icon(Icons.filter_list),
            items: const [
              DropdownMenuItem(value: null, child: Text('All Types')),
              DropdownMenuItem(value: 'screen', child: Text('Screen Share')),
              DropdownMenuItem(value: 'camera', child: Text('Camera')),
              DropdownMenuItem(value: 'mic', child: Text('Microphone')),
              DropdownMenuItem(value: 'location', child: Text('Location')),
            ],
            onChanged: (value) {
              setState(() {
                _filterType = value;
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
                hintText: 'Search by device or user...',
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
            child: StreamBuilder<List<SessionModel>>(
              stream: SessionRepository().getActiveSessionsStream(),
              builder: (context, snapshot) {
                if (snapshot.connectionState == ConnectionState.waiting) {
                  return const Center(child: CircularProgressIndicator());
                }

                if (!snapshot.hasData || snapshot.data!.isEmpty) {
                  return const Center(child: Text('No active sessions'));
                }

                // تصفية النتائج حسب البحث والنوع
                final filteredSessions = snapshot.data!.where((session) {
                  final matchesSearch = session.deviceId.contains(_searchQuery) ||
                        session.userId.contains(_searchQuery);
                  final matchesType = _filterType == null || session.type == _filterType;
                  return matchesSearch && matchesType;
                }).toList();

                if (filteredSessions.isEmpty) {
                  return const Center(child: Text('No matching sessions'));
                }

                return ListView.builder(
                  itemCount: filteredSessions.length,
                  itemBuilder: (context, index) {
                    final session = filteredSessions[index];
                    return Card(
                      margin: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
                      color: const Color(0xFF1E1E1E),
                      child: ListTile(
                        leading: CircleAvatar(
                          backgroundColor: Colors.green,
                          child: Icon(
                            _getSessionIcon(session.type),
                            color: Colors.white,
                          ),
                        ),
                        title: Text('Session #${session.id.substring(0, 8)}', style: const TextStyle(color: Colors.white, fontWeight: FontWeight.bold)),
                        subtitle: Text('${_getTypeName(session.type)} - ${session.duration}s', style: const TextStyle(color: Colors.grey)),
                        trailing: Row(
                          mainAxisSize: MainAxisSize.min,
                          children: [
                            Container(
                              padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
                              decoration: BoxDecoration(
                                color: Colors.green,
                                borderRadius: BorderRadius.circular(8),
                              ),
                              child: const Text('Active', style: TextStyle(color: Colors.white, fontSize: 12)),
                            ),
                            const SizedBox(width: 8),
                            IconButton(
                              icon: const Icon(Icons.arrow_forward_ios, size: 16),
                              onPressed: () {
                                Navigator.push(
                                  context,
                                  MaterialPageRoute(builder: (_) => SessionDetailScreen(session: session)),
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

  IconData _getSessionIcon(String type) {
    switch (type) {
      case 'screen':
        return Icons.screen_share;
      case 'camera':
        return Icons.videocam;
      case 'mic':
        return Icons.mic;
      case 'location':
        return Icons.location_on;
      default:
        return Icons.play_arrow;
    }
  }

  String _getTypeName(String type) {
    switch (type) {
      case 'screen':
        return 'Screen Share';
      case 'camera':
        return 'Camera';
      case 'mic':
        return 'Microphone';
      case 'location':
        return 'Location';
      default:
        return type;
    }
  }
}
