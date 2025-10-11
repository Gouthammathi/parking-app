import 'package:supabase_flutter/supabase_flutter.dart';

class SupabaseConfig {
  // Replace these with your actual Supabase project credentials
  static const String supabaseUrl = 'https://qczjtztxdpcziqcisuag.supabase.co';
  static const String supabaseAnonKey = 'eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9.eyJpc3MiOiJzdXBhYmFzZSIsInJlZiI6InFjemp0enR4ZHBjemlxY2lzdWFnIiwicm9sZSI6ImFub24iLCJpYXQiOjE3NTk5MTgwMTAsImV4cCI6MjA3NTQ5NDAxMH0.RadM-w7dllfAoRZ1BbR2MPp6L4q9Njgk5r39H5txXag';
  
  static SupabaseClient get client => Supabase.instance.client;
  
  static Future<void> initialize() async {
    await Supabase.initialize(
      url: supabaseUrl,
      anonKey: supabaseAnonKey,
    );
  }
}

