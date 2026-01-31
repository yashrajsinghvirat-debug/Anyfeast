import 'package:flutter/material.dart';
import 'package:anyfeast_onboarding/screens/onboarding_screen.dart';
import 'package:anyfeast_onboarding/screens/home_screen.dart';
import 'package:anyfeast_onboarding/screens/preferences_screen.dart';

void main() {
  runApp(const AnyFeastApp());
}

class AnyFeastApp extends StatelessWidget {
  const AnyFeastApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'AnyFeast Onboarding',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        primarySwatch: Colors.orange,
        fontFamily: 'SF Pro Display',
        visualDensity: VisualDensity.adaptivePlatformDensity,
      ),
      initialRoute: '/',
      routes: {
        '/': (context) => const OnboardingScreen(),
        '/home': (context) => const HomeScreen(),
        '/preferences': (context) => const PreferencesScreen(),
      },
    );
  }
}
