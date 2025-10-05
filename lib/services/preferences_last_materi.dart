import 'package:shared_preferences/shared_preferences.dart';

class LastMateriPreferences {
  static SharedPreferences? _prefs;

  /// Inisialisasi (dipanggil di main)
  static Future<void> init() async {
    _prefs ??= await SharedPreferences.getInstance();
  }

  /// Simpan data materi terakhir
  static Future<void> saveLastMateri(Map<String, String> materi) async {
    await _prefs?.setString('last_materi_modulId', materi['modulId'] ?? '');
    await _prefs?.setString('last_materi_modulNama', materi['modulNama'] ?? '');
    await _prefs?.setString('last_materi_babId', materi['babId'] ?? '');
    await _prefs?.setString('last_materi_babNama', materi['babNama'] ?? '');
  }

  /// Ambil data materi terakhir
  static Future<Map<String, String>?> getLastMateri() async {
    if (_prefs == null) return null;

    final modulId = _prefs?.getString('last_materi_modulId');
    if (modulId == null || modulId.isEmpty) return null;

    return {
      'modulId': modulId,
      'modulNama': _prefs?.getString('last_materi_modulNama') ?? '',
      'babId': _prefs?.getString('last_materi_babId') ?? '',
      'babNama': _prefs?.getString('last_materi_babNama') ?? '',
    };
  }

  /// Hapus data materi terakhir (misalnya saat logout)
  static Future<void> clearLastMateri() async {
    await _prefs?.remove('last_materi_modulId');
    await _prefs?.remove('last_materi_modulNama');
    await _prefs?.remove('last_materi_babId');
    await _prefs?.remove('last_materi_babNama');
  }
}
