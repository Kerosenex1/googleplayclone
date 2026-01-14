import 'package:firebase_core/firebase_core.dart';
import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'screens/home.dart';
import 'screens/splash_screen.dart';
import 'dart:io';
import 'package:window_size/window_size.dart';
// import 'screens/login.dart';
// import 'screens/signup.dart';


void main() async {
  WidgetsFlutterBinding.ensureInitialized();
   await Firebase.initializeApp();

  if (Platform.isWindows || Platform.isLinux || Platform.isMacOS) {
    setWindowTitle('Google Play Clone');
    setWindowMinSize(const Size(550, 1000));
    setWindowMaxSize(const Size(550, 1000));
    setWindowFrame(
      const Rect.fromLTWH(100, 100, 400, 800),
    ); // x, y, width, height
  }

  runApp(const MyApp());
}

class MyApp extends StatefulWidget {
  const MyApp({super.key});

  @override
  State<MyApp> createState() => _MyAppState();
}

class _MyAppState extends State<MyApp> {
  bool isDark = false;
  bool showSplash = true;

  @override
  void initState() {
    super.initState();
    _loadTheme();
    Future.delayed(const Duration(seconds: 3), () {
      setState(() {
        showSplash = false;
      });
    });
  }

  Future<void> _loadTheme() async {
    final prefs = await SharedPreferences.getInstance();
    setState(() {
      isDark = prefs.getBool('isDark') ?? false;
    });
  }

  Future<void> toggleTheme(bool dark) async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.setBool('isDark', dark);
    setState(() {
      isDark = dark;
    });
  }

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        brightness: Brightness.light,
        colorScheme: ColorScheme.fromSeed(seedColor: Colors.deepPurple),
      ),
      darkTheme: ThemeData(
        brightness: Brightness.dark,
        colorScheme: ColorScheme.fromSeed(
          seedColor: Colors.deepPurple,
          brightness: Brightness.dark,
        ),
      ),
      themeMode: isDark ? ThemeMode.dark : ThemeMode.light,
      home: showSplash
          ? const SplashScreen()
          : HomeScreen(isDark: isDark, onThemeChanged: toggleTheme),
    );
  }
}
