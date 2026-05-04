import 'package:flutter/material.dart';

class SyaratKetentuanPage extends StatelessWidget {
  const SyaratKetentuanPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        backgroundColor: Colors.white,
        elevation: 0,
        leading: IconButton(
          icon: const Icon(Icons.arrow_back, color: Colors.black),
          onPressed: () => Navigator.pop(context),
        ),
      ),
      body: Column(
        children: [
          Expanded(
            child: SingleChildScrollView(
              padding: const EdgeInsets.symmetric(horizontal: 24),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const Text(
                    "Syarat & Ketentuan",
                    style: TextStyle(
                      fontSize: 28,
                      fontWeight: FontWeight.bold,
                      color: Colors.black,
                    ),
                  ),
                  const SizedBox(height: 16),
                  const Text(
                    "Dengan menggunakan aplikasi ini, Anda dianggap telah membaca, memahami, dan menyetujui seluruh syarat dan ketentuan berikut:",
                    style: TextStyle(fontSize: 14, color: Colors.black87),
                  ),
                  const SizedBox(height: 16),
                  
                  _buildSection("1. Definisi Layanan", 
                    "Aplikasi ini merupakan platform yang menyediakan layanan konversi pulsa dari operator seluler menjadi saldo rekening bank atau dompet digital sesuai ketentuan yang berlaku."),
                  
                  _buildSection("2. Ketentuan Umum", "", points: [
                    "Pengguna wajib berusia minimal 17 tahun atau telah memiliki identitas resmi.",
                    "Pengguna bertanggung jawab atas keakuratan data yang diberikan.",
                    "Dilarang menggunakan layanan untuk aktivitas ilegal atau melanggar hukum.",
                  ]),

                  _buildSection("3. Proses Transaksi", "", points: [
                    "Pengguna wajib mengikuti instruksi pengiriman pulsa sesuai nominal dan operator yang dipilih.",
                    "Setiap transaksi akan dikenakan rate/biaya konversi yang dapat berubah sewaktu-waktu.",
                    "Proses pencairan saldo biasanya memerlukan waktu tertentu sesuai kebijakan sistem.",
                  ]),

                  _buildSection("4. Biaya dan Rate", "", points: [
                    "Rate konversi pulsa ke saldo akan ditampilkan sebelum transaksi dilakukan.",
                    "Biaya administrasi atau potongan akan diinformasikan secara transparan kepada pengguna.",
                  ]),

                  _buildSection("5. Pembatalan dan Refund", "", points: [
                    "Transaksi yang sudah diproses tidak dapat dibatalkan.",
                    "Kesalahan pengiriman pulsa oleh pengguna (misalnya salah nomor tujuan) bukan menjadi tanggung jawab pihak aplikasi.",
                    "Refund hanya dapat dilakukan dalam kondisi tertentu sesuai kebijakan aplikasi.",
                  ]),

                  _buildSection("6. Keamanan Akun", "", points: [
                    "Pengguna bertanggung jawab menjaga kerahasiaan akun dan data pribadi.",
                    "Segala aktivitas yang terjadi pada akun menjadi tanggung jawab pengguna.",
                  ]),

                  _buildSection("7. Pembatasan Tanggung Jawab", "", points: [
                    "Aplikasi tidak bertanggung jawab atas keterlambatan yang disebabkan oleh gangguan jaringan, operator seluler, atau pihak ketiga.",
                    "Kerugian akibat kelalaian pengguna bukan menjadi tanggung jawab penyedia layanan.",
                  ]),

                  _buildSection("8. Perubahan Layanan", "", points: [
                    "Pihak aplikasi berhak mengubah, menambah, atau menghentikan layanan sewaktu-waktu tanpa pemberitahuan sebelumnya.",
                  ]),

                  _buildSection("9. Hukum yang Berlaku", 
                    "Syarat dan ketentuan ini diatur dan tunduk pada hukum yang berlaku di Republik Indonesia."),
                  
                  const SizedBox(height: 40),
                  const Center(
                    child: Text(
                      "CV. Convert Pulsa ByConvert",
                      style: TextStyle(color: Colors.grey, fontSize: 13),
                    ),
                  ),
                  const SizedBox(height: 20),
                ],
              ),
            ),
          ),
          
          // Tombol Konfirmasi di bagian bawah
          Container(
            padding: const EdgeInsets.all(24),
            decoration: BoxDecoration(
              color: Colors.white,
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
                  // Aksi ketika klik konfirmasi
                },
                style: ElevatedButton.styleFrom(
                  backgroundColor: const Color(0xFFFF8C42), // Warna orange sesuai brandingmu
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(12),
                  ),
                  elevation: 0,
                ),
                child: const Text(
                  "Konfirmasi",
                  style: TextStyle(
                    fontSize: 16,
                    fontWeight: FontWeight.bold,
                    color: Colors.white,
                  ),
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }

  // Helper widget untuk membuat tiap section
  Widget _buildSection(String title, String content, {List<String>? points}) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 12),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            title,
            style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 14),
          ),
          if (content.isNotEmpty)
            Padding(
              padding: const EdgeInsets.only(top: 4),
              child: Text(
                content,
                style: const TextStyle(fontSize: 14, color: Colors.black87),
              ),
            ),
          if (points != null)
            ...points.map((point) => Padding(
                  padding: const EdgeInsets.only(top: 4, left: 8),
                  child: Row(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      const Text("• ", style: TextStyle(fontSize: 14)),
                      Expanded(
                        child: Text(
                          point,
                          style: const TextStyle(fontSize: 14, color: Colors.black87),
                        ),
                      ),
                    ],
                  ),
                )).toList(),
        ],
      ),
    );
  }
}