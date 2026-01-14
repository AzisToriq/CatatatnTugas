// lib/screens/onboarding_screen.dart

import 'package:flutter/material.dart';
// ⭐️ Import Hive
import 'package:hive_flutter/hive_flutter.dart'; 
import 'login_screen.dart'; // ⭐️ PENTING: Arahkan ke Login, bukan Home

class OnboardingScreen extends StatefulWidget {
  const OnboardingScreen({super.key});

  @override
  State<OnboardingScreen> createState() => _OnboardingScreenState();
}

class _OnboardingScreenState extends State<OnboardingScreen> {
  final PageController _pageController = PageController();
  int _currentPage = 0;

  // ⭐️ Akses Hive Box dan Kunci Status Onboarding
  final _profileBox = Hive.box('dataBox');
  static const String ONBOARDING_COMPLETED_KEY = 'onboardingCompleted';

  // Data Slide Intro
  final List<Map<String, dynamic>> _onboardingData = [ 
    {
      "title": "Welcome, APP CATATAN!",
      "desc": "Aplikasi manajemen tugas terbaik dengan mode gelap yang nyaman di mata.",
      "icon": Icons.waving_hand
    },
    {
      "title": "Stay Organized",
      "desc": "Catat, kerjakan, dan tandai selesai. Semua tersusun rapi dalam satu tempat.",
      "icon": Icons.list_alt
    },
    {
      "title": "Get Things Done",
      "desc": "Mulai produktif hari ini. Fokus pada apa yang benar-benar penting.",
      "icon": Icons.rocket_launch
    },
  ];

  // ⭐️ FUNGSI NAVIGASI FINAL & SIMPAN STATUS KE HIVE
  void _finishOnboarding() {
    // 1. Simpan flag ke Hive agar onboarding tidak muncul lagi
    _profileBox.put(ONBOARDING_COMPLETED_KEY, true);
    
    // 2. Navigasi ke LOGIN SCREEN (Sesuai alur logika UAS)
    Navigator.pushReplacement(
      context,
      MaterialPageRoute(builder: (context) => const LoginScreen()),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFF121212), 
      body: SafeArea(
        child: Column(
          children: [
            // TOMBOL SKIP di Pojok Kanan Atas
            Align(
              alignment: Alignment.topRight,
              child: TextButton(
                onPressed: _finishOnboarding, // Panggil fungsi selesai
                child: const Text("Skip", style: TextStyle(color: Colors.grey)),
              ),
            ),
            
            const Spacer(),

            // SLIDER PAGE VIEW
            SizedBox(
              height: 400,
              child: PageView.builder(
                controller: _pageController,
                onPageChanged: (value) => setState(() => _currentPage = value),
                itemCount: _onboardingData.length,
                itemBuilder: (context, index) {
                  return Column(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      // Icon Gede Glowing
                      Container(
                        height: 150, width: 150,
                        decoration: BoxDecoration(
                          shape: BoxShape.circle,
                          color: const Color(0xFF1E1E1E),
                          boxShadow: [
                            BoxShadow(
                              color: const Color(0xFF6200EE).withOpacity(0.3),
                              blurRadius: 30,
                              spreadRadius: 5,
                            )
                          ],
                        ),
                        child: Icon(
                          _onboardingData[index]["icon"] as IconData, 
                          size: 80,
                          color: const Color(0xFF00E5FF),
                        ),
                      ),
                      const SizedBox(height: 40),
                      Text(
                        _onboardingData[index]["title"]!,
                        style: const TextStyle(
                          fontSize: 28, fontWeight: FontWeight.bold, color: Colors.white
                        ),
                      ),
                      const SizedBox(height: 15),
                      Padding(
                        padding: const EdgeInsets.symmetric(horizontal: 40),
                        child: Text(
                          _onboardingData[index]["desc"]!,
                          textAlign: TextAlign.center,
                          style: const TextStyle(fontSize: 16, color: Colors.grey, height: 1.5),
                        ),
                      ),
                    ],
                  );
                },
              ),
            ),

            const Spacer(),

            // INDIKATOR TITIK (Dots)
            Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: List.generate(
                _onboardingData.length,
                (index) => AnimatedContainer(
                  duration: const Duration(milliseconds: 300),
                  margin: const EdgeInsets.only(right: 5),
                  height: 8,
                  width: _currentPage == index ? 24 : 8,
                  decoration: BoxDecoration(
                    color: _currentPage == index ? const Color(0xFF6200EE) : Colors.grey.shade800,
                    borderRadius: BorderRadius.circular(4),
                  ),
                ),
              ),
            ),

            const SizedBox(height: 40),

            // TOMBOL NEXT / START
            Padding(
              padding: const EdgeInsets.all(24.0),
              child: SizedBox(
                width: double.infinity,
                height: 56,
                child: ElevatedButton(
                  onPressed: () {
                    if (_currentPage == _onboardingData.length - 1) {
                      _finishOnboarding(); // Selesai -> Masuk Login
                    } else {
                      // Geser Next
                      _pageController.nextPage(
                        duration: const Duration(milliseconds: 300),
                        curve: Curves.easeIn,
                      );
                    }
                  },
                  style: ElevatedButton.styleFrom(
                    backgroundColor: const Color(0xFF6200EE), 
                    foregroundColor: Colors.white,
                    shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
                    elevation: 10,
                    shadowColor: const Color(0xFF6200EE).withOpacity(0.5),
                  ),
                  child: Text(
                    _currentPage == _onboardingData.length - 1 ? "Mulai Sekarang 🚀" : "Lanjut",
                    style: const TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}