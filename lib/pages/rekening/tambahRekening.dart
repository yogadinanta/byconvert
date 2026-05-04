import 'package:flutter/material.dart';
import 'dart:convert';
import 'package:shared_preferences/shared_preferences.dart';

class TambahBankPage extends StatefulWidget {
  const TambahBankPage({super.key});

  @override
  State<TambahBankPage> createState() => _TambahBankPageState();
}

class _TambahBankPageState extends State<TambahBankPage> {
  bool isMainAccount = false;
  String? selectedBank;
  final TextEditingController _nomorController = TextEditingController();
  final TextEditingController _namaController = TextEditingController();

  final List<String> bankList = ['BCA', 'BNI', 'BRI', 'Mandiri', 'Dana', 'OVO'];

  bool get _isFormValid {
    return selectedBank != null && 
           _nomorController.text.isNotEmpty && 
           _namaController.text.isNotEmpty;
  }

  Future<void> _simpanKeLokal() async {
    try {
      final SharedPreferences prefs = await SharedPreferences.getInstance();
      String? existingData = prefs.getString('daftar_rekening');
      List<dynamic> rekeningList = existingData != null ? jsonDecode(existingData) : [];

      rekeningList.add({
        'bank': selectedBank,
        'nomor': _nomorController.text,
        'nama': _namaController.text,
        'isMain': isMainAccount,
      });

      await prefs.setString('daftar_rekening', jsonEncode(rekeningList));
      if (mounted) Navigator.pop(context, true); // Kirim 'true' agar halaman list refresh
    } catch (e) {
      debugPrint("Gagal menyimpan: $e");
    }
  }

  @override
  void dispose() {
    _nomorController.dispose();
    _namaController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        backgroundColor: const Color(0xFFFF8C42),
        elevation: 0,
        leading: IconButton(
          icon: const Icon(Icons.arrow_back, color: Colors.white),
          onPressed: () => Navigator.pop(context),
        ),
        title: const Text(
          "Tambah Bank",
          style: TextStyle(color: Colors.white, fontSize: 20, fontWeight: FontWeight.bold),
        ),
      ),
      body: Column(
        children: [
          Expanded(
            child: SingleChildScrollView(
              padding: const EdgeInsets.all(24.0),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const Text("Nama Bank *", style: TextStyle(fontWeight: FontWeight.bold)),
                  const SizedBox(height: 8),
                  DropdownButtonFormField<String>(
                    decoration: _inputDecoration("Pilih"),
                    value: selectedBank,
                    items: bankList.map((e) => DropdownMenuItem(value: e, child: Text(e))).toList(),
                    onChanged: (val) => setState(() => selectedBank = val),
                  ),
                  const SizedBox(height: 20),
                  const Text("Nomor Rekening *", style: TextStyle(fontWeight: FontWeight.bold)),
                  const SizedBox(height: 8),
                  TextField(
                    controller: _nomorController,
                    keyboardType: TextInputType.number,
                    onChanged: (_) => setState(() {}),
                    decoration: _inputDecoration("Tulis Nomor Rekening", isValid: _nomorController.text.isNotEmpty),
                  ),
                  const SizedBox(height: 20),
                  const Text("Pemilik Rekening *", style: TextStyle(fontWeight: FontWeight.bold)),
                  const SizedBox(height: 8),
                  TextField(
                    controller: _namaController,
                    onChanged: (_) => setState(() {}),
                    decoration: _inputDecoration("Nama Pemilik Rekening", isValid: _namaController.text.isNotEmpty),
                  ),
                  const SizedBox(height: 25),
                  _buildSwitch(),
                ],
              ),
            ),
          ),
          Padding(
            padding: const EdgeInsets.all(24.0),
            child: SizedBox(
              width: double.infinity,
              height: 50,
              child: ElevatedButton(
                onPressed: _isFormValid ? _simpanKeLokal : null,
                style: ElevatedButton.styleFrom(
                  backgroundColor: _isFormValid ? const Color(0xFFFF8C42) : const Color(0xFFF0F0F0),
                  foregroundColor: _isFormValid ? Colors.white : Colors.grey,
                  shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
                ),
                child: const Text("Konfirmasi", style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold)),
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildSwitch() {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
      decoration: BoxDecoration(color: const Color(0xFFFFF8F4), borderRadius: BorderRadius.circular(30)),
      child: Row(
        children: [
          Switch(
            value: isMainAccount,
            activeColor: const Color(0xFFFF8C42),
            onChanged: (v) => setState(() => isMainAccount = v),
          ),
          const SizedBox(width: 10),
          const Text("Atur sebagai rekening utama", style: TextStyle(fontSize: 14, fontWeight: FontWeight.w500)),
        ],
      ),
    );
  }

  InputDecoration _inputDecoration(String hint, {bool isValid = false}) {
    return InputDecoration(
      hintText: hint,
      suffixIcon: Icon(isValid ? Icons.check_circle : Icons.error_outline, 
                       color: isValid ? Colors.green : Colors.redAccent, size: 20),
      filled: true,
      fillColor: Colors.white,
      contentPadding: const EdgeInsets.symmetric(horizontal: 20, vertical: 15),
      enabledBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(12),
        borderSide: BorderSide(color: isValid ? Colors.green : Colors.black26),
      ),
      focusedBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(12),
        borderSide: const BorderSide(color: Color(0xFFFF8C42), width: 2),
      ),
    );
  }
}