import 'package:flutter/material.dart';
import 'screens/splash_screen.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        // DEFAULT BODY FONT
        fontFamily: 'SplineSans',

        scaffoldBackgroundColor: Colors.white,
        primaryColor: const Color(0xFF4F8A9D),

        // 🔴 FIX UTAMA ADA DI SINI
        appBarTheme: const AppBarTheme(
          centerTitle: true,
          backgroundColor: Colors.white,
          elevation: 0,
          titleTextStyle: TextStyle(
            fontFamily: 'PlayfairDisplay',
            fontWeight: FontWeight.bold,
            fontSize: 18,
            letterSpacing: 1,
            color: Colors.black, // 🔥 INI YANG KEMARIN KURANG
          ),
          iconTheme: IconThemeData(
            color: Colors.black,
          ),
        ),

        elevatedButtonTheme: ElevatedButtonThemeData(
          style: ElevatedButton.styleFrom(
            backgroundColor: const Color(0xFF4F8A9D),
            foregroundColor: Colors.white,
            minimumSize: const Size(double.infinity, 56),
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(30),
            ),
            textStyle: const TextStyle(
              fontFamily: 'SplineSans',
              fontWeight: FontWeight.bold,
              fontSize: 16,
            ),
          ),
        ),

        inputDecorationTheme: InputDecorationTheme(
          filled: true,
          fillColor: const Color(0xFFF1F3F5),
          contentPadding:
              const EdgeInsets.symmetric(horizontal: 20, vertical: 20),
          border: OutlineInputBorder(
            borderRadius: BorderRadius.circular(18),
            borderSide: BorderSide.none,
          ),
          hintStyle: const TextStyle(
            fontFamily: 'SplineSans',
            fontWeight: FontWeight.normal,
            color: Color(0xFF9AA0A6),
          ),
        ),
      ),
      home: const SplashScreen(),
    );
  }
}
