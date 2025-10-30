import 'dart:async';
import 'package:flutter/material.dart';
import '../onboarding/screens/login_screen.dart';

class SplashScreen extends StatefulWidget {
  const SplashScreen({super.key});

  @override
  State<SplashScreen> createState() => _SplashScreenState();
}

class _SplashScreenState extends State<SplashScreen> {
  @override
  void initState() {
    super.initState();
    _navigateAfterDelay();
  }

  Future<void> _navigateAfterDelay() async {
    // We can shorten the delay as there's no animation to watch.
    await Future.delayed(const Duration(seconds: 2));

    if (!mounted) return;

    // The navigation logic remains the same.
    Navigator.of(context).pushReplacement(
      MaterialPageRoute(builder: (_) => const LoginScreen()),
    );
  }

  @override
  Widget build(BuildContext context) {
    return const Scaffold(
      // The body now shows a simple, centered loading indicator.
      // This provides a clean UI while the app prepares itself.
      body: Center(
        child: CircularProgressIndicator(),
      ),
    );
  }
}
