import 'package:flutter/material.dart';
import 'package:ukl_perpustakaan/models/book_model.dart';
import 'package:ukl_perpustakaan/pages/home_wrapper.dart';
import 'pages/splash_page.dart';
import 'pages/login_page.dart';
import 'pages/daftar_page.dart';
import 'pages/home_page.dart';
import 'pages/linimasa_page.dart';
import 'pages/detail_page.dart';
import 'pages/profile_page.dart';
import 'pages/faq_page.dart';

void main() {
  runApp(const SkyLibraryApp());
}

class SkyLibraryApp extends StatelessWidget {
  const SkyLibraryApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Sky Library',
      debugShowCheckedModeBanner: false,

      // ============================================
      // THEME SETTINGS (DARK + HOLOGRAM ACCENTS)
      // ============================================
      theme: ThemeData(
        brightness: Brightness.dark,
        scaffoldBackgroundColor: const Color(0xFF0A0A0D),
        colorScheme: const ColorScheme.dark(
          primary: Color(0xFFA855F7),   // holo violet
          secondary: Color(0xFF60A5FA), // cyber blue
        ),
        textTheme: const TextTheme(
          bodyMedium: TextStyle(color: Color.fromARGB(255, 255, 255, 255)),
        ),
        fontFamily: 'Roboto',
      ),

      // ============================================
      // ROUTE SETUP
      // ============================================
      initialRoute: '/',
      routes: {
        '/': (_) => const SplashPage(),
        '/login': (_) => const LoginPage(),
        '/daftar': (_) => const DaftarPage(),
        '/home': (_) => const HomeWrapper(),
      },
      onGenerateRoute: (settings) {
        if (settings.name == '/detail') {
          final book = settings.arguments as BookModel;
          return MaterialPageRoute(
            builder: (context) => DetailPage(book: book),
          );
        }
        return null;
      },
    );
  }
}
