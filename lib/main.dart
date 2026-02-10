import 'package:flutter/material.dart';
import 'theme.dart';
import 'onboarding/welcome_screen.dart';

void main() {
  runApp(const AnyFeastApp());
}

class AnyFeastApp extends StatelessWidget {
  const AnyFeastApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'AnyFeast',
      theme: appTheme,
      home: const WelcomeScreen(),
    );
  }
}
