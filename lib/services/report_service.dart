import 'package:pdf/pdf.dart';
import 'package:pdf/widgets.dart' as pw;
import 'package:path_provider/path_provider.dart';
import 'dart:io';

class ReportService {
  // توليد تقرير PDF للمستخدمين
  Future<File> generateUserReport(List<Map<String, dynamic>> users) async {
    final pdf = pw.Document();

    pdf.addPage(
      pw.Page(
        build: (pw.Context context) {
          return pw.Column(
            children: [
              pw.Text('تقرير المستخدمين - InstaSpy Pro', style: pw.TextStyle(fontSize: 24)),
              pw.SizedBox(height: 20),
              pw.Table.fromTextArray(
                headers: ['الاسم', 'البريد الإلكتروني', 'الحالة', 'تاريخ التسجيل'],
                data: users.map((user) => [
                  user['name'] ?? 'غير معروف',
                  user['email'],
                  user['status'],
                  user['createdAt']?.toString().split(' ')[0] ?? ''
                ]).toList(),
              ),
            ],
          );
        },
      ),
    );

    final output = await getApplicationDocumentsDirectory();
    final file = File('${output.path}/users_report.pdf');
    await file.writeAsBytes(await pdf.save());
    return file;
  }

  // تصدير بيانات كـ CSV
  String generateCsvFromList(List<Map<String, dynamic>> data) {
    if (data.isEmpty) return '';
    
    final headers = data.first.keys.join(',');
    final rows = data.map((row) {
      return row.values.join(',');
    }).join('\n');

    return '$headers\n$rows';
  }
}
