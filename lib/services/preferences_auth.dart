import 'package:shared_preferences/shared_preferences.dart';

class AuthPreferences {
  static SharedPreferences? _prefs;

  /// Inisialisasi SharedPreferences (dipanggil di main)
  static Future<void> init() async {
    _prefs ??= await SharedPreferences.getInstance();
  }

  /// Simpan username user setelah login
  static Future<void> saveUsername(String username) async {
    if (_prefs == null) {
      await init();
    }
    await _prefs!.setString('username', username);
  }

  /// Ambil username yang tersimpan (untuk auto login)
  static Future<String?> getUsername() async {
    if (_prefs == null) {
      await init();
    }
    return _prefs!.getString('username');
  }

  /// Hapus data login
  static Future<void> clearLoginData() async {
    if (_prefs == null) {
      await init();
    }
    await _prefs!.remove('username');
  }

  /// Alias untuk kompatibilitas lama
  static Future<void> logout() async {
    await clearLoginData();
  }
}
