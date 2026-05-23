import 'package:flutter/material.dart';
import 'package:firebase_core/firebase_core.dart';
import 'package:campuze_app/screens/splash_screen.dart';
import 'firebase_options.dart';
import 'package:campuze_app/screens/school_selection/school_selection_screen.dart';
import 'package:campuze_app/screens/superadmin/superadmin_login_screen.dart';
import 'package:campuze_app/screens/superadmin/superadmin_dashboard_screen.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await Firebase.initializeApp(
    options: DefaultFirebaseOptions.currentPlatform,
  );
  runApp(const CampuzeApp());
}

class CampuzeApp extends StatelessWidget {
  const CampuzeApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Campuze',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(useMaterial3: true),
      initialRoute: '/',
      routes: {
  '/': (context) => const SplashScreen(),
  '/schools': (context) => const SchoolSelectionScreen(),
  '/superadmin': (context) => const SuperAdminLoginScreen(),
  '/superadmin/dashboard': (context) => const SuperAdminDashboardScreen(),
},
    );
  }
}