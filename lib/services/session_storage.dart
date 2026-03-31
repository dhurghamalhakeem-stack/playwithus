import 'package:shared_preferences/shared_preferences.dart';

import '../models/user_profile.dart';

class SessionStorage {
  const SessionStorage._();

  static const String _loggedInKey = 'logged_in';
  static const String _fullNameKey = 'user_full_name';
  static const String _emailKey = 'user_email';
  static const String _passwordKey = 'user_password';

  static Future<bool> isLoggedIn() async {
    final prefs = await SharedPreferences.getInstance();
    return prefs.getBool(_loggedInKey) ?? false;
  }

  static Future<UserProfile?> getProfile() async {
    final prefs = await SharedPreferences.getInstance();
    final fullName = prefs.getString(_fullNameKey);
    final email = prefs.getString(_emailKey);

    if (fullName == null || email == null) {
      return null;
    }

    return UserProfile(fullName: fullName, email: email);
  }

  static Future<void> saveLoginSession({
    required String fullName,
    required String email,
    String? password,
  }) async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.setBool(_loggedInKey, true);
    await prefs.setString(_fullNameKey, fullName);
    await prefs.setString(_emailKey, email);
    if (password != null) {
      await prefs.setString(_passwordKey, password);
    }
  }

  static Future<void> saveRegisteredUser({
    required String fullName,
    required String email,
    required String password,
  }) async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.setString(_fullNameKey, fullName);
    await prefs.setString(_emailKey, email);
    await prefs.setString(_passwordKey, password);
  }

  static Future<String?> getStoredPassword() async {
    final prefs = await SharedPreferences.getInstance();
    return prefs.getString(_passwordKey);
  }

  static Future<void> logout() async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.setBool(_loggedInKey, false);
  }
}
