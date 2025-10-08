class AppConstants {
  // App Information
  static const String appName = 'Park Station';
  static const String appVersion = '1.0.0';
  
  // API Configuration (Replace with your actual API)
  static const String baseUrl = 'https://api.parkstation.com';
  static const String apiKey = 'YOUR_API_KEY';
  
  // Shared Preferences Keys
  static const String keyIsLoggedIn = 'is_logged_in';
  static const String keyUserId = 'user_id';
  static const String keyUserToken = 'user_token';
  static const String keyUserName = 'user_name';
  static const String keyUserEmail = 'user_email';
  static const String keyOnboardingComplete = 'onboarding_complete';
  
  // Routes
  static const String routeSplash = '/';
  static const String routeOnboarding = '/onboarding';
  static const String routeLogin = '/login';
  static const String routeRegister = '/register';
  static const String routeHome = '/home';
  static const String routeParkingList = '/parking-list';
  static const String routeParkingDetail = '/parking-detail';
  static const String routeBooking = '/booking';
  static const String routeMyBookings = '/my-bookings';
  static const String routeProfile = '/profile';
  static const String routeSettings = '/settings';
  
  // Dimensions
  static const double paddingSmall = 8.0;
  static const double paddingMedium = 16.0;
  static const double paddingLarge = 24.0;
  static const double paddingExtraLarge = 32.0;
  
  static const double borderRadiusSmall = 8.0;
  static const double borderRadiusMedium = 12.0;
  static const double borderRadiusLarge = 16.0;
  
  // Animation Durations
  static const Duration animationShort = Duration(milliseconds: 200);
  static const Duration animationMedium = Duration(milliseconds: 300);
  static const Duration animationLong = Duration(milliseconds: 500);
}

