import 'package:flutter/material.dart';
import 'package:http/http.dart' as http;
import 'package:shared_preferences/shared_preferences.dart';
import 'dart:convert';
import '../../core/theme.dart';
import '../../core/constants.dart';
import '../auth/login_screen.dart';
import 'edit_profile_screen.dart';

class ProfileScreen extends StatefulWidget {
  const ProfileScreen({super.key});

  @override
  State<ProfileScreen> createState() => _ProfileScreenState();
}

class _ProfileScreenState extends State<ProfileScreen> {
  String userName = "Memuat...";
  String userPhone = "Memuat...";
  String userEmail = "Memuat..."; // Variabel tambahan untuk email
  bool _isLoading = true;

  @override
  void initState() {
    super.initState();
    _fetchProfileData();
  }

  // Menembak fungsi 'show' di ProfileController
  Future<void> _fetchProfileData() async {
    try {
      SharedPreferences prefs = await SharedPreferences.getInstance();
      String? token = prefs.getString('access_token');

      final response = await http.get(
        Uri.parse('${AppConstants.baseUrl}/profile'),
        headers: {
          'Accept': 'application/json',
          'Authorization': 'Bearer $token',
        },
      );

      if (response.statusCode == 200) {
        final data = jsonDecode(response.body)['data'];
        setState(() {
          userName = data['nama'] ?? "Customer";
          userEmail = data['email'] ?? "Belum ada email"; // Ambil email dari database
          userPhone = data['nomor_telepon'] ?? "Belum ada nomor";
          _isLoading = false;
        });
        
        // Update data di penyimpanan lokal juga agar sinkron
        await prefs.setString('user_name', userName);
        await prefs.setString('user_email', userEmail);
      }
    } catch (e) {
      setState(() => _isLoading = false);
      debugPrint('Gagal mengambil profil: $e');
    }
  }

  Future<void> _logout() async {
    SharedPreferences prefs = await SharedPreferences.getInstance();
    await prefs.clear();
    if (!mounted) return;
    Navigator.pushAndRemoveUntil(
      context,
      MaterialPageRoute(builder: (context) => const LoginScreen()),
      (route) => false,
    );
  }

  @override
  Widget build(BuildContext context) {
    if (_isLoading) {
      return const Center(child: CircularProgressIndicator(color: AppTheme.pinkDark));
    }

    return SingleChildScrollView(
      padding: const EdgeInsets.all(24.0),
      child: Column(
        children: [
          const SizedBox(height: 20),
          const CircleAvatar(
            radius: 50,
            backgroundColor: AppTheme.pinkLight,
            child: Icon(Icons.person, size: 50, color: AppTheme.pinkDark),
          ),
          const SizedBox(height: 16),
          Text(userName, style: const TextStyle(fontSize: 22, fontWeight: FontWeight.bold, color: AppTheme.textDark)),
          const SizedBox(height: 4),
          Text(userEmail, style: const TextStyle(fontSize: 16, color: AppTheme.textGrey)),
          const SizedBox(height: 4),
          Text(userPhone, style: const TextStyle(fontSize: 14, color: AppTheme.textGrey)),
          const SizedBox(height: 32),

          ListTile(
            onTap: () async {
              final result = await Navigator.push(
                context,
                MaterialPageRoute(
                  builder: (context) => EditProfileScreen(
                    currentNama: userName, 
                    currentTelepon: userPhone,
                    currentEmail: userEmail, // Kirim email ke form edit
                  ),
                ),
              );
              // Jika edit sukses, ambil data terbaru dari server
              if (result == true) {
                setState(() => _isLoading = true);
                _fetchProfileData();
              }
            },
            leading: Container(
              padding: const EdgeInsets.all(8),
              decoration: BoxDecoration(color: AppTheme.pinkLightest, borderRadius: BorderRadius.circular(8)),
              child: const Icon(Icons.edit, color: AppTheme.pinkDark),
            ),
            title: const Text('Edit Profil', style: TextStyle(fontWeight: FontWeight.w600)),
            trailing: const Icon(Icons.chevron_right),
          ),
          const Divider(height: 30),

          ListTile(
            onTap: _logout,
            leading: Container(
              padding: const EdgeInsets.all(8),
              decoration: BoxDecoration(color: Colors.red.withOpacity(0.1), borderRadius: BorderRadius.circular(8)),
              child: const Icon(Icons.logout, color: Colors.red),
            ),
            title: const Text('Keluar Aplikasi', style: TextStyle(fontWeight: FontWeight.w600, color: Colors.red)),
            trailing: const Icon(Icons.chevron_right),
          ),
        ],
      ),
    );
  }
}