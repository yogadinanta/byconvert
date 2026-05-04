import 'package:flutter/material.dart';
import 'tambahRekening.dart';
import 'dart:convert';
import 'package:shared_preferences/shared_preferences.dart';

class DBankDanEwalletPage extends StatefulWidget {
  const DBankDanEwalletPage({super.key});

  @override
  State<DBankDanEwalletPage> createState() => _DBankDanEwalletPageState();
}

class _DBankDanEwalletPageState extends State<DBankDanEwalletPage> {
  List<dynamic> _listRekening = [];
  bool _isLoading = true;

  @override
  void initState() {
    super.initState();
    _loadData();
  }

  // 🔥 Fungsi load data dengan proteksi agar tidak loading selamanya
  Future<void> _loadData() async {
    try {
      setState(() => _isLoading = true);
      
      final SharedPreferences prefs = await SharedPreferences.getInstance();
      final String? dataString = prefs.getString('daftar_rekening');

      if (dataString != null) {
        setState(() {
          _listRekening = jsonDecode(dataString);
        });
      }
    } catch (e) {
      debugPrint("Error load data: $e");
    } finally {
      // Apapun yang terjadi (error atau berhasil), loading harus berhenti
      if (mounted) {
        setState(() => _isLoading = false);
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        backgroundColor: const Color(0xFFFF8C42),
        elevation: 0,
        leading: IconButton(
          icon: const Icon(Icons.arrow_back_ios_new, color: Colors.white, size: 20),
          onPressed: () => Navigator.pop(context),
        ),
        title: const Text(
          "Daftar Bank dan E-Wallet",
          style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold, fontSize: 18),
        ),
        centerTitle: true,
      ),
      body: Column(
        children: [
          _buildInfoBanner(),
          Expanded(
            child: _isLoading
                ? const Center(child: CircularProgressIndicator(color: Color(0xFFFF8C42)))
                : _listRekening.isEmpty
                    ? _buildEmptyState()
                    : _buildListView(),
          ),
        ],
      ),
    );
  }

  Widget _buildInfoBanner() {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(16),
      color: const Color(0xFFFFF5F0),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Icon(Icons.campaign_outlined, color: Color(0xFFFF8C42), size: 24),
          const SizedBox(width: 12),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  "Kamu masih bisa simpan maks ${5 - _listRekening.length} akun",
                  style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 13),
                ),
                const SizedBox(height: 4),
                const Text(
                  "Gunakan akun bank dan e-wallet untuk bertransaksi di Viapulsa",
                  style: TextStyle(color: Colors.black54, fontSize: 12),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildListView() {
    return Column(
      children: [
        Expanded(
          child: ListView.builder(
            padding: const EdgeInsets.all(16),
            itemCount: _listRekening.length,
            itemBuilder: (context, index) {
              final item = _listRekening[index];
              return Card(
                elevation: 0,
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(12),
                  side: BorderSide(color: Colors.grey.shade200),
                ),
                margin: const EdgeInsets.only(bottom: 12),
                child: ListTile(
                  leading: CircleAvatar(
                    backgroundColor: const Color(0xFFFF8C42).withValues(alpha: 0.1),
                    child: const Icon(Icons.account_balance_wallet, color: Color(0xFFFF8C42)),
                  ),
                  title: Text(item['bank'] ?? "-", style: const TextStyle(fontWeight: FontWeight.bold)),
                  subtitle: Text("${item['nama']} • ${item['nomor']}"),
                  trailing: item['isMain'] == true 
                    ? const Icon(Icons.check_circle, color: Colors.green) 
                    : null,
                ),
              );
            },
          ),
        ),
        _buildAddButton(),
        const SizedBox(height: 24),
      ],
    );
  }

  Widget _buildEmptyState() {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 40),
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          _buildSearchIllustration(),
          const SizedBox(height: 30),
          const Text(
            "Data tidak ditemukan",
            style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold, color: Colors.black87),
          ),
          const SizedBox(height: 10),
          const Text(
            "Klik action dibawah ini untuk menambahkan data rekening",
            textAlign: TextAlign.center,
            style: TextStyle(fontSize: 14, color: Colors.black54, height: 1.5),
          ),
          const SizedBox(height: 40),
          _buildAddButton(),
        ],
      ),
    );
  }

  Widget _buildAddButton() {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 16),
      child: SizedBox(
        width: double.infinity,
        height: 50,
        child: ElevatedButton(
          onPressed: () async {
            final result = await Navigator.push(
              context,
              MaterialPageRoute(builder: (context) => const TambahBankPage()),
            );
            // 🔥 Refresh data jika kembali dari halaman tambah dengan sukses
            if (result == true) _loadData();
          },
          style: ElevatedButton.styleFrom(
            backgroundColor: const Color(0xFFFF8C42),
            shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(25)),
            elevation: 0,
          ),
          child: const Text(
            "Tambah Rekening",
            style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold, color: Colors.white),
          ),
        ),
      ),
    );
  }

  Widget _buildSearchIllustration() {
    return Container(
      height: 180,
      width: 180,
      decoration: BoxDecoration(color: Colors.grey[50], shape: BoxShape.circle),
      child: Center(
        child: Stack(
          alignment: Alignment.center,
          children: [
            Icon(Icons.search, size: 100, color: const Color(0xFFFF8C42).withValues(alpha: 0.8)),
            Positioned(right: 20, top: 40, child: Icon(Icons.circle, size: 10, color: Colors.orange[200])),
            Positioned(left: 30, bottom: 40, child: Icon(Icons.remove, size: 20, color: Colors.orange[200])),
          ],
        ),
      ),
    );
  }
}