import 'package:shared_preferences/shared_preferences.dart';

/// Centralized authentication storage
/// Handles token and user session persistence
class AuthStorage {
  AuthStorage._(); // Private constructor

  static final String _keyToken = 'auth_token';
  static final String _keyTokenType = 'auth_token_type';
  static final String _keyUserId = 'auth_user_id';
  static final String _keyUserName = 'auth_user_name';
  static final String _keyUserEmail = 'auth_user_email';
  static final String _keyUserRole = 'auth_user_role';
  static final String _keyIsLoggedIn = 'auth_is_logged_in';

  // ========================================
  // SAVE SESSION
  // ========================================

  static Future<void> saveSession({
    required String token,
    required String tokenType,
    required int userId,
    required String userName,
    required String userEmail,
    required String userRole,
  }) async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.setString(_keyToken, token);
    await prefs.setString(_keyTokenType, tokenType);
    await prefs.setInt(_keyUserId, userId);
    await prefs.setString(_keyUserName, userName);
    await prefs.setString(_keyUserEmail, userEmail);
    await prefs.setString(_keyUserRole, userRole);
    await prefs.setBool(_keyIsLoggedIn, true);
  }

  // ========================================
  // GET TOKEN
  // ========================================

  static Future<String?> getToken() async {
    final prefs = await SharedPreferences.getInstance();
    return prefs.getString(_keyToken);
  }

  static Future<String?> getTokenType() async {
    final prefs = await SharedPreferences.getInstance();
    return prefs.getString(_keyTokenType);
  }

  // ========================================
  // GET USER INFO
  // ========================================

  static Future<int?> getUserId() async {
    final prefs = await SharedPreferences.getInstance();
    return prefs.getInt(_keyUserId);
  }

  static Future<String?> getUserName() async {
    final prefs = await SharedPreferences.getInstance();
    return prefs.getString(_keyUserName);
  }

  static Future<String?> getUserEmail() async {
    final prefs = await SharedPreferences.getInstance();
    return prefs.getString(_keyUserEmail);
  }

  static Future<String?> getUserRole() async {
    final prefs = await SharedPreferences.getInstance();
    return prefs.getString(_keyUserRole);
  }

  // ========================================
  // CHECK LOGIN STATUS
  // ========================================

  static Future<bool> isLoggedIn() async {
    final prefs = await SharedPreferences.getInstance();
    return prefs.getBool(_keyIsLoggedIn) ?? false;
  }

  // ========================================
  // CLEAR SESSION (LOGOUT)
  // ========================================

  static Future<void> clearSession() async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.remove(_keyToken);
    await prefs.remove(_keyTokenType);
    await prefs.remove(_keyUserId);
    await prefs.remove(_keyUserName);
    await prefs.remove(_keyUserEmail);
    await prefs.remove(_keyUserRole);
    await prefs.setBool(_keyIsLoggedIn, false);
  }
}
