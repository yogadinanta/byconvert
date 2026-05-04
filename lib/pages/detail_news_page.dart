import 'package:flutter/material.dart';

class DetailNewsPage extends StatelessWidget {
  final String title;
  final String subtitle;

  const DetailNewsPage({
    super.key,
    required this.title,
    required this.subtitle,
  });

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        backgroundColor: Colors.white,
        elevation: 0,
        leadingWidth: 120,
        leading: InkWell(
          onTap: () => Navigator.pop(context),
          child: Row(
            children: const [
              SizedBox(width: 16),
              Icon(Icons.arrow_back, color: Colors.black),
              SizedBox(width: 8),
              Text(
                'Kembali',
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
        padding: const EdgeInsets.all(16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Judul Utama
            Text(
              title,
              style: const TextStyle(
                fontSize: 22,
                fontWeight: FontWeight.bold,
                height: 1.2,
              ),
            ),
            const SizedBox(height: 8),
            // Tanggal
            const Text(
              '14 Apr 2026',
              style: TextStyle(
                color: Colors.grey,
                fontSize: 14,
              ),
            ),
            const SizedBox(height: 20),
            // Gambar Utama dengan Stack Text Overlay (Meniru Hero Image)
            Container(
              width: double.infinity,
              height: 220,
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(16),
                image: const DecorationImage(
                  image: NetworkImage(
                      'https://images.pexels.com/photos/7682342/pexels-photo-7682342.jpeg?auto=compress&cs=tinysrgb&w=600'),
                  fit: BoxFit.cover,
                ),
              ),
              child: Stack(
                children: [
                  Positioned(
                    bottom: 12,
                    right: 12,
                    child: Row(
                      children: const [
                        Text(
                          'BYCON',
                          style: TextStyle(
                            color: Colors.white,
                            fontWeight: FontWeight.bold,
                            fontSize: 18,
                          ),
                        ),
                        Text(
                          '⚡',
                          style: TextStyle(fontSize: 18),
                        ),
                      ],
                    ),
                  ),
                  Positioned(
                    top: 16,
                    left: 16,
                    child: Text(
                      'ARTIKEL\nTERBARU\nDARI KAMI',
                      style: TextStyle(
                        color: Colors.white,
                        fontWeight: FontWeight.w900,
                        fontSize: 32,
                        height: 1.0,
                      ),
                    ),
                  ),
                ],
              ),
            ),
            const SizedBox(height: 20),
            // Sub Judul
            Text(
              title,
              style: const TextStyle(
                fontSize: 16,
                fontWeight: FontWeight.bold,
              ),
            ),
            const SizedBox(height: 12),
            // Isi Konten (Placeholder)
            Text(
              "Kami baru saja merilis pembaruan mesin konversi yang 2x lebih cepat dari versi sebelumnya! Penasaran dengan apa saja yang berubah? Simak catatan rilis lengkapnya di sini. Mulai dari dukungan format file baru hingga integrasi cloud yang lebih mulus, semua kami hadirkan untuk mempermudah alur kerja harian Anda.\n\n"
              "Kami baru saja merilis pembaruan mesin konversi yang 2x lebih cepat dari versi sebelumnya! Penasaran dengan apa saja yang berubah? Simak catatan rilis lengkapnya di sini. Mulai dari dukungan format file baru hingga integrasi cloud yang lebih mulus, semua kami hadirkan untuk mempermudah alur kerja harian Anda.",
              style: TextStyle(
                fontSize: 15,
                color: Colors.black.withOpacity(0.8),
                height: 1.5,
              ),
            ),
          ],
        ),
      ),
    );
  }
}