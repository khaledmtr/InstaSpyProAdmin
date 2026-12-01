import 'package:flutter/material.dart';
import 'package:fl_chart/fl_chart.dart';
import '../../services/report_service.dart';
import '../../repositories/user_repository.dart';

class ReportsScreen extends StatefulWidget {
  const ReportsScreen({super.key});

  @override
  State<ReportsScreen> createState() => _ReportsScreenState();
}

class _ReportsScreenState extends State<ReportsScreen> {
  final ReportService reportService = ReportService();
  final UserRepository userRepository = UserRepository();
  List<Map<String, dynamic>> _usersData = [];

  @override
  void initState() {
    super.initState();
    _loadUserData();
  }

  Future<void> _loadUserData() async {
    // محاكاة جلب البيانات (في الواقع نستخدم Repository)
    setState(() {
      _usersData = [
        {'name': 'أحمد', 'email': 'ahmed@example.com', 'status': 'Active', 'createdAt': DateTime.now()},
        {'name': 'سارة', 'email': 'sara@example.com', 'status': 'Suspended', 'createdAt': DateTime.now().subtract(const Duration(days: 5))},
        {'name': 'خالد', 'email': 'khaled@example.com', 'status': 'Active', 'createdAt': DateTime.now().subtract(const Duration(days: 10))},
      ];
    });
  }

  Future<void> _exportPdf() async {
    try {
      final file = await reportService.generateUserReport(_usersData);
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text('تم حفظ التقرير في: ${file.path}')),
      );
    } catch (e) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text('خطأ في إنشاء التقرير: $e')),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFF121212),
      appBar: AppBar(
        backgroundColor: const Color(0xFF1A237E),
        title: const Text('التقارير والتحليلات'),
      ),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // بطاقة الإحصائيات
            Card(
              color: const Color(0xFF1A237E),
              child: Padding(
                padding: const EdgeInsets.all(16.0),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceAround,
                  children: [
                    _buildStatCard('إجمالي المستخدمين', '1,250', Icons.people),
                    _buildStatCard('الأجهزة النشطة', '890', Icons.devices),
                    _buildStatCard('الجلسات اليوم', '120', Icons.video_call),
                  ],
                ),
              ),
            ),
            const SizedBox(height: 20),
            
            // رسم بياني بسيط
            Card(
              color: const Color(0xFF1A237E),
              child: Padding(
                padding: const EdgeInsets.all(16.0),
                child: Column(
                  children: [
                    const Text('نمو المستخدمين الشهر الماضي', style: TextStyle(color: Colors.white)),
                    const SizedBox(height: 20),
                    SizedBox(
                      height: 200,
                      child: LineChart(
                        LineChartData(
                          gridData: FlGridData(show: false),
                          titlesData: FlTitlesData(show: false),
                          borderData: FlBorderData(show: false),
                          lineBarsData: [
                            LineChartBarData(
                              spots: const [
                                FlSpot(0, 100),
                                FlSpot(1, 150),
                                FlSpot(2, 130),
                                FlSpot(3, 200),
                                FlSpot(4, 250),
                              ],
                              isCurved: true,
                              color: Colors.purple,
                              barWidth: 4,
                              dotData: const FlDotData(show: false),
                            ),
                          ],
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            ),
            
            const Spacer(),
            
            // زر التصدير
            ElevatedButton.icon(
              onPressed: _exportPdf,
              icon: const Icon(Icons.picture_as_pdf),
              label: const Text('تصدير تقرير PDF'),
              style: ElevatedButton.styleFrom(
                backgroundColor: const Color(0xFF7B1FA2),
                foregroundColor: Colors.white,
                minimumSize: const Size(double.infinity, 50),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildStatCard(String title, String value, IconData icon) {
    return Column(
      children: [
        Icon(icon, color: Colors.white, size: 30),
        const SizedBox(height: 8),
        Text(value, style: const TextStyle(color: Colors.white, fontSize: 20, fontWeight: FontWeight.bold)),
        Text(title, style: const TextStyle(color: Colors.white70)),
      ],
    );
  }
}
