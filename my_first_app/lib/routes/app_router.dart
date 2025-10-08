import 'package:go_router/go_router.dart';
import '../screens/shared/onboarding/splash_screen.dart';
import '../screens/shared/onboarding/onboarding_screen.dart';
import '../screens/shared/auth/login_screen.dart';
import '../screens/shared/auth/register_screen.dart';

// User screens
import '../screens/user/main_screens/main_navigation_screen.dart';
import '../screens/user/parking/parking_list_screen.dart';
import '../screens/user/parking/parking_detail_screen.dart';
import '../screens/user/booking/booking_screen.dart';
import '../screens/user/booking/my_bookings_screen.dart';

// Vendor screens
import '../screens/vendor/vendor_main_navigation.dart';
import '../screens/vendor/dashboard/vendor_dashboard_screen.dart';
import '../screens/vendor/spots/manage_spots_screen.dart';
import '../screens/vendor/bookings/vendor_bookings_screen.dart';

// Shared screens
import '../screens/shared/profile/profile_screen.dart';
import '../screens/shared/profile/settings_screen.dart';

class AppRouter {
  static final GoRouter router = GoRouter(
    initialLocation: '/',
    routes: [
      // ========== SHARED ROUTES (Auth & Onboarding) ==========
      GoRoute(
        path: '/',
        name: 'splash',
        builder: (context, state) => SplashScreen(),
      ),
      GoRoute(
        path: '/onboarding',
        name: 'onboarding',
        builder: (context, state) => OnboardingScreen(),
      ),
      
      // Authentication
      GoRoute(
        path: '/login',
        name: 'login',
        builder: (context, state) => LoginScreen(),
      ),
      GoRoute(
        path: '/register',
        name: 'register',
        builder: (context, state) => RegisterScreen(),
      ),
      
      // Role Selection (optional - can be added later)
      // GoRoute(
      //   path: '/select-role',
      //   name: 'select-role',
      //   builder: (context, state) => RoleSelectionScreen(),
      // ),
      
      
      // ========== USER APP ROUTES ==========
      GoRoute(
        path: '/home',
        name: 'home',
        builder: (context, state) => MainNavigationScreen(),
      ),
      
      // Parking
      GoRoute(
        path: '/parking-list',
        name: 'parking-list',
        builder: (context, state) => ParkingListScreen(),
      ),
      GoRoute(
        path: '/parking-detail/:id',
        name: 'parking-detail',
        builder: (context, state) {
          final id = state.pathParameters['id']!;
          return ParkingDetailScreen(parkingId: id);
        },
      ),
      
      // Booking
      GoRoute(
        path: '/booking',
        name: 'booking',
        builder: (context, state) => BookingScreen(),
      ),
      GoRoute(
        path: '/my-bookings',
        name: 'my-bookings',
        builder: (context, state) => MyBookingsScreen(),
      ),
      
      // User Profile
      GoRoute(
        path: '/profile',
        name: 'profile',
        builder: (context, state) => ProfileScreen(isVendor: false),
      ),
      
      
      // ========== VENDOR APP ROUTES ==========
      GoRoute(
        path: '/vendor',
        name: 'vendor-home',
        builder: (context, state) => VendorMainNavigation(),
      ),
      
      // Vendor Dashboard
      GoRoute(
        path: '/vendor/dashboard',
        name: 'vendor-dashboard',
        builder: (context, state) => VendorDashboardScreen(),
      ),
      
      // Vendor Spots Management
      GoRoute(
        path: '/vendor/spots',
        name: 'vendor-spots',
        builder: (context, state) => ManageSpotsScreen(),
      ),
      GoRoute(
        path: '/vendor/add-spot',
        name: 'vendor-add-spot',
        builder: (context, state) {
          // TODO: Create Add Spot Screen
          return ManageSpotsScreen(); // Placeholder
        },
      ),
      GoRoute(
        path: '/vendor/edit-spot/:id',
        name: 'vendor-edit-spot',
        builder: (context, state) {
          final id = state.pathParameters['id']!;
          // TODO: Create Edit Spot Screen
          return ManageSpotsScreen(); // Placeholder
        },
      ),
      
      // Vendor Bookings
      GoRoute(
        path: '/vendor/bookings',
        name: 'vendor-bookings',
        builder: (context, state) => VendorBookingsScreen(),
      ),
      
      // Vendor Earnings/Reports
      GoRoute(
        path: '/vendor/earnings',
        name: 'vendor-earnings',
        builder: (context, state) {
          // TODO: Create Earnings Screen
          return VendorDashboardScreen(); // Placeholder
        },
      ),
      GoRoute(
        path: '/vendor/reports',
        name: 'vendor-reports',
        builder: (context, state) {
          // TODO: Create Reports Screen
          return VendorDashboardScreen(); // Placeholder
        },
      ),
      GoRoute(
        path: '/vendor/pricing',
        name: 'vendor-pricing',
        builder: (context, state) {
          // TODO: Create Pricing Management Screen
          return VendorDashboardScreen(); // Placeholder
        },
      ),
      
      // Vendor Profile
      GoRoute(
        path: '/vendor/profile',
        name: 'vendor-profile',
        builder: (context, state) => ProfileScreen(isVendor: true),
      ),
      
      
      // ========== SHARED SETTINGS ==========
      GoRoute(
        path: '/settings',
        name: 'settings',
        builder: (context, state) => SettingsScreen(),
      ),
    ],
  );
  
  // Helper methods for role-based navigation
  static String getInitialRouteForRole(bool isVendor) {
    return isVendor ? '/vendor' : '/home';
  }
}
