import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'config/app_theme.dart';
import 'config/firebase_config.dart';
import 'services/fcm_service.dart';
import 'routes/app_router.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();

  // Initialize Firebase (with error handling)
  try {
    await FirebaseConfig.initialize();
    print('✅ Firebase initialized successfully');

    // Initialize FCM (Push Notifications)
    await FCMService.initialize();
    print('✅ FCM initialized successfully');
  } catch (e) {
    print('⚠️ Firebase/FCM initialization failed: $e');
    print('App will continue with limited functionality');
  }

  // Set preferred orientations
  SystemChrome.setPreferredOrientations([
    DeviceOrientation.portraitUp,
    DeviceOrientation.portraitDown,
  ]);

  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp.router(
      title: 'Park Station',
      debugShowCheckedModeBanner: false,
      theme: AppTheme.lightTheme,
      routerConfig: AppRouter.router,
    );
  }
}
