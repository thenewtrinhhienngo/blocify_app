import 'package:flutter/material.dart';
import 'splash_screen.dart';
import 'login_screen.dart';
import 'home_screen.dart';
import 'dashboard_screen.dart';
import 'payments_screen.dart';
import 'issues_screen.dart';
import 'profile_screen.dart';
import 'notifications_screen.dart';
import 'payment_detail_screen.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Blocify App',
      theme: ThemeData(primarySwatch: Colors.blue, fontFamily: 'Roboto'),
      initialRoute: '/login',
      debugShowCheckedModeBanner: false,
      routes: {
        '/': (context) => const SplashScreen(),
        '/login': (context) => const LoginPage(),
        '/home': (context) => HomeScreen(),
        '/dashboard': (context) => DashboardScreen(),
        '/payments': (context) => PaymentsScreen(),
        '/issues': (context) => IssuesScreen(),
        '/profile': (context) => ProfileScreen(),
        '/notifications': (context) => NotificationsScreen(),
        '/payment-detail': (context) => PaymentDetailScreen(),
        '/maintenance': (context) => MaintenanceGateScreen(),
      },
    );
  }
}
