import 'package:flutter/foundation.dart';
import '../services/shared_prefs_service.dart';

class AuthProvider with ChangeNotifier {
  bool _isLoggedIn = false;
  final SharedPrefsService _prefsService = SharedPrefsService();

  AuthProvider() {
    _checkLoginStatus();
  }

  bool get isLoggedIn => _isLoggedIn;

  Future<void> _checkLoginStatus() async {
    _isLoggedIn = await _prefsService.isUserLoggedIn();
    notifyListeners();
  }

  Future<bool> login(String username, String password) async {
    final isValid = await _prefsService.validateCredentials(username, password);
    
    if (isValid) {
      _isLoggedIn = true;
      await _prefsService.setLoginStatus(true);
      notifyListeners();
      return true;
    }
    return false;
  }

  Future<void> logout() async {
    _isLoggedIn = false;
    await _prefsService.logout();
    notifyListeners();
  }
}