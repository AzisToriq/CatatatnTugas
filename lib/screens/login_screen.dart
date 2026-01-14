// lib/screens/login_screen.dart

import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'home_screen.dart';

class LoginScreen extends StatefulWidget {
  const LoginScreen({super.key});

  @override
  State<LoginScreen> createState() => _LoginScreenState();
}

class _LoginScreenState extends State<LoginScreen> {
  final TextEditingController _usernameController = TextEditingController();
  final TextEditingController _passwordController = TextEditingController();
  
  // Default mode: Login. User bisa ganti ke Daftar.
  bool _isLoginMode = true; 
  bool _isLoading = false;

  // ⭐️ LOGIKA REGISTER (SIMPAN KE LOCAL STORAGE)
  void _handleRegister() async {
    String username = _usernameController.text.trim();
    String password = _passwordController.text.trim();

    if (username.isEmpty || password.isEmpty) {
      ScaffoldMessenger.of(context).showSnackBar(const SnackBar(content: Text("Isi dulu username & password-nya dong!")));
      return;
    }

    setState(() => _isLoading = true);
    await Future.delayed(const Duration(seconds: 1)); // Delay biar kerasa prosesnya

    final prefs = await SharedPreferences.getInstance();
    
    // ⭐️ INI KUNCINYA: Simpan data pendaftaran ke Shared Preferences
    await prefs.setString('registeredUser', username);
    await prefs.setString('registeredPass', password);

    if (!mounted) return;

    setState(() {
      _isLoading = false;
      _isLoginMode = true; // Setelah sukses daftar, otomatis pindah ke tab Login
    });

    // Kasih feedback sukses
    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(
        content: Text("Registrasi Berhasil! Silakan Login."),
        backgroundColor: Colors.green,
      ),
    );
  }

  // ⭐️ LOGIKA LOGIN (CEK DARI LOCAL STORAGE)
  void _handleLogin() async {
    setState(() => _isLoading = true);
    await Future.delayed(const Duration(seconds: 1));

    String inputUser = _usernameController.text.trim();
    String inputPass = _passwordController.text.trim();

    final prefs = await SharedPreferences.getInstance();
    
    // ⭐️ AMBIL DATA DARI MEMORI HP
    String? savedUser = prefs.getString('registeredUser');
    String? savedPass = prefs.getString('registeredPass');

    // ⭐️ VALIDASI KETAT
    if (savedUser == null || savedPass == null) {
      // Kasus: Belum pernah daftar sama sekali
      setState(() => _isLoading = false);
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text("Akun tidak ditemukan! Silakan DAFTAR dulu."),
          backgroundColor: Colors.orange,
        ),
      );
    } else if (inputUser == savedUser && inputPass == savedPass) {
      // Kasus: Cocok
      await prefs.setBool('isLoggedIn', true); // Kunci sesi login
      
      if (!mounted) return;
      Navigator.of(context).pushReplacement(
        MaterialPageRoute(builder: (_) => const HomeScreen()),
      );
    } else {
      // Kasus: Salah Password / Username
      setState(() => _isLoading = false);
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text("Username atau Password salah!"),
          backgroundColor: Colors.red,
        ),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFF0F0F0F), 
      body: Center(
        child: SingleChildScrollView(
          padding: const EdgeInsets.all(24.0),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              // Icon Animasi Gembok/Orang
              AnimatedContainer(
                duration: const Duration(milliseconds: 500),
                padding: const EdgeInsets.all(20),
                decoration: BoxDecoration(
                  shape: BoxShape.circle,
                  border: Border.all(
                    color: _isLoginMode ? const Color(0xFF00E5FF) : const Color(0xFFD500F9), 
                    width: 2
                  ),
                  boxShadow: [
                     BoxShadow(
                      color: (_isLoginMode ? const Color(0xFF00E5FF) : const Color(0xFFD500F9)).withOpacity(0.3),
                      blurRadius: 20,
                    )
                  ]
                ),
                child: Icon(
                  _isLoginMode ? Icons.lock_outline : Icons.person_add_alt_1, 
                  size: 50, 
                  color: _isLoginMode ? const Color(0xFF00E5FF) : const Color(0xFFD500F9)
                ),
              ),
              const SizedBox(height: 30),
              
              // Judul Halaman
              Text(
                _isLoginMode ? 'Selamat Datang!' : 'Buat Akun Baru',
                style: const TextStyle(color: Colors.white, fontSize: 24, fontWeight: FontWeight.bold),
              ),
              const SizedBox(height: 10),
              Text(
                _isLoginMode ? 'Silakan login untuk masuk' : 'Simpan data anda secara lokal',
                style: const TextStyle(color: Colors.grey),
              ),
              const SizedBox(height: 30),

              // Input Field
              _buildTextField(_usernameController, 'Username', Icons.person_outline),
              const SizedBox(height: 20),
              _buildTextField(_passwordController, 'Password', Icons.lock_outline, isPassword: true),
              
              const SizedBox(height: 40),

              // Tombol Utama (Login / Daftar)
              SizedBox(
                width: double.infinity,
                height: 50,
                child: ElevatedButton(
                  onPressed: _isLoading ? null : (_isLoginMode ? _handleLogin : _handleRegister),
                  style: ElevatedButton.styleFrom(
                    backgroundColor: _isLoginMode ? const Color(0xFFD500F9) : const Color(0xFF00E5FF),
                    shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
                  ),
                  child: _isLoading 
                    ? const CircularProgressIndicator(color: Colors.white)
                    : Text(
                        _isLoginMode ? 'MASUK' : 'DAFTAR',
                        style: const TextStyle(fontSize: 16, fontWeight: FontWeight.bold, color: Colors.white),
                      ),
                ),
              ),

              const SizedBox(height: 20),

              // Teks Ganti Mode (Interactive)
              Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Text(
                    _isLoginMode ? "Belum punya akun? " : "Sudah punya akun? ",
                    style: const TextStyle(color: Colors.grey),
                  ),
                  GestureDetector(
                    onTap: () {
                      setState(() {
                        _isLoginMode = !_isLoginMode; // Tukar status
                        _usernameController.clear(); // Bersihkan input biar rapi
                        _passwordController.clear();
                      });
                    },
                    child: Text(
                      _isLoginMode ? "Daftar Dulu" : "Login Aja",
                      style: TextStyle(
                        color: _isLoginMode ? const Color(0xFF00E5FF) : const Color(0xFFD500F9),
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  ),
                ],
              )
            ],
          ),
        ),
      ),
    );
  }

  // Widget Helper biar kodingan rapi
  Widget _buildTextField(TextEditingController controller, String hint, IconData icon, {bool isPassword = false}) {
    return TextField(
      controller: controller,
      obscureText: isPassword,
      style: const TextStyle(color: Colors.white),
      decoration: InputDecoration(
        hintText: hint,
        hintStyle: TextStyle(color: Colors.grey[600]),
        prefixIcon: Icon(icon, color: _isLoginMode ? const Color(0xFFD500F9) : const Color(0xFF00E5FF)),
        filled: true,
        fillColor: const Color(0xFF1E1E1E),
        border: OutlineInputBorder(borderRadius: BorderRadius.circular(12), borderSide: BorderSide.none),
        focusedBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(12),
          borderSide: BorderSide(color: _isLoginMode ? const Color(0xFFD500F9) : const Color(0xFF00E5FF)),
        ),
      ),
    );
  }
}