import 'package:flutter/material.dart';
import '../models/catatan.dart';
import '../services/storage_service.dart';

class CatatanProvider with ChangeNotifier {
  List<Catatan> _items = [];

  List<Catatan> get daftarCatatan => List.unmodifiable(_items);

  CatatanProvider() {
    _loadCatatanFromStorage(); // ← BAGIAN 10: LOAD DATA SAAT APP DIBUKA
  }

  Future<void> _loadCatatanFromStorage() async {
    _items =
        await StorageService.loadCatatan(); // ← BAGIAN 11: PANGGIL SERVICE LOAD
    notifyListeners();
  }

  Future<void> _saveToStorage() async {
    await StorageService.saveCatatan(
        _items); // ← BAGIAN 12: PANGGIL SERVICE SAVE
  }

  List<Catatan> catatanUntuk(String? modulId, String? babId) {
    if (modulId == null && babId == null) return daftarCatatan;
    return _items.where((c) {
      if (modulId != null && babId != null) {
        return c.modulId == modulId && c.babId == babId;
      } else if (modulId != null) {
        return c.modulId == modulId;
      } else if (babId != null) {
        return c.babId == babId;
      }
      return false;
    }).toList();
  }

  Future<void> tambahCatatan(String isi,
      {String? modulId, String? babId}) async {
    _items.add(Catatan(
      // ← Operasi business logic
      id: DateTime.now().millisecondsSinceEpoch.toString(),
      isi: isi,
      modulId: modulId,
      babId: babId,
    ));
    notifyListeners();
    await _saveToStorage(); // ← BAGIAN 13: AUTO SAVE SETELAH TAMBAH
  }

  Future<void> updateCatatan(String id, String isiBaru) async {
    final index = _items.indexWhere((catatan) => catatan.id == id);
    if (index != -1) {
      _items[index].isi = isiBaru; // ← Operasi business logic
      notifyListeners();
      await _saveToStorage(); // ← BAGIAN 14: AUTO SAVE SETELAH EDIT
    }
  }

  Future<void> hapusCatatan(String id) async {
    _items
        .removeWhere((catatan) => catatan.id == id); // ← Operasi business logic
    notifyListeners();
    await _saveToStorage(); // ← BAGIAN 15: AUTO SAVE SETELAH HAPUS
  }
}
