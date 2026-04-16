import 'package:flutter/material.dart';
import '../services/storage_service.dart';
import '../utils/theme.dart';
import 'onboarding_screen.dart';
import 'home_screen.dart';

class SplashScreen extends StatefulWidget {
  const SplashScreen({super.key});

  @override
  State<SplashScreen> createState() => _SplashScreenState();
}

class _SplashScreenState extends State<SplashScreen> {
  @override
  void initState() {
    super.initState();
    _checkFirstLaunch();
  }

  Future<void> _checkFirstLaunch() async {
    // 1. INCREASED TO 4 SECONDS so the app waits for the longer animation to finish!
    await Future.delayed(const Duration(seconds: 7));
    bool isFirstTime = await StorageService.isFirstLaunch();
    
    if (!mounted) return;

    Navigator.pushReplacement(
      context,
      MaterialPageRoute(builder: (context) => isFirstTime ? const OnboardingScreen() : const HomeScreen()),
    );
  }

  @override
  Widget build(BuildContext context) {
    final screenWidth = MediaQuery.of(context).size.width;
    // 2. TRACTOR WIDTH UPDATED TO 350.0
    final tractorWidth = 350.0; 
    
    return Scaffold(
      // Set to your pink primary color as seen in your screenshot
      backgroundColor: AppTheme.primaryColor, 
      body: Stack(
        children: [
          // 3. THE ANIMATED TRACTOR (Moved to the upper-middle of the screen)
          TweenAnimationBuilder(
            tween: Tween<double>(
              begin: -400, // Start way off-screen (adjusted for the bigger 350 width)
              end: (screenWidth / 2) - (tractorWidth / 2), // Stop EXACTLY in the center
            ),
            // 4. ANIMATION DURATION INCREASED TO 4 SECONDS
            duration: const Duration(seconds: 4), 
            curve: Curves.easeOutQuart, 
            builder: (context, double position, child) {
              return Positioned(
                // Placed safely in the upper-middle of the screen
                top: MediaQuery.of(context).size.height * 0.30, 
                left: position,
                child: child!,
              );
            },
            child: Image.asset(
              'assets/tractor.png',
              width: tractorWidth, 
            ),
          ),

          // 5. THE TEXT (Moved below the tractor, colored white)
          Positioned(
            top: MediaQuery.of(context).size.height * 0.65, // Pushed way down below the tractor
            left: 0,
            right: 0,
            child: const Center(
              child: Text(
                'CG Analyzer',
                style: TextStyle(
                  fontSize: 36, 
                  fontWeight: FontWeight.bold, 
                  color: Colors.white, // Changed to white for contrast
                  letterSpacing: 2
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}