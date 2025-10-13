import 'package:supabase_flutter/supabase_flutter.dart';
import 'package:tryiak/utilis.dart';

class SupabaseService {
  static final client = Supabase.instance.client;

  static Future<AuthResponse?> signUp({
    required String email,
    required String password,
    required String username,
    required String role,
  }) async {
    try {
      final response = await client.auth.signUp(
        email: email,
        password: password,
        data: {'username': username, 'role': role},
      );

      if (response.user != null) {
        Utilis.showSuccessMessage('Account created successfully!');
        return response;
      } else {
        Utilis.showErrorMessage('Please verify your email.');
        return null;
      }
    } catch (e) {
      Utilis.showErrorMessage(e.toString());
      return null;
    }
  }

  static Future<AuthResponse?> signIn({
    required String email,
    required String password,
  }) async {
    try {
      final response = await client.auth.signInWithPassword(
        email: email,
        password: password,
      );

      if (response.session != null) {
        Utilis.showSuccessMessage('Login successful!');
        return response;
      } else {
        Utilis.showErrorMessage('Invalid credentials.');
        return null;
      }
    } catch (e) {
      Utilis.showErrorMessage(e.toString());
      return null;
    }
  }

  static Future<void> signOut() async {
    await client.auth.signOut();
    Utilis.showSuccessMessage('Signed out successfully!');
  }
}
