// lib/main.dart

import 'package:flutter/material.dart';
import 'package:hive_flutter/hive_flutter.dart';
import 'package:intl/date_symbol_data_local.dart'; // Untuk intl (Bahasa Indonesia)

import 'models/task_model.dart'; // ⭐️ Import model dan file .g.dart
import 'screens/splash_screen.dart';

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();
  
  // 1. Inisialisasi Hive
  await Hive.initFlutter();
  
  // 2. Daftar TypeAdapter yang dihasilkan oleh build_runner
  // Pastikan Anda sudah menjalankan 'flutter pub run build_runner build'
  Hive.registerAdapter(TaskAdapter());
  
  // 3. Buka Box yang akan digunakan oleh TaskData dan Onboarding
  await Hive.openBox('dataBox');
  
  // 4. Inisialisasi data lokal untuk intl (agar format tanggal di GradientBanner benar)
  await initializeDateFormatting('id_ID', null); 

  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'To Do List App',
      // Tema Dark Mode Default
      theme: ThemeData(
        brightness: Brightness.dark,
        scaffoldBackgroundColor: const Color(0xFF121212),
        primarySwatch: Colors.deepPurple,
        fontFamily: 'Poppins',
      ),
      // Awal aplikasi akan selalu dari SplashScreen
      home: const SplashScreen(),
    );
  }
}