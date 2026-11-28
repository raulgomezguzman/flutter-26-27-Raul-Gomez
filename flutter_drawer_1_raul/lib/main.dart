import 'package:flutter/material.dart';


void main() => runApp(const MyApp());

class MyApp extends StatelessWidget {
  const MyApp({super.key});
  @override
  Widget build(BuildContext context) {
    const textColor = Color(0xFF51404A);

    return MaterialApp(
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        scaffoldBackgroundColor: const Color(0xFFFFF8FA),

        appBarTheme: const AppBarTheme(
          backgroundColor: Color(0xFFF2DDE5),
          foregroundColor: textColor,
        ),

        textTheme: const TextTheme(
          titleLarge: TextStyle(
            fontSize: 22,
            fontWeight: FontWeight.bold,
            color: textColor,
          ),
          bodyMedium: TextStyle(fontSize: 18, color: textColor),
        ),
      ),
    );
  }
}
