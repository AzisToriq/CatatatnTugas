// lib/models/task_model.dart

import 'package:hive_flutter/hive_flutter.dart';

// ⭐️ Import file yang digenerate (Wajib!)
part 'task_model.g.dart'; 

// ⭐️ Tambahkan @HiveType dengan ID unik (0)
@HiveType(typeId: 0)
class Task {
  
  // ⭐️ Tambahkan @HiveField(n) untuk setiap properti
  @HiveField(0)
  String title;
  
  @HiveField(1)
  String date; 
  
  @HiveField(2)
  bool isDone;
  
  @HiveField(3)
  DateTime? completedTime; 
  
  Task({
    required this.title,
    required this.date,
    this.isDone = false,
    this.completedTime,
  });
}