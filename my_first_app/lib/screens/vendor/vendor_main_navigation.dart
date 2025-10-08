import 'package:flutter/material.dart';
import 'dashboard/vendor_dashboard_screen.dart';
import 'spots/manage_spots_screen.dart';
import 'bookings/vendor_bookings_screen.dart';
import '../shared/profile/profile_screen.dart';
import '../../config/app_colors.dart';

class VendorMainNavigation extends StatefulWidget {
  @override
  State<VendorMainNavigation> createState() => _VendorMainNavigationState();
}

class _VendorMainNavigationState extends State<VendorMainNavigation> {
  int _currentIndex = 0;

  final List<Widget> _screens = [
    VendorDashboardScreen(),
    ManageSpotsScreen(),
    VendorBookingsScreen(),
    ProfileScreen(isVendor: true),
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: IndexedStack(
        index: _currentIndex,
        children: _screens,
      ),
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
            icon: Icon(Icons.dashboard_outlined),
            activeIcon: Icon(Icons.dashboard),
            label: 'Dashboard',
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.local_parking_outlined),
            activeIcon: Icon(Icons.local_parking),
            label: 'My Spots',
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.list_alt_outlined),
            activeIcon: Icon(Icons.list_alt),
            label: 'Bookings',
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

