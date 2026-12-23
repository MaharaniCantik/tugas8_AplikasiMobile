import 'package:firebase_auth/firebase_auth.dart';
import 'package:firebase_core/firebase_core.dart';
import 'package:flutter/material.dart';
import 'package:tugas_8/firebase_options.dart';
import 'package:tugas_8/login_screen.dart';
import 'package:tugas_8/notification_service.dart';

import 'package:firebase_messaging/firebase_messaging.dart';
import 'package:tugas_8/screens/dashboard_screen.dart';

Future<void> initializeFirebase() async {
  if (Firebase.apps.isNotEmpty) return;

  try {
    await Firebase.initializeApp(
      options: DefaultFirebaseOptions.currentPlatform,
    );
  } on FirebaseException catch (e) {
    if (e.code != 'duplicate-app') {
      rethrow;
    }

    debugPrint('[Firebase] App sudah terinisialisasi.');
  }
}

void main() async {
  WidgetsFlutterBinding.ensureInitialized();

  await initializeFirebase();

  FirebaseMessaging.onBackgroundMessage(firebaseMessagingBackgroundHandler);

  runApp(const MyApp());
  await NotificationService.init();
}

@pragma('vm:entry-point')
Future<void> firebaseMessagingBackgroundHandler(RemoteMessage message) async {
  await initializeFirebase();

  debugPrint('[FCM] BACKGROUND: ${message.messageId}');
  debugPrint('[FCM] DATA: ${message.data}');
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Firebase Auth',
      debugShowCheckedModeBanner: false,
      navigatorKey: navigatorKey,
       // [Materi 10] Tema hijau ala WhatsApp untuk SELURUH aplikasi
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(
         seedColor: const Color(0xFF008069),
         primary: const Color(0xFF008069),
       ),
       scaffoldBackgroundColor: const Color(0xFFF7F8FA),
       appBarTheme: const AppBarTheme(
         backgroundColor: Color(0xFF008069), // AppBar hijau
         foregroundColor: Colors.white, // judul & ikon putih
       ),
       floatingActionButtonTheme: const FloatingActionButtonThemeData(
         backgroundColor: Color(0xFF1DAA61),
         foregroundColor: Colors.white,
       ),
      ),
      home: const AuthWrapper(),
    );
  }
}

class AuthWrapper extends StatelessWidget {
  const AuthWrapper({super.key});

  @override
  Widget build(BuildContext context) {
    return StreamBuilder<User?>(
      stream: FirebaseAuth.instance.authStateChanges(),
      builder: (context, snapshot) {
        if (snapshot.connectionState == ConnectionState.waiting) {
          return const Scaffold(
            body: Center(child: CircularProgressIndicator()),
          );
        }
        if (snapshot.hasData) {
          // [Materi 9] Dashboard baru yang terhubung ke backend API
          return DashboardScreen(
            key: ValueKey(snapshot.data!.uid), // ganti akun → layar baru
            user: snapshot.data!,
          );
        }
        return const LoginScreen();
      },
    );
  }
}
