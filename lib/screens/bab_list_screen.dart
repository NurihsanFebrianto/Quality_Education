import 'package:flutter/material.dart';
import '../models/modul.dart';
import '../models/bab.dart';
import 'detail_materi_screen.dart';

class BabListScreen extends StatelessWidget {
  final Modul modul;
  const BabListScreen({super.key, required this.modul});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text(modul.nama)),
      body: ListView.separated(
        itemCount: modul.daftarBab.length,
        separatorBuilder: (_, __) => const Divider(height: 1),
        itemBuilder: (context, index) {
          final Bab bab = modul.daftarBab[index];
          return ListTile(
            title: Text(bab.judul),
            trailing: const Icon(Icons.chevron_right),
            onTap: () {
              Navigator.push(
                context,
                MaterialPageRoute(
                  builder: (_) => DetailMateriScreen(
                    modulId: modul.id,
                    modulNama: modul.nama,
                    babId: bab.id,
                    babNama: bab.judul,
                    isiMateri: bab.isi,
                  ),
                ),
              );
            },
          );
        },
      ),
    );
  }
}
