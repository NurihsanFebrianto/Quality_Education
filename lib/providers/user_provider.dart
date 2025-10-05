import 'dart:async';
import 'package:flutter/foundation.dart';
import 'package:aplikasi_materi_kurikulum/services/preferences_last_materi.dart';
import '../models/user.dart';

class UserProvider with ChangeNotifier {
  User? _currentUser;
  User? get currentUser => _currentUser;

  bool get isLoggedIn => _currentUser != null;

  /// Stream agar bagian lain aplikasi bisa mendengarkan perubahan user
  final _controller = StreamController<User?>.broadcast();
  Stream<User?> get userStream => _controller.stream;

  // ---------------------- MATERI TERAKHIR ----------------------

  /// Simpan materi terakhir yang dibuka
  Future<void> setMateriTerakhir({
    required String modulId,
    required String modulNama,
    required String babId,
    required String babNama,
  }) async {
    if (_currentUser == null) return;

    final materiData = {
      'modulId': modulId,
      'modulNama': modulNama,
      'babId': babId,
      'babNama': babNama,
    };

    await LastMateriPreferences.saveLastMateri(materiData);
    notifyListeners();
  }

  /// Ambil materi terakhir yang disimpan
  Future<Map<String, String>?> getMateriTerakhir() async {
    final data = await LastMateriPreferences.getLastMateri();
    return data;
  }

  // ---------------------- UTILITY ----------------------

  /// Cek apakah fungsi tertentu tersedia (menghindari error hasMethod)
  bool hasMethod(String methodName) {
    final methods = {
      'setMateriTerakhir': setMateriTerakhir,
      'getMateriTerakhir': getMateriTerakhir,
    };
    return methods.containsKey(methodName);
  }

  // ---------------------- DISPOSE ----------------------

  @override
  void dispose() {
    _controller.close();
    super.dispose();
  }

  void autoLogin() {}
}
