import 'package:flutter/material.dart';
import 'package:firebase_core/firebase_core.dart';
import 'package:provider/provider.dart';
import 'config/firebase_options.dart'; // سننشئ هذا الملف لاحقاً
import 'routing/routes.dart';
import 'providers/auth_provider.dart';
import 'localization/locale_helper.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  
  // تهيئة Firebase
  await Firebase.initializeApp(
    options: DefaultFirebaseOptions.currentPlatform,
  );
  
  runApp(const InstaSpyAdminApp());
}

class InstaSpyAdminApp extends StatelessWidget {
  const InstaSpyAdminApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MultiProvider(
      providers: [
        ChangeNotifierProvider(create: (_) => AuthProvider()),
        // يمكن إضافة مزودي الحالة الآخرين هنا مستقبلاً
      ],
      child: MaterialApp(
        title: 'InstaSpy Pro Admin',
        debugShowCheckedModeBanner: false,
        theme: ThemeData(
          primarySwatch: Colors.blue,
          brightness: Brightness.dark, // تصميم داكن تقني
          useMaterial3: true,
          // سنقوم بتخصيص الألوان لاحقاً في core/theme
        ),
        locale: LocaleHelper.getLocale(context),
        onGenerateRoute: Routes.generateRoute,
        initialRoute: Routes.loginRoute,
      ),
    );
  }
}
