// lib/screens/splash_screen.dart

import 'dart:async';
import 'package:flutter/material.dart';
// ⭐️ Import Hive & Shared Preferences
import 'package:hive_flutter/hive_flutter.dart'; 
import 'package:shared_preferences/shared_preferences.dart'; 

import 'home_screen.dart'; 
import 'onboarding_screen.dart';
import 'login_screen.dart'; // ⭐️ Wajib import ini buat arahin ke Login

class SplashScreen extends StatefulWidget {
  const SplashScreen({super.key});

  @override
  State<SplashScreen> createState() => _SplashScreenState();
}

class _SplashScreenState extends State<SplashScreen> {
  // ⭐️ Kunci yang digunakan di OnboardingScreen & LoginScreen
  static const String ONBOARDING_COMPLETED_KEY = 'onboardingCompleted';
  static const String LOGIN_STATUS_KEY = 'isLoggedIn';

  @override
  void initState() {
    super.initState();
    // Tunggu 3 detik lalu cek status
    Timer(const Duration(seconds: 3), () {
      _checkStatus();
    });
  }

  // ⭐️ FUNGSI BARU: CEK ONBOARDING + CEK LOGIN
  void _checkStatus() async {
    // 1. Cek Hive (Onboarding)
    // Asumsi box 'dataBox' sudah dibuka di main.dart
    final profileBox = Hive.box('dataBox');
    final bool onboardingCompleted = profileBox.get(ONBOARDING_COMPLETED_KEY) ?? false;

    // 2. Cek Shared Preferences (Login Status)
    final prefs = await SharedPreferences.getInstance();
    final bool isLoggedIn = prefs.getBool(LOGIN_STATUS_KEY) ?? false;

    // 3. Tentukan Tujuan Navigasi
    Widget nextScreen;

    if (!onboardingCompleted) {
      // Kondisi 1: Belum pernah buka aplikasi -> Ke Onboarding
      nextScreen = const OnboardingScreen();
    } else if (!isLoggedIn) {
      // Kondisi 2: Udah Onboarding tapi belum Login/Logout -> Ke Login
      nextScreen = const LoginScreen();
    } else {
      // Kondisi 3: Aman semua -> Ke Home
      nextScreen = const HomeScreen();
    }

    if (!mounted) return;

    // Lakukan navigasi
    Navigator.of(context).pushReplacement(
      MaterialPageRoute(builder: (_) => nextScreen), 
    );
  }

  @override
  Widget build(BuildContext context) {
    // BAGIAN UI INI TIDAK DIUBAH SAMA SEKALI (SESUAI REQUEST)
    return Scaffold(
      backgroundColor: const Color(0xFF0F0F0F),
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            // Logo Icon Glowing
            Container(
              height: 100,
              width: 100,
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(25),
                gradient: const LinearGradient(
                  colors: [Color(0xFFD500F9), Color(0xFF00E5FF)],
                  begin: Alignment.topLeft,
                  end: Alignment.bottomRight,
                ),
                boxShadow: [
                  BoxShadow(
                    color: const Color(0xFFD500F9).withOpacity(0.5),
                    blurRadius: 30,
                    offset: const Offset(0, 0),
                  )
                ],
              ),
              child: const Icon(Icons.check_rounded, size: 60, color: Colors.white),
            ),
            const SizedBox(height: 30),
            
            // Text dengan Efek Shader (Warna-warni)
            ShaderMask(
              shaderCallback: (bounds) => const LinearGradient(
                colors: [Color(0xFFD500F9), Color(0xFF00E5FF)],
              ).createShader(bounds),
              child: const Text(
                'Aplikasi ToDo List',
                style: TextStyle(
                  fontSize: 28,
                  fontWeight: FontWeight.bold,
                  color: Colors.white,
                ),
              ),
            ),
            const SizedBox(height: 10),
            const Text(
              'Your Personal Assistant',
              style: TextStyle(color: Colors.grey),
            ),
            const SizedBox(height: 80),
            const CircularProgressIndicator(color: Color(0xFFD500F9)),
          ],
        ),
      ),
    );
  }
}