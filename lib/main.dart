import 'package:flutter/material.dart';
import 'screens/home_screen.dart';

void main() {
  runApp(const DemoStudyApp());
}

class DemoStudyApp extends StatelessWidget {
  const DemoStudyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Demo Study App',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(
          seedColor: const Color(0xFF6C5CE7),
          brightness: Brightness.light,
        ),
        useMaterial3: true,
        scaffoldBackgroundColor: const Color(0xFFF7F7FB),
      ),
      home: const HomeScreen(),
    );
  }
}
