import 'package:flutter/material.dart';
import 'screens/login_screen.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Otaku Gym',
      theme: ThemeData(
        useMaterial3: true,
      ),

      // 🔴 THIS IS THE IMPORTANT LINE
      home: const LoginScreen(),
    );
  }
}
