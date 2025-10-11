import 'package:go_router/go_router.dart';
import '../screens/shared/onboarding/splash_screen.dart';
import '../screens/shared/onboarding/onboarding_screen.dart';
import '../screens/shared/auth/login_screen.dart';
import '../screens/shared/auth/email_login_screen.dart';
import '../screens/shared/auth/register_screen.dart';
import '../screens/shared/auth/verify_otp_screen.dart';

// Vendor screens
import '../screens/vendor/vendor_main_navigation.dart';
import '../screens/vendor/dashboard/vendor_dashboard_screen.dart';
import '../screens/vendor/spots/manage_spots_screen.dart';
import '../screens/vendor/bookings/todays_bookings_screen.dart';
import '../screens/vendor/bookings/booking_details_screen.dart';
import '../screens/vendor/bookings/no_bookings_screen.dart';

// Vendor Registration screens
import '../screens/vendor/registration/vendor_registration_screen.dart';
import '../screens/vendor/registration/parking_space_details_screen.dart';
import '../screens/vendor/registration/review_service_screen.dart';
import '../models/vendor_registration.dart';

// Vendor Verification screens
import '../screens/vendor/verification/verification_pending_screen.dart';
import '../screens/vendor/verification/verification_success_screen.dart';

// Shared screens
import '../screens/shared/profile/profile_screen.dart';
import '../screens/shared/profile/settings_screen.dart';
import '../screens/shared/notifications/notification_test_screen.dart';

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
        path: '/email-login',
        name: 'email-login',
        builder: (context, state) => EmailLoginScreen(),
      ),
      GoRoute(
        path: '/register',
        name: 'register',
        builder: (context, state) => RegisterScreen(),
      ),

      // Vendor Registration Flow
      GoRoute(
        path: '/vendor/register',
        name: 'vendor-register',
        builder: (context, state) => VendorRegistrationScreen(),
      ),
      GoRoute(
        path: '/vendor/parking-details',
        name: 'vendor-parking-details',
        builder: (context, state) {
          final registrationData = state.extra as VendorRegistrationData;
          return ParkingSpaceDetailsScreen(registrationData: registrationData);
        },
      ),
      GoRoute(
        path: '/vendor/review-service',
        name: 'vendor-review-service',
        builder: (context, state) {
          final registrationData = state.extra as VendorRegistrationData;
          return ReviewServiceScreen(registrationData: registrationData);
        },
      ),

      // Vendor Verification Flow
      GoRoute(
        path: '/vendor/verification-pending',
        name: 'vendor-verification-pending',
        builder: (context, state) => VerificationPendingScreen(),
      ),
      GoRoute(
        path: '/vendor/verification-success',
        name: 'vendor-verification-success',
        builder: (context, state) => VerificationSuccessScreen(),
      ),

      // OTP Verification
      GoRoute(
        path: '/verify-otp',
        name: 'verify-otp',
        builder: (context, state) {
          final phoneNumber =
              state.uri.queryParameters['phone'] ?? '+91 XXXXXX';
          final verificationId =
              state.uri.queryParameters['verificationId'] ?? '';
          return VerifyOtpScreen(phoneNumber: phoneNumber);
        },
      ),

      // ========== VENDOR APP ROUTES ==========
      GoRoute(
        path: '/home',
        name: 'home',
        builder: (context, state) => VendorMainNavigation(),
      ),
      GoRoute(
        path: '/vendor',
        name: 'vendor-home',
        builder: (context, state) => VendorMainNavigation(),
      ),

      // Vendor Dashboard
      GoRoute(
        path: '/vendor/dashboard',
        name: 'vendor-dashboard',
        builder: (context, state) => VendorMainNavigation(initialIndex: 0),
      ),

      // Vendor Bookings
      GoRoute(
        path: '/vendor/bookings',
        name: 'vendor-bookings',
        builder: (context, state) => VendorMainNavigation(initialIndex: 1),
      ),
      GoRoute(
        path: '/vendor/bookings/details',
        name: 'vendor-booking-details',
        builder: (context, state) => BookingDetailsScreen(),
      ),
      GoRoute(
        path: '/vendor/bookings/no-bookings',
        name: 'vendor-no-bookings',
        builder: (context, state) => NoBookingsScreen(),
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
      GoRoute(
        path: '/profile',
        name: 'profile',
        builder: (context, state) => ProfileScreen(isVendor: true),
      ),

      // ========== SHARED SETTINGS ==========
      GoRoute(
        path: '/settings',
        name: 'settings',
        builder: (context, state) => SettingsScreen(),
      ),

      // Notifications
      GoRoute(
        path: '/notifications',
        name: 'notifications',
        builder: (context, state) => NotificationTestScreen(),
      ),
    ],
  );
}
