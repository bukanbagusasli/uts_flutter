import 'package:flutter/material.dart';
import 'login_page.dart';
import 'dashboard_page.dart';
import 'profile_page.dart';
import 'gallery_page.dart';
import 'contact_page.dart';

void main() {
  runApp(MyApp());
}

class MyApp extends StatelessWidget {
  final MaterialColor themeColor = const MaterialColor(0xFF6A5AE0, <int, Color>{
    50: Color(0xFFEDEBFF),
    100: Color(0xFFD2CEFF),
    200: Color(0xFFB6AEFF),
    300: Color(0xFF9A8EFF),
    400: Color(0xFF826FFF),
    500: Color(0xFF6A5AE0),
    600: Color(0xFF5B4FC0),
    700: Color(0xFF4A42A0),
    800: Color(0xFF393580),
    900: Color(0xFF282860),
  });

  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Profile Bagus',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(primarySwatch: themeColor),
      initialRoute: '/',
      routes: {
        '/': (context) => LoginPage(),
        '/dashboard': (context) => DashboardPage(),
        '/profile': (context) => ProfilePage(),
        '/portofolio': (context) => GalleryPage(),
        '/contact': (context) => ContactPage(),
      },
    );
  }
}
