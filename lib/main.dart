import 'package:flutter/material.dart';
import 'core/theme.dart';
import 'screens/auth/login_screen.dart';

void main() {
  runApp(const EverStoryApp());
}

class EverStoryApp extends StatelessWidget {
  const EverStoryApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Ever Story',
      debugShowCheckedModeBanner: false,
      theme: AppTheme.lightTheme,
      home: const LoginScreen(),
    );
  }
}

// Halaman sementara untuk ngetes Logo dan Warna
class TestScreen extends StatelessWidget {
  const TestScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            // Memanggil gambar logo dari folder assets
            Image.asset(
              'assets/images/logo-everstory.png',
              width: 250, // Ukuran logo
            ),
            const SizedBox(height: 20),
            const Text(
              'Selamat Datang di Ever Story!',
              style: TextStyle(
                fontSize: 20,
                fontWeight: FontWeight.bold,
                color: AppTheme.textDark,
              ),
            ),
            const SizedBox(height: 30),
            ElevatedButton(
              onPressed: () {},
              child: const Padding(
                padding: EdgeInsets.symmetric(horizontal: 40),
                child: Text('Mulai Sekarang'),
              ),
            ),
          ],
        ),
      ),
    );
  }
}