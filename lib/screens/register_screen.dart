import 'package:flutter/material.dart';
import '../database/database_helper.dart';

class RegisterScreen extends StatefulWidget {
  const RegisterScreen({super.key});

  @override
  State<RegisterScreen> createState() => _RegisterScreenState();
}

class _RegisterScreenState extends State<RegisterScreen> {
  final fullName = TextEditingController();
  final email = TextEditingController();
  final password = TextEditingController();
  final confirmPassword = TextEditingController();

  void register() async {
    if (password.text != confirmPassword.text) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Password tidak sama')),
      );
      return;
    }

    await DatabaseHelper.instance.registerUser({
      'fullname': fullName.text,
      'email': email.text,
      'password': password.text,
    });

    Navigator.pop(context);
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
        // ⚠️ padding atas JANGAN 0
        padding: const EdgeInsets.fromLTRB(24, 20, 24, 24),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // ✅ HEADING (Playfair Display)
            const Text(
              'Create your account',
              style: TextStyle(
                fontFamily: 'PlayfairDisplay',
                fontSize: 22,
                fontWeight: FontWeight.bold,
              ),
            ),

            const SizedBox(height: 20),

            // ✅ INPUT (SplineSans via theme)
            TextField(
              controller: fullName,
              decoration: const InputDecoration(
                hintText: 'Full Name',
              ),
            ),

            const SizedBox(height: 16),

            TextField(
              controller: email,
              decoration: const InputDecoration(
                hintText: 'Email',
              ),
            ),

            const SizedBox(height: 16),

            TextField(
              controller: password,
              obscureText: true,
              decoration: const InputDecoration(
                hintText: 'Password',
              ),
            ),

            const SizedBox(height: 16),

            TextField(
              controller: confirmPassword,
              obscureText: true,
              decoration: const InputDecoration(
                hintText: 'Confirm Password',
              ),
            ),

            const SizedBox(height: 24),

            // ✅ BUTTON (SplineSans Bold via theme)
            ElevatedButton(
              onPressed: register,
              child: const Text('Register'),
            ),

            const SizedBox(height: 14),

            Center(
              child: Text(
                'Already have an account? Sign in',
                style: const TextStyle(
                  color: Color(0xFF4F8A9D),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
