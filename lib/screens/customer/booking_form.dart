import 'package:flutter/material.dart';
import 'package:http/http.dart' as http;
import 'package:shared_preferences/shared_preferences.dart';
import 'dart:convert';
import 'package:intl/intl.dart';
import '../../core/theme.dart';
import '../../core/constants.dart';
import '../../models/package_model.dart';

class BookingFormScreen extends StatefulWidget {
  final PackageModel package;
  const BookingFormScreen({super.key, required this.package});

  @override
  State<BookingFormScreen> createState() => _BookingFormScreenState();
}

class _BookingFormScreenState extends State<BookingFormScreen> {
  final _formKey = GlobalKey<FormState>();
  final _tamuController = TextEditingController();
  final _catatanController = TextEditingController();
  String? _kategori;
  String? _tema;
  DateTime? _tanggal;
  bool _loading = false;

  Future<void> _submit() async {
    if (!_formKey.currentState!.validate() || _kategori == null || _tema == null || _tanggal == null) return;
    setState(() => _loading = true);
    try {
      final prefs = await SharedPreferences.getInstance();
      final response = await http.post(
        Uri.parse('${AppConstants.baseUrl}/bookings'),
        headers: {'Accept': 'application/json', 'Authorization': 'Bearer ${prefs.getString('access_token')}'},
        body: {
          'package_id': widget.package.id,
          'kategori': _kategori,
          'tema': _tema,
          'tanggal_acara': DateFormat('yyyy-MM-dd').format(_tanggal!),
          'jumlah_tamu': _tamuController.text,
          'catatan': _catatanController.text,
        },
      );
      final res = jsonDecode(response.body);
      if (response.statusCode == 201) {
        Navigator.popUntil(context, (r) => r.isFirst);
        ScaffoldMessenger.of(context).showSnackBar(const SnackBar(content: Text('Booking Berhasil!')));
      } else {
        ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text(res['message'] ?? 'Gagal Booking')));
      }
    } catch (e) {
      debugPrint('SUBMIT ERROR: $e'); 
      ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text('Koneksi Gagal: $e')));
    } finally {
      setState(() => _loading = false);
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Buat Pesanan')),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(20),
        child: Form(
          key: _formKey,
          child: Column(
            children: [
              Container(
                padding: const EdgeInsets.all(12),
                decoration: BoxDecoration(color: AppTheme.pinkLightest, borderRadius: BorderRadius.circular(8)),
                child: Row(children: [
                  ClipRRect(borderRadius: BorderRadius.circular(4), child: Image.network(widget.package.urlGambar, width: 50, height: 50, fit: BoxFit.cover)),
                  const SizedBox(width: 15),
                  Expanded(child: Text(widget.package.namaPaket, style: const TextStyle(fontWeight: FontWeight.bold))),
                ]),
              ),
              const SizedBox(height: 25),
              DropdownButtonFormField(
                decoration: const InputDecoration(labelText: 'Kategori'),
                items: ['Wedding', 'Engagement'].map((e) => DropdownMenuItem(value: e, child: Text(e))).toList(),
                onChanged: (v) => _kategori = v as String,
              ),
              const SizedBox(height: 15),
              DropdownButtonFormField(
                decoration: const InputDecoration(labelText: 'Tema'),
                items: ['Traditional', 'Modern', 'Outdoor', 'Classic'].map((e) => DropdownMenuItem(value: e, child: Text(e))).toList(),
                onChanged: (v) => _tema = v as String,
              ),
              const SizedBox(height: 15),
              InkWell(
                onTap: () async {
                  final d = await showDatePicker(context: context, initialDate: DateTime.now().add(const Duration(days: 30)), firstDate: DateTime.now(), lastDate: DateTime.now().add(const Duration(days: 365)));
                  if (d != null) setState(() => _tanggal = d);
                },
                child: InputDecorator(decoration: const InputDecoration(labelText: 'Tanggal'), child: Text(_tanggal == null ? 'Pilih Tanggal' : DateFormat('dd MMM yyyy').format(_tanggal!))),
              ),
              const SizedBox(height: 15),
              TextFormField(controller: _tamuController, keyboardType: TextInputType.number, decoration: const InputDecoration(labelText: 'Jumlah Tamu')),
              const SizedBox(height: 15),
              TextFormField(controller: _catatanController, maxLines: 2, decoration: const InputDecoration(labelText: 'Catatan')),
              const SizedBox(height: 35),
              SizedBox(width: double.infinity, height: 50, child: ElevatedButton(onPressed: _loading ? null : _submit, child: _loading ? const CircularProgressIndicator(color: Colors.white) : const Text('Konfirmasi Pesanan'))),
            ],
          ),
        ),
      ),
    );
  }
}