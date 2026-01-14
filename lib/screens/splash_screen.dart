import 'package:flutter/material.dart';
import 'dart:async';
import 'home.dart'; // Add this import

class SplashScreen extends StatefulWidget {
  const SplashScreen({super.key});

  @override
  State<SplashScreen> createState() => _SplashScreenState();
}

class _SplashScreenState extends State<SplashScreen> {
  @override
  void initState() {
    super.initState();
    Timer(const Duration(seconds: 3), () {
      if (!mounted) return; // <-- Add this line
      Navigator.of(context).pushReplacement(
        MaterialPageRoute(
          builder: (context) => HomeScreen(
            isDark: Theme.of(context).brightness == Brightness.dark,
            onThemeChanged:
                (_) {}, // Dummy callback, will not change theme from here
          ),
        ),
      );
    });
  }

  @override
  Widget build(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;
    return Scaffold(
      backgroundColor: isDark ? Colors.black : Colors.white,
      body: Center(
        child: Image.asset(
          'assets/images/splashicon.png',
          width: 100,
          height: 100,
        ),
      ),
    );
  }
}
