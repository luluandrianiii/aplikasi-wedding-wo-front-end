import 'package:flutter/material.dart';
import 'package:url_launcher/url_launcher.dart';
import '../../models/package_model.dart';
import '../../core/theme.dart';
import 'booking_form.dart';

class DetailVenueScreen extends StatelessWidget {
  final PackageModel package;

  const DetailVenueScreen({super.key, required this.package});

  Future<void> _openMap() async {
    final Uri url = Uri.parse('https://www.google.com/maps/search/?api=1&query=${package.latitude},${package.longitude}');
    if (!await launchUrl(url, mode: LaunchMode.externalApplication)) {
      debugPrint('Tidak dapat membuka peta');
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppTheme.white,
      body: CustomScrollView(
        slivers: [
          SliverAppBar(
            expandedHeight: 300.0,
            pinned: true,
            backgroundColor: AppTheme.white,
            iconTheme: const IconThemeData(color: AppTheme.pinkDark),
            elevation: 0,
            flexibleSpace: FlexibleSpaceBar(
              background: Image.network(
                package.urlGambar,
                fit: BoxFit.cover,
                errorBuilder: (context, error, stackTrace) {
                  return Container(
                    color: AppTheme.pinkLightest,
                    child: const Icon(Icons.image_not_supported, size: 50, color: AppTheme.pinkMedium),
                  );
                },
              ),
            ),
          ),
          SliverToBoxAdapter(
            child: Padding(
              padding: const EdgeInsets.all(24.0),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    package.namaPaket,
                    style: const TextStyle(fontSize: 26, fontWeight: FontWeight.bold, color: AppTheme.textDark),
                  ),
                  const SizedBox(height: 8),
                  Row(
                    children: [
                      const Icon(Icons.location_on, color: AppTheme.pinkDark, size: 20),
                      const SizedBox(width: 8),
                      Expanded(
                        child: Text(
                          package.venue,
                          style: const TextStyle(fontSize: 16, color: AppTheme.textGrey, fontWeight: FontWeight.w500),
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 24),
                  Container(
                    padding: const EdgeInsets.all(16),
                    decoration: BoxDecoration(
                      color: AppTheme.pinkLightest.withOpacity(0.5),
                      borderRadius: BorderRadius.circular(12),
                    ),
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        const Text(
                          'Harga Paket',
                          style: TextStyle(fontSize: 16, color: AppTheme.textGrey),
                        ),
                        Text(
                          'Rp ${package.harga.toStringAsFixed(0)}',
                          style: const TextStyle(fontSize: 22, fontWeight: FontWeight.bold, color: AppTheme.pinkDark),
                        ),
                      ],
                    ),
                  ),
                  const SizedBox(height: 32),
                  const Text(
                    'Informasi Utama',
                    style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold, color: AppTheme.textDark),
                  ),
                  const SizedBox(height: 16),
                  Row(
                    children: [
                      Container(
                        padding: const EdgeInsets.all(10),
                        decoration: BoxDecoration(
                          color: AppTheme.pinkLightest,
                          borderRadius: BorderRadius.circular(8),
                        ),
                        child: const Icon(Icons.people, color: AppTheme.pinkDark, size: 24),
                      ),
                      const SizedBox(width: 16),
                      Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          const Text('Kapasitas', style: TextStyle(color: AppTheme.textGrey, fontSize: 14)),
                          Text('${package.kapasitas} Orang', style: const TextStyle(fontSize: 16, fontWeight: FontWeight.w600)),
                        ],
                      ),
                    ],
                  ),
                  const SizedBox(height: 20),
                  Row(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Container(
                        padding: const EdgeInsets.all(10),
                        decoration: BoxDecoration(
                          color: AppTheme.pinkLightest,
                          borderRadius: BorderRadius.circular(8),
                        ),
                        child: const Icon(Icons.map, color: AppTheme.pinkDark, size: 24),
                      ),
                      const SizedBox(width: 16),
                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            const Text('Alamat Lengkap', style: TextStyle(color: AppTheme.textGrey, fontSize: 14)),
                            Text(package.alamat, style: const TextStyle(fontSize: 16, height: 1.4)),
                            const SizedBox(height: 12),
                            OutlinedButton.icon(
                              onPressed: _openMap,
                              icon: const Icon(Icons.directions, color: AppTheme.pinkDark, size: 18),
                              label: const Text('Lihat di Peta', style: TextStyle(color: AppTheme.pinkDark)),
                              style: OutlinedButton.styleFrom(
                                side: const BorderSide(color: AppTheme.pinkDark),
                                shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(8)),
                                padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 10),
                              ),
                            ),
                          ],
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 32),
                  const Text(
                    'Fasilitas',
                    style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold, color: AppTheme.textDark),
                  ),
                  const SizedBox(height: 12),
                  Text(
                    package.fasilitas,
                    style: const TextStyle(fontSize: 16, height: 1.6, color: AppTheme.textDark),
                  ),
                  const SizedBox(height: 32),
                  const Text(
                    'Deskripsi',
                    style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold, color: AppTheme.textDark),
                  ),
                  const SizedBox(height: 12),
                  Text(
                    package.deskripsi,
                    style: const TextStyle(fontSize: 16, height: 1.6, color: AppTheme.textDark),
                  ),
                  const SizedBox(height: 100), 
                ],
              ),
            ),
          ),
        ],
      ),
      bottomSheet: Container(
        padding: const EdgeInsets.all(20),
        decoration: BoxDecoration(
          color: AppTheme.white,
          boxShadow: [
            BoxShadow(
              color: Colors.black.withOpacity(0.05),
              blurRadius: 10,
              offset: const Offset(0, -5),
            ),
          ],
        ),
        child: SizedBox(
          width: double.infinity,
          height: 50,
          child: ElevatedButton(
            onPressed: () {
              Navigator.push(
                context,
                MaterialPageRoute(
                  builder: (context) => BookingFormScreen(package: package),
                ),
              );
            },
            style: ElevatedButton.styleFrom(
              shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
            ),
            child: const Text('Pesan Sekarang', style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
          ),
        ),
      ),
    );
  }
}