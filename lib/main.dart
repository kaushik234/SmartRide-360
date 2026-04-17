import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:smartride_360/core/theme/app_theme.dart';
import 'package:smartride_360/features/splash/presentation/pages/splash_screen.dart';
import 'package:smartride_360/features/auth/presentation/pages/login_screen.dart';
import 'package:smartride_360/features/home/presentation/pages/home_screen.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  
  // Initialize local storage, notifications, etc.
  // await initializeDependencies();
  
  runApp(
    const ProviderScope(
      child: SmartRideApp(),
    ),
  );
}

class SmartRideApp extends StatefulWidget {
  const SmartRideApp({Key? key}) : super(key: key);

  @override
  State<SmartRideApp> createState() => _SmartRideAppState();
}

class _SmartRideAppState extends State<SmartRideApp> {
  bool _isDarkTheme = true;

  @override
  Widget build(BuildContext context) {
    final appTheme = AppTheme(_isDarkTheme);

    return MaterialApp(
      title: 'SmartRide 360',
      debugShowCheckedModeBanner: false,
      theme: appTheme.lightTheme,
      darkTheme: appTheme.darkTheme,
      themeMode: _isDarkTheme ? ThemeMode.dark : ThemeMode.light,
      home: const SplashScreen(),
      routes: {
        '/login': (context) => const LoginScreen(),
        '/home': (context) => const HomeScreen(),
        '/splash': (context) => const SplashScreen(),
      },
    );
  }

  void toggleTheme() {
    setState(() {
      _isDarkTheme = !_isDarkTheme;
    });
  }
}
