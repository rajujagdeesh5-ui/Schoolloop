import 'package:flutter/foundation.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'database_service.dart';

class AuthService {
  static const String _currentUserKey = 'current_user_id';
  static const String _lastLoginKey = 'last_login';

  final DatabaseService _db = DatabaseService();

  static final AuthService _instance = AuthService._internal();
  factory AuthService() => _instance;
  AuthService._internal();

  // Login with Student ID and PIN
  Future<Map<String, dynamic>?> login(String studentId, String pin) async {
    try {
      final usersBox = _db.usersBox;
      
      // Find user by studentId
      for (var key in usersBox.keys) {
        final user = usersBox.get(key) as Map<dynamic, dynamic>;
        if (user['studentId'] == studentId) {
          // In production, compare hashed pins
          if (user['pin'] == pin) {
            // Update last login
            user['lastLogin'] = DateTime.now().toIso8601String();
            await usersBox.put(key, user);
            
            // Save session
            final prefs = await SharedPreferences.getInstance();
            await prefs.setString(_currentUserKey, user['id']);
            await prefs.setString(_lastLoginKey, DateTime.now().toIso8601String());
            
            return Map<String, dynamic>.from(user);
          } else {
            return null; // Wrong PIN
          }
        }
      }
      return null; // User not found
    } catch (e) {
      if (kDebugMode) {
        debugPrint('Login error: $e');
      }
      return null;
    }
  }

  // Get current logged-in user
  Future<Map<String, dynamic>?> getCurrentUser() async {
    try {
      final prefs = await SharedPreferences.getInstance();
      final userId = prefs.getString(_currentUserKey);
      
      if (userId == null) return null;
      
      final usersBox = _db.usersBox;
      final user = usersBox.get(userId);
      
      if (user == null) return null;
      
      return Map<String, dynamic>.from(user as Map<dynamic, dynamic>);
    } catch (e) {
      if (kDebugMode) {
        debugPrint('Get current user error: $e');
      }
      return null;
    }
  }

  // Logout
  Future<void> logout() async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.remove(_currentUserKey);
    await prefs.remove(_lastLoginKey);
  }

  // Check if user is logged in
  Future<bool> isLoggedIn() async {
    final prefs = await SharedPreferences.getInstance();
    return prefs.containsKey(_currentUserKey);
  }

  // Get user role
  Future<String?> getUserRole() async {
    final user = await getCurrentUser();
    return user?['role'];
  }

  // Update streak (called daily when user completes a lesson)
  Future<void> updateStreak(String userId) async {
    try {
      final usersBox = _db.usersBox;
      final user = usersBox.get(userId) as Map<dynamic, dynamic>;
      
      final lastLogin = DateTime.parse(user['lastLogin']);
      final now = DateTime.now();
      final daysDiff = now.difference(lastLogin).inDays;
      
      if (daysDiff == 1) {
        // Consecutive day - increment streak
        user['streakDays'] = (user['streakDays'] ?? 0) + 1;
      } else if (daysDiff > 1) {
        // Streak broken - reset to 1
        user['streakDays'] = 1;
      }
      // If daysDiff == 0, same day login - no change
      
      await usersBox.put(userId, user);
    } catch (e) {
      if (kDebugMode) {
        debugPrint('Update streak error: $e');
      }
    }
  }

  // Add points to user
  Future<void> addPoints(String userId, int points) async {
    try {
      final usersBox = _db.usersBox;
      final user = usersBox.get(userId) as Map<dynamic, dynamic>;
      
      user['totalPoints'] = (user['totalPoints'] ?? 0) + points;
      await usersBox.put(userId, user);
    } catch (e) {
      if (kDebugMode) {
        debugPrint('Add points error: $e');
      }
    }
  }
}
