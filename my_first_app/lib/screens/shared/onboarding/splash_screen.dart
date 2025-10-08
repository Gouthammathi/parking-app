import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'dart:async';
import '../../../config/app_colors.dart';
import '../../../config/app_constants.dart';

class SplashScreen extends StatefulWidget {
  @override
  State<SplashScreen> createState() => _SplashScreenState();
}

class _SplashScreenState extends State<SplashScreen> {
  @override
  void initState() {
    super.initState();
    _navigateToNext();
  }

  Future<void> _navigateToNext() async {
    await Future.delayed(Duration(seconds: 2));
    
    // TODO: Check if user is logged in and onboarding is complete
    // For now, navigate to onboarding
    if (mounted) {
      context.go('/onboarding');
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.primary,
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            // TODO: Replace with your logo
            Icon(
              Icons.local_parking,
              size: 120,
              color: AppColors.textWhite,
            ),
            SizedBox(height: 24),
            Text(
              AppConstants.appName,
              style: Theme.of(context).textTheme.displayMedium?.copyWith(
                color: AppColors.textWhite,
              ),
            ),
            SizedBox(height: 8),
            Text(
              'Find Your Perfect Parking Spot',
              style: Theme.of(context).textTheme.bodyLarge?.copyWith(
                color: AppColors.textWhite.withOpacity(0.9),
              ),
            ),
            SizedBox(height: 48),
            CircularProgressIndicator(
              color: AppColors.textWhite,
            ),
          ],
        ),
      ),
    );
  }
}

