import 'package:flutter/material.dart';
import '../models/modul.dart';
import '../models/bab.dart';

class ModulProvider with ChangeNotifier {
  final List<Modul> _daftarModul = [
    Modul(
      id: 'm1',
      nama: 'Bahasa Indonesia',
      daftarBab: List.generate(
        10,
        (i) => Bab(
          id: 'm1b${i + 1}',
          judul: 'Bab ${i + 1}: Kaidah & Wacana',
          isi:
              'Isi materi Bahasa Indonesia bab ${i + 1}. Penjelasan komprehensif seputar kaidah, paragraf, ringkasan, dan wacana.\n\nContoh isi panjang untuk demo. ' *
                  3,
        ),
      ),
    ),
    Modul(
      id: 'm2',
      nama: 'Bahasa Inggris',
      daftarBab: List.generate(
        10,
        (i) => Bab(
          id: 'm2b${i + 1}',
          judul: 'Bab ${i + 1}: Grammar & Reading',
          isi:
              'Isi materi Bahasa Inggris bab ${i + 1}. Penjelasan tentang grammar, tense, vocabulary, reading comprehension. ' *
                  3,
        ),
      ),
    ),
    Modul(
      id: 'm3',
      nama: 'Biologi',
      daftarBab: List.generate(
        10,
        (i) => Bab(
          id: 'm3b${i + 1}',
          judul: 'Bab ${i + 1}: Sel & Sistem Organ',
          isi:
              'Isi materi Biologi bab ${i + 1}. Pembahasan sel, jaringan, sistem organ, ekosistem, dan genetika. ' *
                  3,
        ),
      ),
    ),
  ];

  List<Modul> get daftarModul => _daftarModul;

  Modul? findModulById(String id) {
    try {
      return _daftarModul.firstWhere((m) => m.id == id);
    } catch (_) {
      return null;
    }
  }
}
