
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

  FirebaseMessaging.onBackgroundMessage(
    firebaseMessagingBackgroundHandler,
  );

  runApp(const MyApp());

  await NotificationService.init();
}

@pragma('vm:entry-point')
Future<void> firebaseMessagingBackgroundHandler(
  RemoteMessage message,
) async {
  await initializeFirebase();

  debugPrint('[FCM] BACKGROUND: ${message.messageId}');
  debugPrint('[FCM] DATA: ${message.data}');
}

class MyApp extends StatefulWidget {
  const MyApp({super.key});

  @override
  State<MyApp> createState() => _MyAppState();
}

class _MyAppState extends State<MyApp> {
  ThemeMode _themeMode = ThemeMode.system;

  void _ubahTema(bool isDark) {
    setState(() {
      _themeMode = isDark ? ThemeMode.dark : ThemeMode.light;
    });
  }

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Firebase Auth',
      debugShowCheckedModeBanner: false,
      navigatorKey: navigatorKey,

      // LIGHT MODE
      theme: ThemeData(
        useMaterial3: true,
        colorScheme: ColorScheme.fromSeed(
          seedColor: const Color(0xFF008069),
          brightness: Brightness.light,
        ),
        scaffoldBackgroundColor: const Color(0xFFF7F8FA),
        appBarTheme: const AppBarTheme(
          backgroundColor: Color(0xFF008069),
          foregroundColor: Colors.white,
        ),
        floatingActionButtonTheme:
            const FloatingActionButtonThemeData(
          backgroundColor: Color(0xFF1DAA61),
          foregroundColor: Colors.white,
        ),
      ),

      // DARK MODE
      darkTheme: ThemeData(
        useMaterial3: true,
        colorScheme: ColorScheme.fromSeed(
          seedColor: const Color(0xFF008069),
          brightness: Brightness.dark,
        ),
        scaffoldBackgroundColor: const Color(0xFF071E1A),
      ),

      themeMode: _themeMode,

      home: AuthWrapper(
        isDarkMode: _themeMode == ThemeMode.dark,
        onThemeChanged: _ubahTema,
      ),
    );
  }
}

class AuthWrapper extends StatelessWidget {
  final bool isDarkMode;
  final ValueChanged<bool> onThemeChanged;

  const AuthWrapper({
    super.key,
    required this.isDarkMode,
    required this.onThemeChanged,
  });

  @override
  Widget build(BuildContext context) {
    return StreamBuilder<User?>(
      stream: FirebaseAuth.instance.authStateChanges(),
      builder: (context, snapshot) {
        if (snapshot.connectionState == ConnectionState.waiting) {
          return const Scaffold(
            body: Center(
              child: CircularProgressIndicator(),
            ),
          );
        }

        if (snapshot.hasData) {
          return DashboardScreen(
  user: snapshot.data!,
  isDarkMode: isDarkMode,
  onThemeChanged: onThemeChanged,
);
        }

        return LoginScreen(
  isDarkMode: isDarkMode,
  onThemeChanged: onThemeChanged,
);
      },
    );
  }
}
