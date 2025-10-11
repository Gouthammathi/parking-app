import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/foundation.dart' show kIsWeb;

class WebPhoneAuthService {
  static final FirebaseAuth _auth = FirebaseAuth.instance;
  static ConfirmationResult? _confirmationResult;

  // Send OTP for web using reCAPTCHA
  static Future<void> sendOtpWeb({
    required String phoneNumber,
    required Function(String verificationId) onCodeSent,
    required Function(String error) onError,
  }) async {
    if (!kIsWeb) {
      onError('This method is only for web platform');
      return;
    }

    try {
      print('📱 Attempting to send OTP to: $phoneNumber');

      // For web, signInWithPhoneNumber automatically creates reCAPTCHA
      // It will use the element with id 'recaptcha-container'
      _confirmationResult = await _auth.signInWithPhoneNumber(phoneNumber);

      if (_confirmationResult != null) {
        print('✅ OTP sent successfully');
        onCodeSent('web-verification-${DateTime.now().millisecondsSinceEpoch}');
      }
    } on FirebaseAuthException catch (e) {
      String errorMessage = 'Failed to send OTP';

      switch (e.code) {
        case 'invalid-phone-number':
          errorMessage = 'Invalid phone number format';
          break;
        case 'too-many-requests':
          errorMessage = 'Too many requests. Please try again later';
          break;
        case 'configuration-not-found':
          errorMessage =
              'Phone authentication not enabled.\n\nPlease:\n1. Go to Firebase Console\n2. Enable Phone authentication\n3. Add localhost to authorized domains';
          break;
        case 'missing-phone-number':
          errorMessage = 'Please enter a phone number';
          break;
        case 'captcha-check-failed':
          errorMessage = 'reCAPTCHA verification failed. Please try again';
          break;
        case 'invalid-app-credential':
          errorMessage =
              'Invalid Firebase configuration. Check your Firebase setup';
          break;
        case 'unauthorized-domain':
          errorMessage =
              'Domain not authorized.\n\nPlease add localhost to Firebase authorized domains';
          break;
        default:
          errorMessage = e.message ?? 'Authentication error';
      }

      print('❌ Firebase Auth Error: ${e.code} - ${e.message}');
      onError(errorMessage);
    } catch (e) {
      print('❌ General error: $e');
      onError('Failed to send OTP: $e');
    }
  }

  // Verify OTP for web
  static Future<UserCredential?> verifyOtpWeb({
    required String smsCode,
    required Function(String error) onError,
  }) async {
    if (!kIsWeb) {
      onError('This method is only for web platform');
      return null;
    }

    if (_confirmationResult == null) {
      onError('No pending verification. Please request OTP first');
      return null;
    }

    try {
      print('🔐 Verifying OTP: $smsCode');
      final userCredential = await _confirmationResult!.confirm(smsCode);
      _confirmationResult = null;
      print('✅ OTP verified successfully');
      return userCredential;
    } on FirebaseAuthException catch (e) {
      String errorMessage = 'Failed to verify OTP';

      switch (e.code) {
        case 'invalid-verification-code':
          errorMessage = 'Invalid OTP code';
          break;
        case 'session-expired':
          errorMessage = 'OTP expired. Please request a new one';
          break;
        default:
          errorMessage = e.message ?? 'Verification error';
      }

      print('❌ Verification error: ${e.code} - ${e.message}');
      onError(errorMessage);
      return null;
    } catch (e) {
      print('❌ General verification error: $e');
      onError('Failed to verify OTP: $e');
      return null;
    }
  }

  // Get current user
  static User? get currentUser => _auth.currentUser;

  // Sign out
  static Future<void> signOut() async {
    await _auth.signOut();
  }

  // Auth state changes
  static Stream<User?> get authStateChanges => _auth.authStateChanges();
}
