import 'package:flutter/material.dart';
import 'screens/modern_welcome_screen.dart';

void main() {
  runApp(const EduLearnApp());
}

class EduLearnApp extends StatelessWidget {
  const EduLearnApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: '🎓 EduLearn - Interactive Educational Login',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        primarySwatch: Colors.blue,
        fontFamily: 'Roboto',
        visualDensity: VisualDensity.adaptivePlatformDensity,
      ),
      home: const ModernWelcomeScreen(),
    );
  }
}