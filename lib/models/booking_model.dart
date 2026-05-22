import 'package_model.dart';

class BookingModel {
  final String id;
  final String kategori;
  final String tema;
  final int jumlahTamu;
  final String catatan;
  final String tanggalAcara;
  final String status;
  final PackageModel? package;

  BookingModel({
    required this.id,
    required this.kategori,
    required this.tema,
    required this.jumlahTamu,
    required this.catatan,
    required this.tanggalAcara,
    required this.status,
    this.package,
  });

  factory BookingModel.fromJson(Map<String, dynamic> json) {
    return BookingModel(
      id: json['id'].toString(),
      kategori: json['kategori'].toString(),
      tema: json['tema'].toString(),
      jumlahTamu: int.tryParse(json['jumlah_tamu'].toString()) ?? 0,
      catatan: json['catatan']?.toString() ?? '',
      tanggalAcara: json['tanggal_acara'].toString(),
      status: json['status'].toString(),
      package: json['package'] != null ? PackageModel.fromJson(json['package']) : null,
    );
  }
}