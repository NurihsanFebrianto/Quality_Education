import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:aplikasi_materi_kurikulum/providers/modul_provider.dart';
import 'package:aplikasi_materi_kurikulum/providers/catatan_provider.dart';
import 'package:aplikasi_materi_kurikulum/providers/user_provider.dart';
import 'package:aplikasi_materi_kurikulum/screens/login_screen.dart';
import 'package:aplikasi_materi_kurikulum/screens/home_screen.dart';
import 'package:aplikasi_materi_kurikulum/services/preferences_auth.dart';
import 'package:aplikasi_materi_kurikulum/services/preferences_last_materi.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();

  // Inisialisasi SharedPreferences untuk kedua layanan
  await AuthPreferences.init();
  await LastMateriPreferences.init();

  runApp(const AppKurikulum());
}

class AppKurikulum extends StatelessWidget {
  const AppKurikulum({super.key});

  @override
  Widget build(BuildContext context) {
    return MultiProvider(
      providers: [
        ChangeNotifierProvider(create: (_) => ModulProvider()),
        ChangeNotifierProvider(create: (_) => CatatanProvider()),
        ChangeNotifierProvider(
          create: (_) {
            final userProvider = UserProvider();
            userProvider.autoLogin();
            return userProvider;
          },
        ),
      ],
      child: Consumer<UserProvider>(
        builder: (context, userProv, _) {
          return MaterialApp(
            debugShowCheckedModeBanner: false,
            title: 'Aplikasi Materi Kurikulum',
            theme: ThemeData(
              primarySwatch: Colors.deepPurple,
              scaffoldBackgroundColor: Colors.grey[50],
              appBarTheme: const AppBarTheme(
                elevation: 0,
                centerTitle: true,
                backgroundColor: Colors.deepPurple,
                foregroundColor: Colors.white,
              ),
              bottomNavigationBarTheme: const BottomNavigationBarThemeData(
                selectedItemColor: Colors.deepPurple,
                unselectedItemColor: Colors.grey,
              ),
            ),
            home: userProv.isLoggedIn ? const HomeScreen() : LoginScreen(),
          );
        },
      ),
    );
  }
}
