import 'package:flutter/material.dart';

class KebijakanPrivasiPage extends StatelessWidget {
  const KebijakanPrivasiPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        backgroundColor: Colors.white,
        elevation: 0,
        leadingWidth: 150, // Menyesuaikan agar Row "Kembali" tidak overflow
        leading: GestureDetector(
          onTap: () => Navigator.pop(context),
          child: Row(
            mainAxisSize: MainAxisSize.min,
            children: const [
              SizedBox(width: 20),
              Icon(Icons.arrow_back, color: Colors.black, size: 24),
              SizedBox(width: 8),
              Text(
                "Kembali",
                style: TextStyle(
                  color: Colors.black,
                  fontSize: 18,
                  fontWeight: FontWeight.bold,
                ),
              ),
            ],
          ),
        ),
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 10),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Text(
              "Kebijakan Privasi",
              style: TextStyle(
                fontSize: 26,
                fontWeight: FontWeight.bold,
                color: Colors.black,
              ),
            ),
            const SizedBox(height: 16),
            const Text(
              "Kebijakan Privasi ini mengatur mengenai pengumpulan, penggunaan, penyimpanan, dan perlindungan data pribadi pengguna dalam penggunaan aplikasi [Nama Aplikasi].\n\nDengan mengakses dan menggunakan aplikasi ini, pengguna dianggap telah membaca, memahami, dan menyetujui isi Kebijakan Privasi ini.",
              style: TextStyle(fontSize: 13, color: Colors.black87, height: 1.5),
            ),
            const SizedBox(height: 16),

            _buildSection("1. Pengumpulan Data Pribadi", 
              "Kami dapat mengumpulkan data pribadi pengguna, termasuk namun tidak terbatas pada:", 
              points: [
                "Nama lengkap",
                "Nomor telepon",
                "Alamat email",
                "Informasi rekening bank atau dompet digital",
                "Data transaksi"
              ],
              footer: "Selain itu, kami juga dapat mengumpulkan informasi teknis seperti alamat IP, jenis perangkat, dan sistem operasi."
            ),

            _buildSection("2. Tujuan Penggunaan Data", 
              "Data pribadi pengguna digunakan untuk:",
              points: [
                "Memproses transaksi konversi pulsa menjadi saldo",
                "Melakukan verifikasi identitas pengguna",
                "Menyediakan layanan dan dukungan pelanggan",
                "Meningkatkan kualitas dan keamanan layanan"
              ]
            ),

            _buildSection("3. Penyimpanan dan Keamanan Data", 
              "Kami berkomitmen untuk menjaga keamanan data pengguna dengan menerapkan langkah-langkah teknis dan organisasi yang wajar untuk melindungi data dari akses, penggunaan, atau pengungkapan yang tidak sah."
            ),

            _buildSection("4. Pengungkapan Data kepada Pihak Ketiga", 
              "Data pengguna dapat dibagikan kepada pihak ketiga hanya dalam kondisi berikut:",
              points: [
                "Untuk keperluan pemrosesan transaksi (misalnya bank atau mitra pembayaran)",
                "Jika diwajibkan oleh hukum atau peraturan perundang-undangan"
              ]
            ),

            _buildSection("5. Retensi Data", 
              "Data pribadi pengguna akan disimpan selama diperlukan untuk memenuhi tujuan pengumpulan data, kecuali diwajibkan lebih lama oleh hukum yang berlaku."
            ),

            _buildSection("6. Hak Pengguna", 
              "Pengguna memiliki hak untuk:",
              points: [
                "Mengakses dan memperbarui data pribadi",
                "Meminta penghapusan data (sesuai ketentuan yang berlaku)"
              ]
            ),

            _buildSection("7. Perubahan Kebijakan Privasi", 
              "Kami berhak untuk mengubah Kebijakan Privasi ini sewaktu-waktu. Perubahan akan diinformasikan melalui aplikasi."
            ),

            _buildSection("8. Persetujuan Pengguna", 
              "Dengan menggunakan aplikasi ini, pengguna menyatakan persetujuan terhadap pengumpulan dan penggunaan data sebagaimana diatur dalam Kebijakan Privasi ini."
            ),

            const SizedBox(height: 60),
            const Center(
              child: Text(
                "CV. Convert Pulsa ByConvert",
                style: TextStyle(color: Colors.grey, fontSize: 13),
              ),
            ),
            const SizedBox(height: 30),
          ],
        ),
      ),
    );
  }

  // Helper widget untuk bagian kebijakan
  Widget _buildSection(String title, String content, {List<String>? points, String? footer}) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 15),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            title,
            style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 13.5),
          ),
          const SizedBox(height: 4),
          Text(
            content,
            style: const TextStyle(fontSize: 13, color: Colors.black87, height: 1.4),
          ),
          if (points != null)
            Padding(
              padding: const EdgeInsets.only(top: 4, left: 8),
              child: Column(
                children: points.map((point) => Row(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    const Text("• ", style: TextStyle(fontSize: 13)),
                    Expanded(
                      child: Text(
                        point,
                        style: const TextStyle(fontSize: 13, color: Colors.black87, height: 1.4),
                      ),
                    ),
                  ],
                )).toList(),
              ),
            ),
          if (footer != null)
            Padding(
              padding: const EdgeInsets.only(top: 8),
              child: Text(
                footer,
                style: const TextStyle(fontSize: 13, color: Colors.black87, height: 1.4),
              ),
            ),
        ],
      ),
    );
  }
}