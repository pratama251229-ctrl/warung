import 'package:flutter/material.dart';

import '../models/user.dart';
import '../services/auth_service.dart';

class AuthProvider extends ChangeNotifier {
  final AuthService _authService = AuthService();

  User? get currentUser => _authService.currentUser;

  bool get isLoggedIn => _authService.isLoggedIn;

  bool get isAdmin => _authService.isAdmin;

  List<User> get allUsers => _authService.allUsers;

  bool login(String email, String password) {
    final success = _authService.login(email, password);
    if (success) {
      notifyListeners();
    }
    return success;
  }

  void logout() {
    _authService.logout();
    notifyListeners();
  }

  bool register(String nama, String email, String password) {
    final success = _authService.register(nama, email, password);
    if (success) {
      notifyListeners();
    }
    return success;
  }

  bool addUser(String nama, String email, String password, UserRole role) {
    final success = _authService.addUser(nama, email, password, role);
    if (success) {
      notifyListeners();
    }
    return success;
  }

  bool deleteUser(String userId) {
    final success = _authService.deleteUser(userId);
    if (success) {
      notifyListeners();
    }
    return success;
  }

  bool updateUserRole(String userId, UserRole newRole) {
    final success = _authService.updateUserRole(userId, newRole);
    if (success) {
      notifyListeners();
    }
    return success;
  }
}
