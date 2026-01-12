import 'package:shared_preferences/shared_preferences.dart';

class SharedPrefsService {
  static const String _isLoggedInKey = 'isLoggedIn';
  static const String _usernameKey = 'username';
  static const String _passwordKey = 'password';

  Future<void> initializeDefaultCredentials() async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.setString(_usernameKey, 'haifa');
    await prefs.setString(_passwordKey, '123');
  }

  Future<bool> validateCredentials(String username, String password) async {
    final prefs = await SharedPreferences.getInstance();
    final storedUsername = prefs.getString(_usernameKey);
    final storedPassword = prefs.getString(_passwordKey);
    return username == storedUsername && password == storedPassword;
  }

  Future<void> setLoginStatus(bool isLoggedIn) async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.setBool(_isLoggedInKey, isLoggedIn);
  }

  Future<bool> isUserLoggedIn() async {
    final prefs = await SharedPreferences.getInstance();
    return prefs.getBool(_isLoggedInKey) ?? false;
  }

  Future<void> logout() async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.setBool(_isLoggedInKey, false);
  }
}