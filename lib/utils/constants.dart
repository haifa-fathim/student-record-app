import 'package:flutter/material.dart';

class AppConstants {
  static const String isLoggedInKey = 'isLoggedIn';
  static const String usernameKey = 'username';
  static const String passwordKey = 'password';
  
  static const String studentsBox = 'students';
  static const String authBox = 'auth';
  
  static const String defaultUsername = 'haifa';
  static const String defaultPassword = '123';
  
  static const String appName = 'Student Record App';
  static const String appVersion = '1.0.0';
  
  static const String requiredField = 'This field is required';
  static const String invalidAge = 'Please enter a valid age (5-25)';
  static const String invalidCredentials = 'Invalid username or password';
  
  static const String loginSuccess = 'Login successful';
  static const String studentAdded = 'Student added successfully';
  static const String studentUpdated = 'Student updated successfully';
  static const String studentDeleted = 'Student deleted successfully';
  
  
  static const Color primaryColor = Color(0xFF2196F3);
  static const Color primaryDarkColor = Color(0xFF1976D2);
  static const Color accentColor = Color(0xFF03A9F4);
  static const Color backgroundColor = Color(0xFFF5F5F5);
  static const Color cardColor = Color(0xFFFFFFFF);
  static const Color textPrimaryColor = Color(0xFF212121);
  static const Color textSecondaryColor = Color(0xFF757575);
  static const Color errorColor = Color(0xFFD32F2F);
  static const Color successColor = Color(0xFF388E3C);
  static const Color warningColor = Color(0xFFFFA000);
  
  static const TextStyle titleLargeText = TextStyle(
    fontSize: 24,
    fontWeight: FontWeight.bold,
    color: Color(0xFF212121),
  );
  
  static const TextStyle titleMediumText = TextStyle(
    fontSize: 20,
    fontWeight: FontWeight.bold,
    color: Color(0xFF212121),
  );
  
  static const TextStyle bodyLargeText = TextStyle(
    fontSize: 16,
    color: Color(0xFF212121),
  );
  
  static const TextStyle bodyMediumText = TextStyle(
    fontSize: 14,
    color: Color(0xFF757575),
  );
  
  static const TextStyle captionText = TextStyle(
    fontSize: 12,
    color: Color(0xFF757575),
  );
}