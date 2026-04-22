import 'package:flutter/material.dart';

import 'screens/auth_screens.dart';
import 'screens/splash_screen.dart';
import 'screens/store_shell.dart';

void main() => runApp(const ShopZoneApp());

class ShopZoneApp extends StatefulWidget {
  const ShopZoneApp({super.key});

  @override
  State<ShopZoneApp> createState() => _ShopZoneAppState();
}

class _ShopZoneAppState extends State<ShopZoneApp> {
  _LaunchStage _stage = _LaunchStage.splash;

  @override
  void initState() {
    super.initState();
    Future<void>.delayed(const Duration(seconds: 2), () {
      if (!mounted) return;
      setState(() => _stage = _LaunchStage.login);
    });
  }

  void _openSignup() => setState(() => _stage = _LaunchStage.signup);
  void _openLogin() => setState(() => _stage = _LaunchStage.login);
  void _openHome() => setState(() => _stage = _LaunchStage.home);

  @override
  Widget build(BuildContext context) {
    const primaryColor = Color(0xFF2563EB);
    const accentColor = Color(0xFFDBEAFE);
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'The Shope Zone',
      theme: ThemeData(
        useMaterial3: true,
        colorScheme: const ColorScheme.light(
          primary: primaryColor,
          secondary: accentColor,
          surface: Colors.white,
          onPrimary: Colors.white,
          onSecondary: Color(0xFF1E3A8A),
          onSurface: Color(0xFF111827),
        ),
        scaffoldBackgroundColor: Colors.white,
        cardTheme: CardThemeData(
          elevation: 0,
          color: Colors.white,
          shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(18)),
        ),
        textTheme: const TextTheme(
          headlineMedium: TextStyle(fontWeight: FontWeight.w800),
          titleLarge: TextStyle(fontWeight: FontWeight.w700),
          titleMedium: TextStyle(fontWeight: FontWeight.w600),
        ),
      ),
      home: _buildLaunchScreen(),
    );
  }

  Widget _buildLaunchScreen() {
    switch (_stage) {
      case _LaunchStage.splash:
        return const SplashScreen();
      case _LaunchStage.login:
        return LoginScreen(onLogin: _openHome, onOpenSignup: _openSignup);
      case _LaunchStage.signup:
        return SignupScreen(onSignup: _openHome, onOpenLogin: _openLogin);
      case _LaunchStage.home:
        return const StoreShell();
    }
  }
}

enum _LaunchStage { splash, login, signup, home }
