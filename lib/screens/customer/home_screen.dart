import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:carousel_slider/carousel_slider.dart';
import 'package:url_launcher/url_launcher.dart';
import 'package:http/http.dart' as http;
import 'dart:convert';
import '../../core/theme.dart';
import '../../core/constants.dart';
import '../../models/package_model.dart';
import 'detail_venue.dart';
import 'my_bookings_screen.dart';
import 'profile_screen.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  String userName = "User";
  int _selectedIndex = 0;
  late Future<List<PackageModel>> _futurePackages;

  final List<String> promoImages = [
    'https://images.unsplash.com/photo-1519225421980-715cb0215aed?q=80&w=600&auto=format&fit=crop',
    'https://images.unsplash.com/photo-1511285560929-80b456fea0bc?q=80&w=600&auto=format&fit=crop',
  ];

  @override
  void initState() {
    super.initState();
    _loadUserData();
    _futurePackages = fetchVenues();
  }

  Future<void> _loadUserData() async {
    SharedPreferences prefs = await SharedPreferences.getInstance();
    setState(() => userName = prefs.getString('user_name') ?? "User");
  }

  Future<List<PackageModel>> fetchVenues() async {
    try {
      final response = await http.get(
        Uri.parse('${AppConstants.baseUrl}/packages'),
        headers: {'Accept': 'application/json'},
      );
      if (response.statusCode == 200) {
        final decoded = jsonDecode(response.body);
        List data = decoded is List ? decoded : (decoded['data'] ?? []);
        return data.map((json) => PackageModel.fromJson(json)).toList();
      }
      throw Exception('Server Error ${response.statusCode}');
    } catch (e) {
      debugPrint('Fetch Error: $e');
      throw Exception('Gagal terhubung ke server');
    }
  }


  Widget _buildHome() {
    return RefreshIndicator(
      onRefresh: () async => setState(() => _futurePackages = fetchVenues()),
      child: SingleChildScrollView(
        padding: const EdgeInsets.symmetric(horizontal: 20),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const SizedBox(height: 10),
            TextField(
              decoration: InputDecoration(
                hintText: 'Cari Venue di Yogyakarta...',
                prefixIcon: const Icon(Icons.search_rounded, color: AppTheme.pinkDark),
              ),
            ),
            const SizedBox(height: 25),
            Text('Halo, $userName!', style: const TextStyle(fontSize: 24, fontWeight: FontWeight.bold)),
            const Text('Temukan tempat impianmu di Yogyakarta', style: TextStyle(color: AppTheme.textGrey)),
            const SizedBox(height: 20),
            CarouselSlider(
              options: CarouselOptions(height: 160, autoPlay: true, viewportFraction: 1.0, enlargeCenterPage: false),
              items: promoImages.map((url) => ClipRRect(
                borderRadius: BorderRadius.circular(12),
                child: Image.network(url, fit: BoxFit.cover, width: double.infinity),
              )).toList(),
            ),
            const SizedBox(height: 30),
            const Text('Venue di DI Yogyakarta', style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
            const SizedBox(height: 15),
            FutureBuilder<List<PackageModel>>(
              future: _futurePackages,
              builder: (context, snapshot) {
                if (snapshot.connectionState == ConnectionState.waiting) return const Center(child: CircularProgressIndicator());
                if (snapshot.hasError) return Center(child: Text(snapshot.error.toString()));
                final items = snapshot.data ?? [];
                return GridView.builder(
                  shrinkWrap: true,
                  physics: const NeverScrollableScrollPhysics(),
                  gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                    crossAxisCount: 2, crossAxisSpacing: 15, mainAxisSpacing: 15, childAspectRatio: 0.8
                  ),
                  itemCount: items.length,
                  itemBuilder: (context, index) {
                    final item = items[index];
                    return InkWell(
                      onTap: () => Navigator.push(context, MaterialPageRoute(builder: (context) => DetailVenueScreen(package: item))),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Expanded(
                            child: ClipRRect(
                              borderRadius: BorderRadius.circular(8),
                              child: Image.network(item.urlGambar, fit: BoxFit.cover, width: double.infinity,
                                errorBuilder: (c, e, s) => Container(color: AppTheme.pinkLightest, child: const Icon(Icons.broken_image, color: AppTheme.pinkMedium))),
                            ),
                          ),
                          const SizedBox(height: 8),
                          Text(item.namaPaket, style: const TextStyle(fontWeight: FontWeight.bold), maxLines: 1, overflow: TextOverflow.ellipsis),
                          Text(item.venue, style: const TextStyle(color: AppTheme.textGrey, fontSize: 12), maxLines: 1),
                          const SizedBox(height: 4),
                          Text('Rp ${item.harga.toStringAsFixed(0)}', style: const TextStyle(color: AppTheme.pinkDark, fontWeight: FontWeight.bold, fontSize: 14)),
                        ],
                      ),
                    );
                  },
                );
              },
            ),
            const SizedBox(height: 100),
          ],
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final List<Widget> pages = [
      _buildHome(),               // Index 0
      const MyBookingsScreen(),   // Index 1
      const ProfileScreen(),      // Index 2
    ];

    final List<String> appbarTitles = [
      'Ever Story',
      'Pesanan Saya',
      'Profil Saya'
    ];

    return Scaffold(
      appBar: AppBar(
        title: Text(appbarTitles[_selectedIndex]),
      ),
      body: pages[_selectedIndex], 
      
      floatingActionButton: _selectedIndex == 0 
          ? FloatingActionButton.extended(
              onPressed: () => launchUrl(Uri.parse('https://wa.me/${AppConstants.whatsappNumber}')),
              backgroundColor: Colors.green[600],
              icon: const Icon(Icons.chat_bubble_outline, color: Colors.white),
              label: const Text('Konsultasi', style: TextStyle(color: Colors.white)),
              shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(8)),
            )
          : null,
          

      bottomNavigationBar: BottomNavigationBar(
        currentIndex: _selectedIndex,
        onTap: (index) {
          setState(() {
            _selectedIndex = index;
          });
        },
        selectedItemColor: AppTheme.pinkDark,
        type: BottomNavigationBarType.fixed,
        items: const [
          BottomNavigationBarItem(icon: Icon(Icons.home_outlined), activeIcon: Icon(Icons.home), label: 'Beranda'),
          BottomNavigationBarItem(icon: Icon(Icons.receipt_long_outlined), activeIcon: Icon(Icons.receipt_long), label: 'Pesanan'),
          BottomNavigationBarItem(icon: Icon(Icons.person_outline), activeIcon: Icon(Icons.person), label: 'Profil'),
        ],
      ),
    );
  }
}