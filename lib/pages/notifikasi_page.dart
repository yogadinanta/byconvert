import 'package:flutter/material.dart';

class NotifikasiPage extends StatelessWidget {
  const NotifikasiPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        backgroundColor: Colors.white,
        elevation: 0,
        // 🔥 Diperlebar sedikit dan otomatis menghilangkan overflow jika Row diatur dengan benar
        leadingWidth: 150, 
        leading: GestureDetector(
          onTap: () => Navigator.pop(context),
          child: Row(
            mainAxisSize: MainAxisSize.min, // 🔥 Mencegah Row mengambil ruang berlebih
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
      body: ListView(
        padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 10),
        children: [
          // Grup Notifikasi 1 (Sekarang pakai gambar juga)
          _buildDateHeader("28 April 2026"),
          _buildNotificationItem(
            title: "Special Pengguna Baru Cashback\nSampai 22%🎉",
            description:
                "Jangan sampai ga kebagian, Promo terbatas khusus pengguna baru Byconvert.id. Coba sekarang",
            time: "12:21",
            imageUrl: "assets/images/promo1.png", // 🔥 Pastikan path ini terdaftar di pubspec.yaml
          ),
          
          const SizedBox(height: 25),

          // Grup Notifikasi 2
          _buildDateHeader("28 April 2026"),
          _buildNotificationItem(
            title: "Special Pengguna Baru Cashback\nSampai 22%🎉",
            description:
                "Jangan sampai ga kebagian, Promo terbatas khusus pengguna baru Byconvert.id. Coba sekarang",
            time: "12:21",
            imageUrl: "assets/images/promo1.png", 
          ),
        ],
      ),
    );
  }

  // Widget untuk Header Tanggal
  Widget _buildDateHeader(String date) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 15),
      child: Text(
        date,
        style: const TextStyle(
          color: Colors.grey,
          fontSize: 14,
          fontWeight: FontWeight.w500,
        ),
      ),
    );
  }

  // Widget untuk Item Notifikasi
  Widget _buildNotificationItem({
    required String title,
    required String description,
    required String time,
    String? imageUrl,
  }) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Container(
              padding: const EdgeInsets.all(6),
              decoration: const BoxDecoration(
                color: Color(0xFFFF8C42),
                shape: BoxShape.circle,
              ),
              child: const Icon(Icons.info_outline, color: Colors.white, size: 18),
            ),
            const SizedBox(width: 12),
            Expanded(
              child: Text(
                title,
                style: const TextStyle(
                  fontSize: 15,
                  fontWeight: FontWeight.bold,
                  height: 1.2,
                ),
              ),
            ),
          ],
        ),
        
        // Bagian Gambar
        if (imageUrl != null) ...[
          const SizedBox(height: 12),
          ClipRRect(
            borderRadius: BorderRadius.circular(20),
            child: Container(
              width: double.infinity,
              height: 160,
              decoration: BoxDecoration(
                color: const Color(0xFFFF8C42).withOpacity(0.1),
                image: DecorationImage(
                  // 🔥 PERBAIKAN: Gunakan AssetImage untuk file lokal
                  image: AssetImage(imageUrl), 
                  fit: BoxFit.cover,
                ),
              ),
            ),
          ),
        ],

        // Deskripsi
        Padding(
          padding: const EdgeInsets.only(left: 42, top: 10),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.end,
            children: [
              Text(
                description,
                style: const TextStyle(
                  color: Colors.black54,
                  fontSize: 13,
                  height: 1.4,
                ),
              ),
              const SizedBox(height: 5),
              Text(
                time,
                style: const TextStyle(
                  color: Colors.grey,
                  fontSize: 12,
                ),
              ),
            ],
          ),
        ),
      ],
    );
  }
}