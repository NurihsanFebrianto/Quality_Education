import 'dart:async';
import 'package:aplikasi_materi_kurikulum/services/preferences_auth.dart';
import 'package:flutter/foundation.dart';
import '../database/user_db.dart';
import '../models/user.dart';

class AuthProvider with ChangeNotifier {
  User? _currentUser;
  User? get currentUser => _currentUser;

  bool get isLoggedIn => _currentUser != null;

  final _controller = StreamController<User?>.broadcast();
  Stream<User?> get userStream => _controller.stream;

  // ---------------------- AUTH SECTION ----------------------

  /// Registrasi user baru
  Future<bool> signUp(String name, String email, String password) async {
    final existingUser = await UserDB.instance.getUserByEmail(email);
    if (existingUser != null) return false;

    final newUser = User(name: name, email: email, password: password);
    await UserDB.instance.insertUser(newUser);
    return true;
  }

  /// Login user
  Future<bool> login(String email, String password) async {
    final user = await UserDB.instance.getUserByEmail(email);

    if (user != null && user.password == password) {
      _currentUser = user;

      // Simpan username untuk auto-login
      await AuthPreferences.saveUsername(user.name);

      _controller.sink.add(user);
      notifyListeners();
      return true;
    }
    return false;
  }

  /// Auto login jika ada username tersimpan
  Future<void> autoLogin() async {
    final savedUsername = await AuthPreferences.getUsername();
    if (savedUsername == null) return;

    final user = await UserDB.instance.getUserByName(savedUsername);
    if (user != null) {
      _currentUser = user;
      _controller.sink.add(user);
      notifyListeners();
    }
  }

  /// Logout user
  Future<void> logout() async {
    await AuthPreferences.logout();
    _currentUser = null;
    _controller.sink.add(null);
    notifyListeners();
  }

  @override
  void dispose() {
    _controller.close();
    super.dispose();
  }
}
