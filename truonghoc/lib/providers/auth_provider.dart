import 'package:flutter/material.dart';

enum UserRole { student, parent, admin }

class AuthProvider with ChangeNotifier {
  String? _userEmail;
  UserRole? _role;

  String? get userEmail => _userEmail;
  UserRole? get role => _role;
  bool get isLoggedIn => _userEmail != null;

  // Dữ liệu local để test 3 loại user
  final List<Map<String, dynamic>> _users = [
    {
      'email': 'student@gmail.com',
      'password': '123456',
      'role': UserRole.student,
    },
    {
      'email': 'parent@gmail.com',
      'password': '123456',
      'role': UserRole.parent,
    },
    {
      'email': 'admin@gmail.com',
      'password': '123456',
      'role': UserRole.admin,
    },
  ];

  Future<void> login(String email, String password) async {
    await Future.delayed(Duration(seconds: 1)); // simulate delay
    final user = _users.firstWhere(
      (u) => u['email'] == email && u['password'] == password,
      orElse: () => {},
    );
    if (user.isEmpty) {
      throw Exception("Email hoặc mật khẩu không đúng");
    }
    _userEmail = user['email'];
    _role = user['role'];
    notifyListeners();
  }

  void logout() {
    _userEmail = null;
    _role = null;
    notifyListeners();
  }
}
