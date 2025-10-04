import 'package:flutter/material.dart';
import 'package:recipe_social_media/auth/auth_manager.dart';
import 'package:recipe_social_media/models/user.dart';
import 'package:recipe_social_media/supabase/supabase_config.dart';
import 'package:recipe_social_media/services/user_service.dart';
import 'package:supabase_flutter/supabase_flutter.dart' as supabase;

class SupabaseAuthManager extends AuthManager with EmailSignInManager {
  static final SupabaseAuthManager _instance = SupabaseAuthManager._internal();
  factory SupabaseAuthManager() => _instance;
  SupabaseAuthManager._internal();

  supabase.User? get currentUser => SupabaseConfig.auth.currentUser;
  String? get currentUserId => currentUser?.id;
  bool get isAuthenticated => currentUser != null;

  Stream<supabase.AuthState> get authStateChanges => SupabaseConfig.auth.onAuthStateChange;

  @override
  Future<User?> signInWithEmail(
    BuildContext context,
    String email,
    String password,
  ) async {
    try {
      final response = await SupabaseConfig.auth.signInWithPassword(
        email: email,
        password: password,
      );

      if (response.user != null) {
        return await _getOrCreateUserProfile(response.user!);
      }
      return null;
    } on supabase.AuthException catch (e) {
      _showErrorSnackBar(context, e.message);
      return null;
    } catch (e) {
      _showErrorSnackBar(context, 'Sign in failed: $e');
      return null;
    }
  }

  @override
  Future<User?> createAccountWithEmail(
    BuildContext context,
    String email,
    String password,
  ) async {
    try {
      final response = await SupabaseConfig.auth.signUp(
        email: email,
        password: password,
      );

      if (response.user != null) {
        final username = email.split('@')[0];
        final userData = {
          'id': response.user!.id,
          'username': username,
          'display_name': username,
          'email': email,
          'created_at': DateTime.now().toIso8601String(),
        };

        await UserService.createUser(userData);
        return await UserService.getUserById(response.user!.id);
      }
      return null;
    } on supabase.AuthException catch (e) {
      _showErrorSnackBar(context, e.message);
      return null;
    } catch (e) {
      _showErrorSnackBar(context, 'Sign up failed: $e');
      return null;
    }
  }

  @override
  Future signOut() async {
    try {
      await SupabaseConfig.auth.signOut();
    } catch (e) {
      throw Exception('Sign out failed: $e');
    }
  }

  @override
  Future deleteUser(BuildContext context) async {
    try {
      final userId = currentUserId;
      if (userId != null) {
        await UserService.deleteUser(userId);
      }
    } catch (e) {
      _showErrorSnackBar(context, 'Delete user failed: $e');
    }
  }

  @override
  Future updateEmail({required String email, required BuildContext context}) async {
    try {
      await SupabaseConfig.auth.updateUser(supabase.UserAttributes(email: email));
      if (currentUserId != null) {
        await UserService.updateUser(currentUserId!, {'email': email});
      }
    } on supabase.AuthException catch (e) {
      _showErrorSnackBar(context, e.message);
    } catch (e) {
      _showErrorSnackBar(context, 'Update email failed: $e');
    }
  }

  @override
  Future resetPassword({required String email, required BuildContext context}) async {
    try {
      await SupabaseConfig.auth.resetPasswordForEmail(email);
      if (context.mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(content: Text('Password reset email sent')),
        );
      }
    } on supabase.AuthException catch (e) {
      _showErrorSnackBar(context, e.message);
    } catch (e) {
      _showErrorSnackBar(context, 'Password reset failed: $e');
    }
  }

  Future<User?> _getOrCreateUserProfile(supabase.User authUser) async {
    try {
      var user = await UserService.getUserById(authUser.id);
      
      if (user == null) {
        final username = authUser.email?.split('@')[0] ?? 'user';
        final userData = {
          'id': authUser.id,
          'username': username,
          'display_name': username,
          'email': authUser.email ?? '',
          'created_at': DateTime.now().toIso8601String(),
        };
        
        await UserService.createUser(userData);
        user = await UserService.getUserById(authUser.id);
      }
      
      return user;
    } catch (e) {
      throw Exception('Failed to get or create user profile: $e');
    }
  }

  void _showErrorSnackBar(BuildContext context, String message) {
    if (context.mounted) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text(message), backgroundColor: Colors.red),
      );
    }
  }
}
