// lib/services/task_data.dart

import 'package:hive_flutter/hive_flutter.dart';
import '../models/task_model.dart';

class TaskData {
  // ⭐️ 1. Akses Box Hive (sudah dibuka di main.dart)
  static final _taskBox = Hive.box('dataBox'); 
  // Kunci unik untuk menyimpan daftar tugas
  static const String _tasksKey = 'TODOS_LIST'; 

  // ⭐️ 2. Muat data dari Hive saat class diakses pertama kali
  static List<Task> _tasks = _loadTasksFromHive();

  // --- PRIVATE FUNCTIONS UNTUK HIVE ---

  static List<Task> _loadTasksFromHive() {
    // Memuat data. Jika key tidak ditemukan, kembalikan list kosong
    var rawList = _taskBox.get(_tasksKey, defaultValue: []);
    // Cast list dynamic yang diambil Hive menjadi List<Task>
    return rawList.cast<Task>(); 
  }

  static void _saveTasksToHive() {
    // Menyimpan seluruh list kembali ke Hive
    _taskBox.put(_tasksKey, _tasks);
  }

  // --- PUBLIC GETTERS (Tanpa Perubahan Logika) ---

  static List<Task> get activeTasks => _tasks.where((task) => !task.isDone).toList();
  
  static List<Task> get historyTasks {
    final list = _tasks.where((t) => t.isDone).toList();
    // Pastikan completedTime tidak null sebelum sorting
    list.sort((a, b) {
      if (a.completedTime == null || b.completedTime == null) return 0;
      return b.completedTime!.compareTo(a.completedTime!);
    });
    return list;
  }
  
  static int get totalCompleted => _tasks.where((t) => t.isDone).length;

  // --- PUBLIC MUTATORS (Tambahkan _saveTasksToHive() ) ---

  static void addTask(String title, String date) {
    _tasks.add(Task(title: title, date: date));
    _saveTasksToHive(); // ⭐️ Simpan ke Hive
  }

  static void toggleStatus(Task task) {
    // Temukan index tugas yang dimodifikasi untuk memastikan perubahan diterapkan pada list _tasks
    int index = _tasks.indexWhere((t) => t == task);
    if (index != -1) {
      _tasks[index].isDone = !_tasks[index].isDone;
      _tasks[index].completedTime = _tasks[index].isDone ? DateTime.now() : null;
      _saveTasksToHive(); // ⭐️ Simpan ke Hive
    }
  }

  static void deleteTask(Task task) {
    _tasks.removeWhere((t) => t == task);
    _saveTasksToHive(); // ⭐️ Simpan ke Hive
  }
}