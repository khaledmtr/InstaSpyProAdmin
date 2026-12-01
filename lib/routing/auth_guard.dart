import 'package:flutter/material.dart';
import 'package:firebase_auth/firebase_auth.dart';
import '../features/authentication/login_screen.dart';

class AuthGuard extends StatelessWidget {
  final Widget child;
  final List<String> allowedRoles; // الأدوار المسموح لها بالدخول

  const AuthGuard({
    super.key,
    required this.child,
    this.allowedRoles = const ['super_admin', 'admin'],
  });

  @override
  Widget build(BuildContext context) {
    final user = FirebaseAuth.instance.currentUser;

    if (user == null) {
      return const LoginScreen();
    }

    // هنا نفترض أننا جلبنا دور المستخدم من Firestore
    // في التطبيق الحقيقي، نستخدم Provider أو Repository لجلب الدور
    final userRole = user.displayName; // مثال بسيط، يجب استبداله بمنطق حقيقي

    if (allowedRoles.contains(userRole)) {
      return child;
    } else {
      return const UnauthorizedScreen();
    }
  }
}

class UnauthorizedScreen extends StatelessWidget {
  const UnauthorizedScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFF121212),
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            const Icon(Icons.lock_outline, size: 64, color: Colors.red),
            const SizedBox(height: 16),
            const Text('ليس لديك صلاحية الدخول', style: TextStyle(color: Colors.white, fontSize: 20)),
            const SizedBox(height: 16),
            ElevatedButton(
              onPressed: () {
                FirebaseAuth.instance.signOut();
                Navigator.of(context).pushReplacementNamed('/login');
              },
              child: const Text('تسجيل الخروج'),
            ),
          ],
        ),
      ),
    );
  }
}
