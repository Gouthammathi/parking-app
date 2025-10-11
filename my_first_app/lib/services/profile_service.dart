import 'package:supabase_flutter/supabase_flutter.dart';
import '../config/supabase_config.dart';

class ProfileService {
  static final SupabaseClient _supabase = SupabaseConfig.client;

  // Get user profile
  static Future<Map<String, dynamic>?> getProfile() async {
    try {
      final user = _supabase.auth.currentUser;
      if (user == null) return null;

      final response = await _supabase
          .from('profiles')
          .select()
          .eq('id', user.id)
          .single();
      
      return response;
    } catch (e) {
      print('Error getting profile: $e');
      return null;
    }
  }

  // Create or update user profile
  static Future<void> upsertProfile({
    required String phoneNumber,
    String? fullName,
  }) async {
    try {
      final user = _supabase.auth.currentUser;
      if (user == null) throw Exception('User not authenticated');

      await _supabase.from('profiles').upsert({
        'id': user.id,
        'phone_number': phoneNumber,
        'full_name': fullName,
        'updated_at': DateTime.now().toIso8601String(),
      });
    } catch (e) {
      print('Error upserting profile: $e');
      rethrow;
    }
  }

  // Update profile
  static Future<void> updateProfile({
    String? fullName,
  }) async {
    try {
      final user = _supabase.auth.currentUser;
      if (user == null) throw Exception('User not authenticated');

      await _supabase.from('profiles').update({
        'full_name': fullName,
        'updated_at': DateTime.now().toIso8601String(),
      }).eq('id', user.id);
    } catch (e) {
      print('Error updating profile: $e');
      rethrow;
    }
  }
}

