import 'dart:async';

import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:new_nextgrad_project/Check_Results1.dart';
import 'package:new_nextgrad_project/CutoffCalculatorPage.dart';
import 'package:new_nextgrad_project/LoginPage.dart';
import 'package:new_nextgrad_project/OnScreen_Calculator.dart';
import 'package:new_nextgrad_project/QuickActionsPage.dart';
import 'package:new_nextgrad_project/RegistrationPage.dart';
import 'OnboardingPage.dart'; // ✅ Separate onboarding page

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'NextGrad',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        textTheme: GoogleFonts.poppinsTextTheme(), // ✅ Global font
      ),
      home: const RegistrationPage(), // Start with splash screen
    );
  }
}

// ✅ Splash Screen
class SplashScreen extends StatefulWidget {
  const SplashScreen({super.key});

  @override
  State<SplashScreen> createState() => _SplashScreenState();
}

class _SplashScreenState extends State<SplashScreen>
    with SingleTickerProviderStateMixin {
  late AnimationController _controller;
  late Animation<double> _scaleAnimation;
  double progress = 0.0;

  @override
  void initState() {
    super.initState();

    _controller =
        AnimationController(vsync: this, duration: const Duration(seconds: 2));
    _scaleAnimation =
        CurvedAnimation(parent: _controller, curve: Curves.easeOutBack);
    _controller.forward();

    // Progress bar timer
    Timer.periodic(const Duration(milliseconds: 50), (timer) {
      setState(() {
        progress += 0.02;
        if (progress >= 1.0) {
          progress = 1.0;
          timer.cancel();
        }
      });
    });

    // Navigate to Onboarding after 5 seconds
    Timer(const Duration(seconds: 5), () {
      Navigator.pushReplacement(
        context,
        MaterialPageRoute(builder: (_) => const OnboardingScreen()),
      );
    });
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Stack(
        fit: StackFit.expand,
        children: [
          Image.asset(
            'assets/bgimg.jpeg', // Background image
            fit: BoxFit.cover,
          ),
          Center(
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                ScaleTransition(
                  scale: _scaleAnimation,
                  child: Image.asset(
                    'assets/logo1.png',
                    width: 150,
                    errorBuilder: (context, error, stackTrace) {
                      return const Icon(Icons.school,
                          size: 120, color: Colors.blue);
                    },
                  ),
                ),
                const SizedBox(height: 20),
                Text(
                  'NextGrad',
                  style: GoogleFonts.montserrat(
                    fontSize: 34,
                    fontWeight: FontWeight.w800,
                    color: const Color.fromARGB(255, 72, 44, 149),
                    shadows: const [
                      Shadow(
                        blurRadius: 8,
                        color: Colors.black54,
                        offset: Offset(2, 2),
                      )
                    ],
                  ),
                ),
                const SizedBox(height: 10),
                Text(
                  'Explore. Connect. Achieve.',
                  style: GoogleFonts.lato(
                    fontSize: 18,
                    color: const Color.fromARGB(179, 101, 77, 163),
                    fontWeight: FontWeight.w500,
                  ),
                ),
                const SizedBox(height: 30),
                Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 60),
                  child: LinearProgressIndicator(
                    value: progress,
                    color: const Color.fromARGB(255, 97, 55, 182),
                    backgroundColor: Colors.white.withOpacity(0.3),
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
