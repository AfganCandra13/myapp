import 'package:flutter/material.dart';
import 'screens/login_screen.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    // Kriteria 5: Membuat tampilan lebih menarik dengan ThemeData kustom
    return MaterialApp(
      title: 'Aplikasi To-Do Sederhana',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        // Kustomisasi warna utama
        primarySwatch: Colors.deepPurple,
        appBarTheme: const AppBarTheme(
          backgroundColor: Colors.deepPurple,
          foregroundColor: Colors.white,
          elevation: 4,
        ),
        // Kustomisasi floating action button
        floatingActionButtonTheme: const FloatingActionButtonThemeData(
          backgroundColor: Colors.deepOrange,
        ),
      ),
      home: const LoginScreen(), // Tampilan awal adalah LoginScreen
    );
  }
}