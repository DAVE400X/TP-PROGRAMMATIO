import 'package:flutter/material.dart';
import 'package:flutter_animate/flutter_animate.dart';
import '../utils/app_theme.dart';
import '../utils/auth_wrapper.dart';

class SplashScreen extends StatefulWidget {
  const SplashScreen({Key? key}) : super(key: key);

  @override
  _SplashScreenState createState() => _SplashScreenState();
}

class _SplashScreenState extends State<SplashScreen> {
  @override
  void initState() {
    super.initState();
    // Navigate to main app after animation
    Future.delayed(const Duration(seconds: 3), () {
      if (mounted) {
        Navigator.of(context).pushReplacement(
          MaterialPageRoute(builder: (_) => const AuthWrapper()),
        );
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.background,
      body: SafeArea(
        child: Center(
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              // Logo with graduation cap
              Container(
                width: 120,
                height: 120,
                decoration: BoxDecoration(
                  gradient: LinearGradient(
                    colors: [AppColors.primary, AppColors.accent],
                    begin: Alignment.topLeft,
                    end: Alignment.bottomRight,
                  ),
                  borderRadius: BorderRadius.circular(30),
                  boxShadow: [
                    BoxShadow(
                      color: AppColors.primary.withOpacity(0.3),
                      blurRadius: 20,
                      offset: const Offset(0, 10),
                    ),
                  ],
                ),
                child: Icon(
                  Icons.school, // Graduation cap icon
                  color: Colors.white,
                  size: 60,
                ),
              )
              .animate()
              .scale(
                duration: const Duration(milliseconds: 800),
                curve: Curves.elasticOut,
              )
              .then()
              .shimmer(
                duration: const Duration(milliseconds: 1500),
                color: AppColors.secondary.withOpacity(0.5),
              ),

              const SizedBox(height: 32),

              // App Name
              Text(
                'UniMate',
                style: Theme.of(context).textTheme.displayLarge?.copyWith(
                  color: AppColors.primary,
                  fontWeight: FontWeight.w800,
                  letterSpacing: -1.0,
                ),
              )
              .animate()
              .fadeIn(
                delay: const Duration(milliseconds: 400),
                duration: const Duration(milliseconds: 600),
              )
              .slideY(
                begin: 0.3,
                end: 0,
                delay: const Duration(milliseconds: 400),
                duration: const Duration(milliseconds: 600),
                curve: Curves.easeOutCubic,
              ),

              const SizedBox(height: 8),

              // Tagline
              Text(
                'Connect with fellow students',
                style: Theme.of(context).textTheme.titleLarge?.copyWith(
                  color: AppColors.textSecondary,
                  fontWeight: FontWeight.w400,
                ),
              )
              .animate()
              .fadeIn(
                delay: const Duration(milliseconds: 800),
                duration: const Duration(milliseconds: 600),
              )
              .slideY(
                begin: 0.3,
                end: 0,
                delay: const Duration(milliseconds: 800),
                duration: const Duration(milliseconds: 600),
                curve: Curves.easeOutCubic,
              ),

              const SizedBox(height: 64),

              // Loading indicator
              Container(
                width: 40,
                height: 40,
                child: CircularProgressIndicator(
                  strokeWidth: 3,
                  valueColor: AlwaysStoppedAnimation<Color>(AppColors.secondary),
                ),
              )
              .animate()
              .fadeIn(
                delay: const Duration(milliseconds: 1200),
                duration: const Duration(milliseconds: 400),
              ),

              const SizedBox(height: 24),

              // Loading text
              Text(
                'Loading...',
                style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                  color: AppColors.textSecondary,
                  fontWeight: FontWeight.w500,
                ),
              )
              .animate()
              .fadeIn(
                delay: const Duration(milliseconds: 1400),
                duration: const Duration(milliseconds: 400),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
