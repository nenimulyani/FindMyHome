import 'package:flutter/material.dart';
import '../database/database_helper.dart';
import 'register_screen.dart';
import 'home_screen.dart';
import 'main_navigation.dart';
import 'package:shared_preferences/shared_preferences.dart';



class LoginScreen extends StatefulWidget {
  const LoginScreen({super.key});
  
  @override
  State<LoginScreen> createState() => _LoginScreenState();
}

class _LoginScreenState extends State<LoginScreen> {
  final email = TextEditingController();
  final password = TextEditingController();

  void login() async {
  // 🔸 VALIDASI INPUT KOSONG (WAJIB PALING ATAS)
  if (email.text.isEmpty || password.text.isEmpty) {
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: const Text('Email dan password wajib diisi'),
        backgroundColor: Colors.orange,
        behavior: SnackBarBehavior.floating,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(12),
        ),
        margin: const EdgeInsets.all(16),
      ),
    );
    return; // ⛔ stop proses login
  }

  // 🔸 CEK KE DATABASE
  final user = await DatabaseHelper.instance.loginUser(
    email.text,
    password.text,
  );

  if (user == null) {
    // ❌ LOGIN GAGAL
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: const Text('Email atau password salah'),
        backgroundColor: Colors.redAccent,
        behavior: SnackBarBehavior.floating,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(12),
        ),
        margin: const EdgeInsets.all(16),
      ),
    );
  } else {
    // ✅ LOGIN BERHASIL
    final prefs = await SharedPreferences.getInstance();
    await prefs.setBool('isLogin', true);

    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: const Text('Login berhasil'),
        backgroundColor: const Color(0xFF4F8A9D),
        behavior: SnackBarBehavior.floating,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(12),
        ),
        margin: const EdgeInsets.all(16),
      ),
    );

    // ⏳ Delay biar pesan kebaca dulu
    Future.delayed(const Duration(seconds: 1), () {
    Navigator.pushReplacement(
      context,
      MaterialPageRoute(
        builder: (_) => const MainNavigation(),
      ),
    );
  });
  }
}

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      // ✅ APPBAR TETAP ADA (TIDAK DIUBAH)
      appBar: AppBar(
        title: const Text('FIND MYHOME'),
        centerTitle: true,
        backgroundColor: Colors.white,
        foregroundColor: Colors.black,
        elevation: 0,
      ),

      body: Padding(
        padding: const EdgeInsets.fromLTRB(24, 20, 24, 24),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // ✅ HEADING (Playfair)
            const Text(
              'Welcome back',
              style: TextStyle(
                fontFamily: 'PlayfairDisplay',
                fontSize: 22, // BALIK KE PUNYAMU
                fontWeight: FontWeight.bold,
              ),
            ),

            const SizedBox(height: 20),

            // ✅ LABEL + INPUT (SplineSans via theme)
            const Text('Email or Phone'),
            const SizedBox(height: 8),
            TextField(
              controller: email,
              decoration: const InputDecoration(
                hintText: 'Enter your email or phone',
              ),
            ),

            const SizedBox(height: 16),

            const Text('Password'),
            const SizedBox(height: 8),
            TextField(
              controller: password,
              obscureText: true,
              decoration: const InputDecoration(
                hintText: 'Enter your password',
              ),
            ),

            const SizedBox(height: 8),

            const Text(
              'Forgot Password?',
              style: TextStyle(
                color: Color(0xFF4F8A9D),
              ),
            ),

            const SizedBox(height: 24),

            // ✅ BUTTON (SplineSans BOLD via theme)
            ElevatedButton(
              onPressed: login,
              child: const Text('Login'),
            ),

            const Spacer(),

            Center(
              child: TextButton(
                onPressed: () {
                  Navigator.push(
                    context,
                    MaterialPageRoute(
                      builder: (_) => const RegisterScreen(),
                    ),
                  );
                },
                child: const Text(
                  "Don't have an account? Sign up",
                  style: TextStyle(
                    color: Color(0xFF4F8A9D),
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
