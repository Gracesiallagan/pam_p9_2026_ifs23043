import 'package:flutter/material.dart';

class AuthProvider extends ChangeNotifier {
  bool _isLoggedIn = false;

  bool get isLoggedIn => _isLoggedIn;

  // Akun admin hardcode
  static const String _adminUsername = "admin";
  static const String _adminPassword = "admin123";

  bool login(String username, String password) {
    if (username == _adminUsername && password == _adminPassword) {
      _isLoggedIn = true;
      notifyListeners();
      return true;
    }
    return false;
  }

  void logout() {
    _isLoggedIn = false;
    notifyListeners();
  }
}
