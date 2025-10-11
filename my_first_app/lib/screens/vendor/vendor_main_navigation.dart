import 'package:flutter/material.dart';
import 'dashboard/vendor_dashboard_screen.dart';
import 'bookings/todays_bookings_screen.dart';
import '../shared/profile/profile_screen.dart';
import '../../config/app_colors.dart';

class VendorMainNavigation extends StatefulWidget {
  final int initialIndex;

  const VendorMainNavigation({super.key, this.initialIndex = 0});

  @override
  State<VendorMainNavigation> createState() => _VendorMainNavigationState();
}

class _VendorMainNavigationState extends State<VendorMainNavigation> {
  late int _currentIndex;

  @override
  void initState() {
    super.initState();
    _currentIndex = widget.initialIndex;
  }

  final List<Widget> _screens = [
    VendorDashboardScreen(),
    TodaysBookingsScreen(), // My earnings screen
    ProfileScreen(isVendor: true),
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: IndexedStack(index: _currentIndex, children: _screens),
      bottomNavigationBar: BottomNavigationBar(
        currentIndex: _currentIndex,
        onTap: (index) {
          setState(() {
            _currentIndex = index;
          });
        },
        type: BottomNavigationBarType.fixed,
        selectedItemColor: AppColors.primary,
        unselectedItemColor: AppColors.textSecondary,
        items: [
          BottomNavigationBarItem(
            icon: Icon(Icons.home_outlined),
            activeIcon: Icon(Icons.home),
            label: 'Home',
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.account_balance_wallet_outlined),
            activeIcon: Icon(Icons.account_balance_wallet),
            label: 'My earnings',
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.person_outline),
            activeIcon: Icon(Icons.person),
            label: 'Profile',
          ),
        ],
      ),
    );
  }
}
