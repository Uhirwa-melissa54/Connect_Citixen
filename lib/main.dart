import 'package:flutter/material.dart';
import 'package:citizen_connect/core/theme/app_theme.dart';
import 'package:citizen_connect/core/constants/app_strings.dart';
import 'package:citizen_connect/features/auth/screens/login_screen.dart';

void main() {
  runApp(const CitizenConnectApp());
}

class CitizenConnectApp extends StatelessWidget {
  const CitizenConnectApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: AppStrings.appName,
      theme: AppTheme.lightTheme,
      debugShowCheckedModeBanner: false,
      home: const LoginScreen(),
    );
  }
}
