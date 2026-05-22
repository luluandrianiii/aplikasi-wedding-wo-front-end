class PackageModel {
  final String id;
  final String namaPaket;
  final String deskripsi;
  final String venue;
  final String alamat;
  final double latitude;
  final double longitude;
  final int kapasitas;
  final double harga;
  final String fasilitas;
  final String urlGambar;

  PackageModel({
    required this.id,
    required this.namaPaket,
    required this.deskripsi,
    required this.venue,
    required this.alamat,
    required this.latitude,
    required this.longitude,
    required this.kapasitas,
    required this.harga,
    required this.fasilitas,
    required this.urlGambar,
  });

  factory PackageModel.fromJson(Map<String, dynamic> json) {
    return PackageModel(
      id: json['id'].toString(),
      namaPaket: json['nama_paket'].toString(),
      deskripsi: json['deskripsi'].toString(),
      venue: json['venue'].toString(),
      alamat: json['alamat'].toString(),
      latitude: double.tryParse(json['latitude'].toString()) ?? 0.0,
      longitude: double.tryParse(json['longitude'].toString()) ?? 0.0,
      kapasitas: int.tryParse(json['kapasitas'].toString()) ?? 0,
      harga: double.tryParse(json['harga'].toString()) ?? 0.0,
      fasilitas: json['fasilitas'].toString(),
      urlGambar: json['url_gambar'].toString(),
    );
  }
}