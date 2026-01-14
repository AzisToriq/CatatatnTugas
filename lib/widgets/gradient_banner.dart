// lib/widgets/gradient_banner.dart

import 'package:flutter/material.dart';
// ⭐️ Import untuk format tanggal
import 'package:intl/intl.dart'; 

class GradientBanner extends StatelessWidget {
 final int taskCount;

 const GradientBanner({super.key, required this.taskCount});

 @override
 Widget build(BuildContext context) {
    // Ambil tanggal hari ini dan format ke Bahasa Indonesia
    final String todayDate = DateFormat('EEEE, d MMMM y', 'id_ID').format(DateTime.now());

  return Container(
   width: double.infinity,
   padding: const EdgeInsets.all(20),
   decoration: BoxDecoration(
    borderRadius: BorderRadius.circular(20),
    gradient: const LinearGradient(
     colors: [Color(0xFF7F00FF), Color(0xFF00E5FF)],
     begin: Alignment.centerLeft,
     end: Alignment.centerRight,
    ),
    boxShadow: [
     BoxShadow(
      color: const Color(0xFF7F00FF).withOpacity(0.4),
      blurRadius: 15,
      offset: const Offset(0, 8),
     ),
    ],
   ),
   child: Column(
    crossAxisAlignment: CrossAxisAlignment.start,
    children: [
          // ⭐️ Tampilkan Tanggal Hari Ini
          Text(
      todayDate,
      style: const TextStyle(color: Colors.white, fontSize: 16, fontWeight: FontWeight.w600),
     ),
     const Text(
      "Today's Focus",
      style: TextStyle(color: Colors.white70, fontSize: 14),
     ),
     const SizedBox(height: 10),
     Text(
      taskCount > 0
        ? "Kamu punya $taskCount tugas yang harus diselesaikan."
        : "Semua tugas selesai! Santai dulu.",
      style: const TextStyle(
       fontSize: 18,
       fontWeight: FontWeight.bold,
       color: Colors.white,
      ),
     ),
    ],
   ),
  );
 }
}