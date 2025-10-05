import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import 'package:aplikasi_materi_kurikulum/providers/user_provider.dart';
import 'package:aplikasi_materi_kurikulum/screens/modul_list_screen.dart';
import 'package:aplikasi_materi_kurikulum/screens/catatan_screen.dart';
import 'package:aplikasi_materi_kurikulum/screens/pengaturan_screen.dart';
import 'package:aplikasi_materi_kurikulum/screens/profile_screen.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  int _index = 1; // 0: Catatan, 1: Beranda, 2: Pengaturan

  final List<Widget> _pages = const [
    CatatanScreen(),
    ModulListScreen(),
    PengaturanScreen(),
  ];

  String get _title {
    switch (_index) {
      case 0:
        return 'Catatan';
      case 1:
        return 'Beranda';
      case 2:
        return 'Pengaturan';
      default:
        return '';
    }
  }

  @override
  Widget build(BuildContext context) {
    final userProv = context.watch<UserProvider>();

    return Scaffold(
      appBar: AppBar(
        title: Text(
          _title,
          style: const TextStyle(fontWeight: FontWeight.bold),
        ),
        actions: [
          IconButton(
            tooltip: 'Profil',
            icon: const Icon(Icons.person),
            onPressed: () {
              // ✅ pakai isLoggedIn dari UserProvider
              if (!userProv.isLoggedIn) {
                ScaffoldMessenger.of(context).showSnackBar(
                  const SnackBar(
                    content: Text('Silakan login terlebih dahulu'),
                    behavior: SnackBarBehavior.floating,
                  ),
                );
                return;
              }

              // buka halaman profil
              Navigator.push(
                context,
                MaterialPageRoute(
                  builder: (_) => ProfileScreen(),
                ),
              );
            },
          ),
        ],
      ),
      body: _pages[_index],
      bottomNavigationBar: BottomNavigationBar(
        currentIndex: _index,
        onTap: (i) => setState(() => _index = i),
        selectedItemColor: Colors.deepPurple,
        unselectedItemColor: Colors.grey,
        items: const [
          BottomNavigationBarItem(
            icon: Icon(Icons.note),
            label: 'Catatan',
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.home),
            label: 'Beranda',
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.settings),
            label: 'Pengaturan',
          ),
        ],
      ),
    );
  }
}
