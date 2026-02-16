import 'package:supabase_flutter/supabase_flutter.dart';

class SupabaseService {
  static late final SupabaseClient client;
  
  static Future<void> initialize() async {
    await Supabase.initialize(
      url: 'https://qzhkqtxblcwwmkisnnfi.supabase.co',
      anonKey: 'eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9.eyJpc3MiOiJzdXBhYmFzZSIsInJlZiI6InF6aGtxdHhibGN3d21raXNubmZpIiwicm9sZSI6ImFub24iLCJpYXQiOjE3MzkzOTk4MzQsImV4cCI6MjA1NDk3NTgzNH0.sb_publishable_OCd18RZCpKU7rac0nkaC1A_ADzzwbB-',
    );
    client = Supabase.instance.client;
  }
  
  static SupabaseClient get instance => client;
}
