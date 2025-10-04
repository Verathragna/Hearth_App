import 'package:recipe_social_media/models/user.dart';
import 'package:recipe_social_media/supabase/supabase_config.dart';

class UserService {
  static Future<User?> getUserById(String id) async {
    try {
      final data = await SupabaseService.selectSingle(
        'users',
        filters: {'id': id},
      );
      return data != null ? User.fromJson(data) : null;
    } catch (e) {
      throw Exception('Failed to get user: $e');
    }
  }

  static Future<User?> getUserByEmail(String email) async {
    try {
      final data = await SupabaseService.selectSingle(
        'users',
        filters: {'email': email},
      );
      return data != null ? User.fromJson(data) : null;
    } catch (e) {
      throw Exception('Failed to get user by email: $e');
    }
  }

  static Future<List<User>> getAllUsers() async {
    try {
      final data = await SupabaseService.select(
        'users',
        orderBy: 'created_at',
        ascending: false,
      );
      return data.map((json) => User.fromJson(json)).toList();
    } catch (e) {
      throw Exception('Failed to get users: $e');
    }
  }

  static Future<User> createUser(Map<String, dynamic> userData) async {
    try {
      final result = await SupabaseService.insert('users', userData);
      return User.fromJson(result.first);
    } catch (e) {
      throw Exception('Failed to create user: $e');
    }
  }

  static Future<User> updateUser(String id, Map<String, dynamic> updates) async {
    try {
      final result = await SupabaseService.update(
        'users',
        updates,
        filters: {'id': id},
      );
      return User.fromJson(result.first);
    } catch (e) {
      throw Exception('Failed to update user: $e');
    }
  }

  static Future<void> deleteUser(String id) async {
    try {
      await SupabaseService.delete('users', filters: {'id': id});
    } catch (e) {
      throw Exception('Failed to delete user: $e');
    }
  }

  static Future<List<User>> searchUsers(String query) async {
    try {
      final data = await SupabaseConfig.client
          .from('users')
          .select()
          .or('username.ilike.%$query%,display_name.ilike.%$query%');
      return (data as List).map((json) => User.fromJson(json)).toList();
    } catch (e) {
      throw Exception('Failed to search users: $e');
    }
  }
}
