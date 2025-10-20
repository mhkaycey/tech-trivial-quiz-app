import 'package:flutter/material.dart';
import 'package:stage1task/screens/welcome_screen.dart';
import 'package:stage1task/styles/theme.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Tech Trivia Quiz',
      theme: AppTheme.lightTheme(),
      home: const WelcomeScreen(),
      debugShowCheckedModeBanner: false,
    );
  }
}
