import 'package:flutter/material.dart';
import 'rekening/dbankdanewallet_page.dart';
import 'package:currency_textfield/currency_textfield.dart';
import 'promo_list_page.dart';

class ConvertPage extends StatefulWidget {
  const ConvertPage({super.key});

  @override
  State<ConvertPage> createState() => _ConvertPageState();
}

void _showRekeningBottomSheet(BuildContext context) {
  showModalBottomSheet(
    context: context,
    backgroundColor: Colors.transparent,
    isScrollControlled: true,
    builder: (context) {
      return Container(
        margin: EdgeInsets.only(
          top: MediaQuery.of(context).size.height * 0.1,
        ), // Jarak 10% dari atas layar
        decoration: const BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.only(
            topLeft: Radius.circular(25),
            topRight: Radius.circular(25),
          ),
        ),
        padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 25),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Center(
              child: Container(
                width: 40,
                height: 5,
                margin: const EdgeInsets.only(bottom: 20),
                decoration: BoxDecoration(
                  color: Colors.grey[300],
                  borderRadius: BorderRadius.circular(10),
                ),
              ),
            ),

            const Text(
              "Pilih Rekening",
              style: TextStyle(
                fontSize: 18,
                fontWeight: FontWeight.bold,
                color: Colors.black87,
              ),
            ),

            // Jarak yang lebih tinggi sesuai permintaanmu
            const SizedBox(height: 120),

            Center(
              child: InkWell(
                onTap: () {
                  // 3. Tutup Bottom Sheet terlebih dahulu
                  Navigator.pop(context);

                  // 4. Navigasi ke halaman Daftar Bank Dan Ewallet
                  Navigator.push(
                    context,
                    MaterialPageRoute(
                      builder: (context) => const DBankDanEwalletPage(),
                    ),
                  );
                },
                child: const Padding(
                  padding: EdgeInsets.all(10.0),
                  child: Text(
                    "Tambah Lainnya",
                    style: TextStyle(
                      fontSize: 16,
                      color: Color(0xFFFF8C42), // Orange ByConvert
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                ),
              ),
            ),

            const SizedBox(height: 60),
          ],
        ),
      );
    },
  );
}

class _ConvertPageState extends State<ConvertPage> {
  String _formatRupiah(double value) {
    // Mengubah ke int, lalu ke string, dan menambah titik setiap 3 digit
    return value.toInt().toString().replaceAllMapped(
      RegExp(r'(\d{1,3})(?=(\d{3})+(?!\d))'),
      (Match m) => '${m[1]}.',
    );
  }

  final TextEditingController _phoneController = TextEditingController();
  final TextEditingController _amountController = TextEditingController();
  String detectedProvider = "Provider tidak dikenal";
  double currentRate = 0.0;

  final CurrencyTextFieldController _formatter = CurrencyTextFieldController(
    currencySymbol: "Rp",
    numberOfDecimals: 0,
    thousandSymbol: ".",
  );

  double _getCleanAmount() {
    return _formatter.doubleValue;
  }

  void _detectProvider(String value) {
    String cleanNumber = value.replaceAll(RegExp(r'[^0-9]'), '');

    if (cleanNumber.startsWith('62')) {
      cleanNumber = '0' + cleanNumber.substring(2);
    }

    if (cleanNumber.length >= 4) {
      String prefix = cleanNumber.substring(0, 4);

      setState(() {
        if ([
          '0811',
          '0812',
          '0813',
          '0821',
          '0822',
          '0851',
          '0852',
          '0853',
        ].contains(prefix)) {
          detectedProvider = "Telkomsel";
          currentRate = 0.82;
        } else if ([
          '0856',
          '0857',
          '0858',
          '0814',
          '0815',
          '0816',
        ].contains(prefix)) {
          detectedProvider = "Indosat";
          currentRate = 0.83;
        } else if (['0895', '0896', '0897', '0898', '0899'].contains(prefix)) {
          detectedProvider = "Tri (3)";
          currentRate = 0.85;
        } else if ([
          '0817',
          '0818',
          '0819',
          '0859',
          '0877',
          '0878',
        ].contains(prefix)) {
          detectedProvider = "XL";
          currentRate = 0.80;
        } else if (['0831', '0832', '0833', '0838'].contains(prefix)) {
          detectedProvider = "Axis";
          currentRate = 0.84;
        } else if (prefix.startsWith('088')) {
          detectedProvider = "Smartfren";
          currentRate = 0.78;
        } else {
          detectedProvider = "Provider tidak dikenal";
          currentRate = 0.0;
        }
      });
    } else {
      setState(() {
        detectedProvider = "";
        currentRate = 0.0;
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        backgroundColor: Colors.white,
        elevation: 0,
        leading: IconButton(
          icon: const Icon(
            Icons.arrow_back_ios_new,
            color: Colors.black,
            size: 20,
          ),
          onPressed: () => Navigator.pop(context),
        ),
        title: const Text(
          "Informasi",
          style: TextStyle(
            color: Colors.black,
            fontWeight: FontWeight.bold,
            fontSize: 20,
          ),
        ),
        centerTitle: false,
      ),
      body: Column(
        children: [
          Expanded(
            child: SingleChildScrollView(
              padding: const EdgeInsets.all(20),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  // --- INPUT NO TELEPON ---
                  _buildLabel("No Telepon", isRequired: true),
                  TextField(
                    controller: _phoneController,
                    keyboardType: TextInputType.phone,
                    onChanged: _detectProvider,
                    decoration: _inputDecoration(
                      "+62 8311xxxx",
                      showCheck:
                          detectedProvider != "" &&
                          detectedProvider != "Provider tidak dikenal",
                    ),
                  ),

                  // Banner Rate (Muncul otomatis jika provider terdeteksi)
                  if (currentRate > 0)
                    Container(
                      width: double.infinity,
                      margin: const EdgeInsets.only(top: 10),
                      padding: const EdgeInsets.symmetric(
                        vertical: 8,
                        horizontal: 12,
                      ),
                      decoration: BoxDecoration(
                        color: const Color(0xFFE0F7F3),
                        borderRadius: BorderRadius.circular(8),
                      ),
                      child: Text(
                        "Rate convert provider $detectedProvider sebesar $currentRate",
                        style: const TextStyle(
                          color: Color(0xFF2AB09C),
                          fontWeight: FontWeight.w500,
                        ),
                      ),
                    ),

                  const SizedBox(height: 20),

                  // --- INPUT JUMLAH PULSA ---
                  _buildLabel("Pulsa yang Ingin Diconvert", isRequired: true),
                  TextField(
                    // 1. Controller harus ke _amountController agar teks bisa dibaca
                    controller: _formatter,
                    keyboardType: TextInputType.number,
                    // 2. Aktifkan kembali inputFormatters menggunakan _formatter
                    // inputFormatters: [_formatter],
                    onChanged: (v) {
                      setState(
                        () {},
                      ); // Memicu build ulang agar summary di bawah update
                    },
                    decoration: _inputDecoration(
                      "Rp 30.000",
                      showCheck: _amountController.text.isNotEmpty,
                    ),
                  ),
                  // Info Minimum Pulsa
                  Container(
                    width: double.infinity,
                    margin: const EdgeInsets.only(top: 10),
                    padding: const EdgeInsets.symmetric(
                      vertical: 8,
                      horizontal: 12,
                    ),
                    decoration: BoxDecoration(
                      color: const Color(0xFFFFF9E7),
                      borderRadius: BorderRadius.circular(8),
                    ),
                    child: const Text(
                      "Pulsa minimum yang harus kamu miliki Rp 37.500",
                      style: TextStyle(color: Colors.black87, fontSize: 13),
                    ),
                  ),

                  const SizedBox(height: 20),

                  // --- DROPDOWN REKENING ---
                  // --- DROPDOWN REKENING ---
                  _buildLabel("Tujuan Hasil Convert", isRequired: true),
                  _buildClickableBox(
                    text: "Pilih Rekening",
                    trailing: const Icon(
                      Icons.arrow_drop_down,
                      color: Colors.black54,
                    ),
                    onTap: () {
                      // Memunculkan Bottom Sheet
                      _showRekeningBottomSheet(context);
                    },
                  ),

                  const SizedBox(height: 20),

                  // --- PROMO / VOUCHER (Bisa diklik) ---
                  _buildClickableBox(
                    onTap: () {
                      // Navigasi ke halaman PromoListPage
                      Navigator.push(
                        context,
                        MaterialPageRoute(
                          builder: (context) => const PromoListPage(),
                        ),
                      );
                    },
                    child: Row(
                      children: [
                        const Icon(
                          Icons.campaign_outlined,
                          color: Color(0xFFFF8C42),
                        ),
                        const SizedBox(width: 12),
                        const Text(
                          "Gunakan Promo / Voucher",
                          style: TextStyle(fontWeight: FontWeight.w500),
                        ),
                        const Spacer(),
                        Container(
                          padding: const EdgeInsets.all(4),
                          decoration: const BoxDecoration(
                            color: Color(0xFFFF8C42),
                            shape: BoxShape.circle,
                          ),
                          child: const Icon(
                            Icons.arrow_forward,
                            color: Colors.white,
                            size: 16,
                          ),
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            ),
          ),

          // --- BOTTOM SECTION ---
          _buildBottomSummary(),
        ],
      ),
    );
  }

  // Widget Label dengan tanda bintang merah
  Widget _buildLabel(String text, {bool isRequired = false}) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 8),
      child: RichText(
        text: TextSpan(
          text: text,
          style: const TextStyle(
            color: Colors.black54,
            fontWeight: FontWeight.w500,
          ),
          children: [
            if (isRequired)
              const TextSpan(
                text: " *",
                style: TextStyle(color: Colors.red),
              ),
          ],
        ),
      ),
    );
  }

  // Decoration TextField agar seragam
  InputDecoration _inputDecoration(String hint, {bool showCheck = false}) {
    return InputDecoration(
      hintText: hint,
      filled: true,
      fillColor: Colors.white,
      suffixIcon: showCheck
          ? const Icon(Icons.check_circle_outline, color: Colors.orange)
          : null,
      contentPadding: const EdgeInsets.symmetric(horizontal: 16, vertical: 16),
      enabledBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(12),
        borderSide: const BorderSide(color: Colors.black12),
      ),
      focusedBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(12),
        borderSide: const BorderSide(color: Colors.orange),
      ),
    );
  }

  // Widget Box yang bisa diklik (untuk Dropdown & Voucher)
  Widget _buildClickableBox({
    String? text,
    Widget? child,
    Widget? trailing,
    required VoidCallback onTap,
  }) {
    return InkWell(
      onTap: onTap,
      borderRadius: BorderRadius.circular(12),
      child: Container(
        padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 16),
        decoration: BoxDecoration(
          border: Border.all(color: Colors.black12),
          borderRadius: BorderRadius.circular(12),
        ),
        child:
            child ??
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text(text ?? "", style: const TextStyle(color: Colors.black87)),
                if (trailing != null) trailing,
              ],
            ),
      ),
    );
  }

  // Bagian bawah (Total uang & Tombol)
  Widget _buildBottomSummary() {
    double inputVal = _getCleanAmount();
    double totalTerima = inputVal * currentRate;

    return Container(
      decoration: BoxDecoration(
        color: Colors.white,
        boxShadow: [
          BoxShadow(
            color: Colors.black12,
            blurRadius: 10,
            offset: const Offset(0, -2),
          ),
        ],
      ),
      child: Column(
        children: [
          // Banner Upsell (Opsional seperti screenshot)
          Container(
            color: const Color(0xFFFFF5F0),
            padding: const EdgeInsets.symmetric(vertical: 10, horizontal: 16),
            child: Row(
              children: const [
                Icon(Icons.monetization_on, color: Color(0xFF2AB09C), size: 20),
                SizedBox(width: 10),
                Expanded(
                  child: Text(
                    "Tambah pulsa Rp 970.000 lagi untuk rate 0.85",
                    style: TextStyle(fontSize: 12),
                  ),
                ),
                Icon(Icons.chevron_right, size: 20),
              ],
            ),
          ),
          Padding(
            padding: const EdgeInsets.all(20),
            child: Column(
              children: [
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    const Text(
                      "Total uang yang kamu\nterima",
                      style: TextStyle(
                        color: Colors.black87,
                        fontWeight: FontWeight.w500,
                      ),
                    ),
                    Text(
                      "Rp ${_formatRupiah(totalTerima)}",
                      style: const TextStyle(
                        fontSize: 22,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 20),
                SizedBox(
                  width: double.infinity,
                  height: 55,
                  child: ElevatedButton(
                    onPressed: totalTerima > 0 ? () {} : null,
                    style: ElevatedButton.styleFrom(
                      backgroundColor: const Color(0xFFE0E0E0),
                      elevation: 0,
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(12),
                      ),
                    ),
                    child: const Text(
                      "Konfirmasi",
                      style: TextStyle(
                        color: Colors.black38,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
