import 'package:flutter/material.dart';
import '../models/user.dart';

class AuthProvider extends ChangeNotifier {
  AppUser? _currentUser;
  final List<AppUser> _registeredUsers = [
    AppUser(
      id: 'u_demo',
      fullName: 'Demo Student',
      gender: 'Male',
      phone: '012345678',
      email: 'demo@app.com',
      password: '123456',
    ),
    AppUser(
      id: 'u_admin',
      fullName: 'Admin',
      gender: 'Female',
      phone: '099999999',
      email: 'admin@app.com',
      password: 'admin123',
      isAdmin: true,
    ),
  ];

  AppUser? get currentUser => _currentUser;
  bool get isLoggedIn => _currentUser != null;
  bool get isAdmin => _currentUser?.isAdmin ?? false;

  String? login(String email, String password) {
    final match = _registeredUsers.where(
      (u) => u.email.toLowerCase() == email.trim().toLowerCase(),
    );
    if (match.isEmpty) return 'Account not found';
    final user = match.first;
    if (user.password != password) return 'Incorrect password';
    _currentUser = user;
    notifyListeners();
    return null;
  }

  String? register({
    required String fullName,
    required String phone,
    required String email,
    required String password,
    String gender = 'Not specified',
  }) {
    final exists = _registeredUsers.any(
      (u) => u.email.toLowerCase() == email.trim().toLowerCase(),
    );
    if (exists) return 'This email is already registered';
    final newUser = AppUser(
      id: 'u_${DateTime.now().millisecondsSinceEpoch}',
      fullName: fullName,
      gender: gender,
      phone: phone,
      email: email,
      password: password,
    );
    _registeredUsers.add(newUser);
    _currentUser = newUser;
    notifyListeners();
    return null;
  }

  void updateProfile({
    String? fullName,
    String? gender,
    String? phone,
    String? profilePhoto,
  }) {
    if (_currentUser == null) return;
    if (fullName != null) _currentUser!.fullName = fullName;
    if (gender != null) _currentUser!.gender = gender;
    if (phone != null) _currentUser!.phone = phone;
    if (profilePhoto != null) _currentUser!.profilePhoto = profilePhoto;
    notifyListeners();
  }

  String? changePassword(String oldPassword, String newPassword) {
    if (_currentUser == null) return 'Not logged in';
    if (_currentUser!.password != oldPassword) return 'Current password is incorrect';
    _currentUser!.password = newPassword;
    notifyListeners();
    return null;
  }

  void logout() {
    _currentUser = null;
    notifyListeners();
  }
}
