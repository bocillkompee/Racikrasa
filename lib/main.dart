import 'package:flutter/material.dart';
import 'config/app_theme.dart';
import 'screens/auth/login_screen.dart';

void main() {
  runApp(const RacikRasaApp());
}

class RacikRasaApp extends StatelessWidget {
  const RacikRasaApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'RacikRasa',
      theme: AppTheme.lightTheme,
      home: const Login(),
    );
  }
}