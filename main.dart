import 'package:flutter/material.dart';
import 'screens/home_screen.dart';

void main() {
  runApp(const FoodFightApp());
}

class FoodFightApp extends StatelessWidget {
  const FoodFightApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Food Fight',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        useMaterial3: true,
        colorSchemeSeed: const Color(0xFFFF6B35),
        brightness: Brightness.light,
        scaffoldBackgroundColor: const Color(0xFFFFF8F0),
        fontFamily: 'Roboto',
      ),
      home: const HomeScreen(),
    );
  }
}
