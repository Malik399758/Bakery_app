import 'package:bakery_app/src/constants/app_colors.dart';
import 'package:bakery_app/src/views/screens/login_screen.dart';
import 'package:bakery_app/src/views/screens/onboarding_screen.dart';
import 'package:bakery_app/src/views/screens/signup_screen.dart';
import 'package:bakery_app/src/views/screens/splash_screen.dart';
import 'package:bakery_app/src/widgets/bottom_nav_wrapper.dart';
import 'package:flutter/material.dart';

void main() {
  runApp(const BakeryApp());
}

class BakeryApp extends StatelessWidget {
  const BakeryApp({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Bakery Shop Application',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        primaryColor: AppColors.primary,
        scaffoldBackgroundColor: AppColors.background,
      ),
      // App starts right on the Splash/Logo screen
      initialRoute: '/',
      routes: {
        '/': (context) => const SplashScreen(),
        '/onboarding': (context) => const OnboardingScreen(),
        '/login': (context) => const LoginScreen(),
        '/signup': (context) => const SignUpScreen(),
        '/home': (context) => const BottomNavWrapper(),
      },
    );
  }
}