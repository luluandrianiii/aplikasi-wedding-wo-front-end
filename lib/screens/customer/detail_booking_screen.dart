import 'package:flutter/material.dart';
import 'package:intl/intl.dart';
import 'package:url_launcher/url_launcher.dart';
import '../../core/theme.dart';
import '../../models/booking_model.dart';


class DetailBookingScreen extends StatelessWidget {
  final BookingModel booking;

  const DetailBookingScreen({super.key, required this.booking});

  Future<void> _openMap(double lat, double lng) async {
    // Menggunakan format URL standar Google Maps Search
    final Uri url = Uri.parse('https://www.google.com/maps/search/?api=1&query=$lat,$lng');
    if (!await launchUrl(url, mode: LaunchMode.externalApplication)) {
      debugPrint('Tidak dapat membuka peta');
    }
  }

  Color _getStatusColor(String status) {
    switch (status.toLowerCase()) {
      case 'confirmed':
        return Colors.green;
      case 'cancelled':
        return Colors.red;
      default:
        return Colors.orange;
    }
  }

  @override
  Widget build(BuildContext context) {
    final package = booking.package;
    final statusColor = _getStatusColor(booking.status);

    return Scaffold(
      backgroundColor: AppTheme.white,
      appBar: AppBar(
        title: const Text('Detail Pesanan'),
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(24.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // STATUS BOOKING
            Container(
              padding: const EdgeInsets.all(16),
              decoration: BoxDecoration(
                color: statusColor.withOpacity(0.1),
                borderRadius: BorderRadius.circular(12),
                border: Border.all(color: statusColor.withOpacity(0.5)),
              ),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      const Text('ID Pesanan', style: TextStyle(color: AppTheme.textGrey, fontSize: 12)),
                      Text(booking.id, style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 16)),
                    ],
                  ),
                  Container(
                    padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
                    decoration: BoxDecoration(
                      color: statusColor,
                      borderRadius: BorderRadius.circular(20),
                    ),
                    child: Text(
                      booking.status.toUpperCase(),
                      style: const TextStyle(color: Colors.white, fontWeight: FontWeight.bold, fontSize: 12),
                    ),
                  ),
                ],
              ),
            ),
            const SizedBox(height: 24),

            // INFO PAKET
            if (package != null) ...[
              const Text('Paket Pilihan', style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold, color: AppTheme.textDark)),
              const SizedBox(height: 12),
              Row(
                children: [
                  ClipRRect(
                    borderRadius: BorderRadius.circular(12),
                    child: Image.network(
                      package.urlGambar,
                      width: 80,
                      height: 80,
                      fit: BoxFit.cover,
                      errorBuilder: (c, e, s) => Container(width: 80, height: 80, color: AppTheme.pinkLightest, child: const Icon(Icons.image_not_supported, color: AppTheme.pinkMedium)),
                    ),
                  ),
                  const SizedBox(width: 16),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(package.namaPaket, style: const TextStyle(fontSize: 16, fontWeight: FontWeight.bold)),
                        const SizedBox(height: 4),
                        Text('Rp ${package.harga.toStringAsFixed(0)}', style: const TextStyle(color: AppTheme.pinkDark, fontWeight: FontWeight.bold, fontSize: 16)),
                      ],
                    ),
                  ),
                ],
              ),
              const Divider(height: 40),
            ],

            // DETAIL ACARA
            const Text('Detail Acara', style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold, color: AppTheme.textDark)),
            const SizedBox(height: 16),
            _buildDetailRow(Icons.calendar_month, 'Tanggal Acara', DateFormat('EEEE, dd MMMM yyyy').format(DateTime.parse(booking.tanggalAcara))),
            const SizedBox(height: 12),
            _buildDetailRow(Icons.category, 'Kategori & Tema', '${booking.kategori} - ${booking.tema}'),
            const SizedBox(height: 12),
            _buildDetailRow(Icons.people, 'Jumlah Tamu', '${booking.jumlahTamu} Orang'),
            const SizedBox(height: 12),
            _buildDetailRow(Icons.note_alt, 'Catatan', booking.catatan.isEmpty ? '-' : booking.catatan),
            
            const Divider(height: 40),

            // DETAIL LOKASI & MAPS
            if (package != null) ...[
              const Text('Lokasi Venue', style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold, color: AppTheme.textDark)),
              const SizedBox(height: 16),
              Row(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Container(
                    padding: const EdgeInsets.all(10),
                    decoration: BoxDecoration(color: AppTheme.pinkLightest, borderRadius: BorderRadius.circular(8)),
                    child: const Icon(Icons.map, color: AppTheme.pinkDark, size: 24),
                  ),
                  const SizedBox(width: 16),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(package.venue, style: const TextStyle(fontSize: 16, fontWeight: FontWeight.bold)),
                        const SizedBox(height: 4),
                        Text(package.alamat, style: const TextStyle(fontSize: 14, color: AppTheme.textGrey, height: 1.4)),
                        const SizedBox(height: 16),
                        SizedBox(
                          width: double.infinity,
                          child: OutlinedButton.icon(
                            onPressed: () => _openMap(package.latitude, package.longitude),
                            icon: const Icon(Icons.directions, color: AppTheme.pinkDark),
                            label: const Text('Lihat Lokasi di Peta', style: TextStyle(color: AppTheme.pinkDark)),
                            style: OutlinedButton.styleFrom(
                              side: const BorderSide(color: AppTheme.pinkDark),
                              shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(8)),
                              padding: const EdgeInsets.symmetric(vertical: 12),
                            ),
                          ),
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            ],
            const SizedBox(height: 40),
          ],
        ),
      ),
    );
  }

  Widget _buildDetailRow(IconData icon, String title, String value) {
    return Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Icon(icon, size: 20, color: AppTheme.textGrey),
        const SizedBox(width: 12),
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(title, style: const TextStyle(fontSize: 12, color: AppTheme.textGrey)),
              const SizedBox(height: 2),
              Text(value, style: const TextStyle(fontSize: 14, fontWeight: FontWeight.w500, color: AppTheme.textDark)),
            ],
          ),
        ),
      ],
    );
  }
}