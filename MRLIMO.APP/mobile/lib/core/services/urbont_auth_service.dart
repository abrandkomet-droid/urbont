import 'package:flutter/material.dart';
import 'package:supabase_flutter/supabase_flutter.dart';
import 'supabase_service.dart';

class URBONTAuthService {
  final _supabase = SupabaseService.client;
  
  /// Sign in with email and password
  /// Returns user data with role
  Future<Map<String, dynamic>> signIn(String email, String password) async {
    try {
      final response = await _supabase.auth.signInWithPassword(
        email: email,
        password: password,
      );
      
      if (response.user == null) {
        throw Exception('Sign in failed');
      }
      
      // Fetch user role from users table
      final userData = await _supabase
          .from('users')
          .select('role')
          .eq('id', response.user!.id)
          .single();
      
      return {
        'user': response.user,
        'role': userData['role'],
      };
    } catch (e) {
      throw Exception('Sign in error: $e');
    }
  }
  
  /// Sign up passenger
  Future<User> signUpPassenger({
    required String email,
    required String password,
    required String firstName,
    required String lastName,
    required String phone,
    required String country,
    required String passengerType,
  }) async {
    try {
      // Create auth user
      final response = await _supabase.auth.signUp(
        email: email,
        password: password,
      );
      
      if (response.user == null) {
        throw Exception('Sign up failed');
      }
      
      // Create user record with role
      await _supabase.from('users').insert({
        'id': response.user!.id,
        'role': 'passenger',
        'email': email,
      });
      
      // Create passenger profile
      await _supabase.from('passengers_profile').insert({
        'user_id': response.user!.id,
        'first_name': firstName,
        'last_name': lastName,
        'phone': phone,
        'country': country,
        'passenger_type': passengerType,
      });
      
      // Create referral code
      final referralCode = _generateReferralCode(firstName, lastName);
      await _supabase.from('referral_codes').insert({
        'user_id': response.user!.id,
        'code': referralCode,
      });
      
      // Initialize token balance
      await _supabase.from('loyalty_tokens').insert({
        'user_id': response.user!.id,
        'balance': 0,
      });
      
      return response.user!;
    } catch (e) {
      throw Exception('Sign up error: $e');
    }
  }
  
  /// Sign up driver (basic info, documents handled separately)
  Future<User> signUpDriver({
    required String email,
    required String password,
    required String firstName,
    required String lastName,
    required String phone,
    required String licenseNumber,
    required String vehicleMake,
    required String vehicleModel,
    required int vehicleYear,
    required String vehicleColor,
    required String vehiclePlate,
  }) async {
    try {
      final response = await _supabase.auth.signUp(
        email: email,
        password: password,
      );
      
      if (response.user == null) {
        throw Exception('Sign up failed');
      }
      
      await _supabase.from('users').insert({
        'id': response.user!.id,
        'role': 'driver',
        'email': email,
      });
      
      await _supabase.from('drivers_profile').insert({
        'user_id': response.user!.id,
        'first_name': firstName,
        'last_name': lastName,
        'phone': phone,
        'license_number': licenseNumber,
        'vehicle_make': vehicleMake,
        'vehicle_model': vehicleModel,
        'vehicle_year': vehicleYear,
        'vehicle_color': vehicleColor,
        'vehicle_plate': vehiclePlate,
        'is_verified': false,
        'level': 1,
        'xp': 0,
      });
      
      return response.user!;
    } catch (e) {
      throw Exception('Driver sign up error: $e');
    }
  }
  
  /// Sign out
  Future<void> signOut() async {
    await _supabase.auth.signOut();
  }
  
  /// Get current user
  User? get currentUser => _supabase.auth.currentUser;
  
  /// Auth state stream
  Stream<AuthState> get authStateChanges => _supabase.auth.onAuthStateChange;
  
  /// Generate referral code
  String _generateReferralCode(String firstName, String lastName) {
    final initials = '${firstName[0]}${lastName[0]}'.toUpperCase();
    final random = DateTime.now().millisecondsSinceEpoch % 10000;
    return '$initials$random';
  }
}
