import 'package:shared_preferences/shared_preferences.dart';
import 'dart:convert';
import '../models/catatan.dart';

class StorageService {
  static const String _catatanKey = 'catatan_data';

  static Future<void> saveCatatan(List<Catatan> catatanList) async {
    final prefs =
        await SharedPreferences.getInstance(); // ← BAGIAN 3: GET INSTANCE
    final catatanMapList =
        catatanList.map((catatan) => catatan.toMap()).toList();
    final catatanJson =
        json.encode(catatanMapList); // ← BAGIAN 4: CONVERT TO JSON
    await prefs.setString(
        _catatanKey, catatanJson); // ← BAGIAN 5: SAVE TO STORAGE
  }

  static Future<List<Catatan>> loadCatatan() async {
    final prefs =
        await SharedPreferences.getInstance(); // ← BAGIAN 6: GET INSTANCE
    final catatanJson =
        prefs.getString(_catatanKey); // ← BAGIAN 7: LOAD FROM STORAGE

    if (catatanJson != null) {
      final List<dynamic> catatanMapList =
          json.decode(catatanJson); // ← BAGIAN 8: PARSE JSON
      return catatanMapList
          .map((map) => Catatan.fromMap(map))
          .toList(); // ← BAGIAN 9: CONVERT TO OBJECT
    }
    return [];
  }
}
