import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import '../../../config/app_colors.dart';

class OnboardingScreen extends StatefulWidget {
  @override
  State<OnboardingScreen> createState() => _OnboardingScreenState();
}

class _OnboardingScreenState extends State<OnboardingScreen> {
  final PageController _pageController = PageController();
  int _currentPage = 0;

  final List<OnboardingPage> _pages = [
    OnboardingPage(
      title: 'WELCOME TO PARK STATION VENDOR',
      description: 'Earn More By Listing Your Parking, Services, Or Accessories Today.',
      imagePath: 'assets/images/onboarding1.png', // Parking lot image
    ),
    OnboardingPage(
      title: 'LIST PARKING, REPAIRS, PARTS & MORE.',
      description: 'Whether You Own A Garage, A Tow Truck, Or Sell Parts - We\'ve Got You.',
      imagePath: 'assets/images/onboarding2.png', // Car interior image
    ),
    OnboardingPage(
      title: 'TRACK EARNINGS & GROW CONFIDENTLY.',
      description: 'Track Earnings, Withdraw Anytime, And Get Help Whenever Needed.',
      imagePath: 'assets/images/onboarding3.jpg', // Tow truck image
    ),
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: Column(
          children: [
            // Skip button
            Align(
              alignment: Alignment.topRight,
              child: TextButton(
                onPressed: () => context.go('/login'),
                child: Text('Skip'),
              ),
            ),
            
            // Page view
            Expanded(
              child: PageView.builder(
                controller: _pageController,
                onPageChanged: (index) {
                  setState(() {
                    _currentPage = index;
                  });
                },
                itemCount: _pages.length,
                itemBuilder: (context, index) {
                  return _buildPage(_pages[index]);
                },
              ),
            ),
            
            // Page indicators
            Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: List.generate(
                _pages.length,
                (index) => _buildIndicator(index == _currentPage),
              ),
            ),
            
            SizedBox(height: 32),
            
            // Circular Next/Get Started button
            Center(
              child: GestureDetector(
                onTap: () {
                  if (_currentPage == _pages.length - 1) {
                    context.go('/login');
                  } else {
                    _pageController.nextPage(
                      duration: Duration(milliseconds: 300),
                      curve: Curves.easeInOut,
                    );
                  }
                },
                child: Container(
                  width: 60,
                  height: 60,
                  decoration: BoxDecoration(
                    color: AppColors.primary,
                    shape: BoxShape.circle,
                  ),
                  child: Icon(
                    _currentPage == _pages.length - 1
                        ? Icons.check
                        : Icons.arrow_forward,
                    color: Colors.black,
                    size: 30,
                  ),
                ),
              ),
            ),
            
            SizedBox(height: 32),
          ],
        ),
      ),
    );
  }

  Widget _buildPage(OnboardingPage page) {
    return Container(
      width: double.infinity,
      height: double.infinity,
      child: Column(
        children: [
          // Image section with specific dimensions - no curved edges
          Container(
            width: 375,
            height: 207,
            margin: EdgeInsets.only(top: 150),
            child: Image.asset(
              page.imagePath,
              width: 375,
              height: 207,
              fit: BoxFit.cover,
              opacity: AlwaysStoppedAnimation(1.0),
              errorBuilder: (context, error, stackTrace) {
                // Fallback to icon if image not found
                return Container(
                  color: AppColors.surface,
                  child: Center(
                    child: Icon(
                      page.imagePath.contains('onboarding1') ? Icons.local_parking :
                      page.imagePath.contains('onboarding2') ? Icons.directions_car :
                      Icons.local_shipping,
                      size: 120,
                      color: AppColors.primary,
                    ),
                  ),
                );
              },
            ),
          ),
          // Content section
          Expanded(
            child: Padding(
              padding: EdgeInsets.symmetric(horizontal: 40, vertical: 20),
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                mainAxisSize: MainAxisSize.min,
                children: [
                  Text(
                    page.title,
                    style: TextStyle(
                      fontSize: 22,
                      fontWeight: FontWeight.bold,
                      color: Color(0xFFFFBB1A), // Golden yellow #FFBB1A
                      letterSpacing: 1,
                    ),
                    textAlign: TextAlign.center,
                    maxLines: 3,
                    overflow: TextOverflow.ellipsis,
                  ),
                  SizedBox(height: 16),
                  Text(
                    page.description,
                    style: TextStyle(
                      fontSize: 14,
                      color: AppColors.textSecondary,
                      height: 1.4,
                    ),
                    textAlign: TextAlign.center,
                    maxLines: 4,
                    overflow: TextOverflow.ellipsis,
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildIndicator(bool isActive) {
    return Container(
      margin: EdgeInsets.symmetric(horizontal: 4),
      width: isActive ? 24 : 8,
      height: 8,
      decoration: BoxDecoration(
        color: isActive ? AppColors.primary : AppColors.divider,
        borderRadius: BorderRadius.circular(4),
      ),
    );
  }
}

class OnboardingPage {
  final String title;
  final String description;
  final String imagePath;

  OnboardingPage({
    required this.title,
    required this.description,
    required this.imagePath,
  });
}

