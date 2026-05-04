import 'package:flutter/material.dart';
import 'package:smooth_page_indicator/smooth_page_indicator.dart';

// 🔥 IMPORT PAGE
import 'orders_page.dart';
import 'convert_page.dart';
import 'news_page.dart';
import 'profil_page.dart';
import 'notifikasi_page.dart';


// 🔥 IMPORT WIDGET
import '../widgets/banner_widget.dart';
import '../widgets/provider_widget.dart';
import '../widgets/card_item_widget.dart';

class HomePage extends StatefulWidget {
  const HomePage({super.key});

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  final PageController _sliderController = PageController();
  int _currentIndex = 0;

  // Primary Color Branding
  final Color primaryColor = const Color(0xFFFF8C42);

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF8F9FA), // Abu-abu sangat muda agar card terlihat bersih

      // 🔥 BODY (DINAMIS DENGAN INDEXED STACK)
      body: IndexedStack(
        index: _currentIndex,
        children: [
          _homeContent(),
          const OrdersPage(),
          const NewsPage(),
          const ProfilPage(),
        ],
      ),

      // 🔥 BOTTOM NAVIGATION BAR MODERN
      bottomNavigationBar: _buildBottomBar(),

      // 🔥 FLOATING ACTION BUTTON PREMIUM
      floatingActionButton: _buildFab(),
      floatingActionButtonLocation: FloatingActionButtonLocation.centerDocked,
    );
  }

  // =========================
  // 🔸 WIDGET: FLOATING ACTION BUTTON
  // =========================
  Widget _buildFab() {
    return Container(
      height: 65,
      width: 65,
      decoration: BoxDecoration(
        shape: BoxShape.circle,
        gradient: LinearGradient(
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
          colors: [primaryColor.withOpacity(0.8), primaryColor],
        ),
        boxShadow: [
          BoxShadow(
            color: primaryColor.withOpacity(0.4),
            blurRadius: 12,
            offset: const Offset(0, 6),
          ),
        ],
      ),
      child: FloatingActionButton(
        onPressed: () {
          Navigator.push(
            context,
            MaterialPageRoute(builder: (context) => const ConvertPage()),
          );
        },
        backgroundColor: Colors.transparent,
        elevation: 0,
        highlightElevation: 0,
        child: const Icon(Icons.swap_horiz_rounded, size: 32, color: Colors.white),
      ),
    );
  }

  // =========================
  // 🔸 WIDGET: BOTTOM BAR
  // =========================
  Widget _buildBottomBar() {
    return Container(
      decoration: BoxDecoration(
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.05),
            blurRadius: 20,
            offset: const Offset(0, -5),
          ),
        ],
      ),
      child: BottomAppBar(
        elevation: 0,
        color: Colors.white,
        shape: const CircularNotchedRectangle(),
        notchMargin: 10,
        child: SizedBox(
          height: 70,
          child: Row(
            mainAxisAlignment: MainAxisAlignment.spaceAround,
            children: [
              _navItem(Icons.grid_view_rounded, "Home", 0),
              _navItem(Icons.receipt_long_rounded, "Orders", 1),
              const SizedBox(width: 48), // Spacer untuk FAB
              _navItem(Icons.newspaper_rounded, "News", 2),
              _navItem(Icons.person_rounded, "Profil", 3),
            ],
          ),
        ),
      ),
    );
  }

  // =========================
  // 🔸 WIDGET: NAV ITEM
  // =========================
  Widget _navItem(IconData icon, String label, int index) {
    final bool isActive = _currentIndex == index;

    return Expanded(
      child: InkWell(
        onTap: () => setState(() => _currentIndex = index),
        splashColor: Colors.transparent,
        highlightColor: Colors.transparent,
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            AnimatedContainer(
              duration: const Duration(milliseconds: 200),
              child: Icon(
                icon,
                size: isActive ? 26 : 24,
                color: isActive ? primaryColor : Colors.grey[400],
              ),
            ),
            const SizedBox(height: 4),
            Text(
              label,
              style: TextStyle(
                color: isActive ? primaryColor : Colors.grey[400],
                fontSize: 11,
                fontWeight: isActive ? FontWeight.bold : FontWeight.w500,
              ),
            ),
            const SizedBox(height: 4),
            // Indikator Titik Aktif
            AnimatedContainer(
              duration: const Duration(milliseconds: 200),
              height: 4,
              width: isActive ? 4 : 0,
              decoration: BoxDecoration(
                color: primaryColor,
                shape: BoxShape.circle,
              ),
            ),
          ],
        ),
      ),
    );
  }

  // =========================
  // 🔹 HOME CONTENT SECTION
  // =========================
  Widget _homeContent() {
    return SafeArea(
      child: SingleChildScrollView(
        physics: const BouncingScrollPhysics(),
        child: Column(
          children: [
            _buildHeader(),

            // 🔹 SLIDER BANNER
            SizedBox(
              height: 180,
              child: PageView(
                controller: _sliderController,
                children: const [
                  BannerWidget("assets/images/banner1.png"),
                  BannerWidget("assets/images/banner2.png"),
                ],
              ),
            ),
            const SizedBox(height: 12),
            SmoothPageIndicator(
              controller: _sliderController,
              count: 2,
              effect: WormEffect(
                dotHeight: 6,
                dotWidth: 6,
                activeDotColor: primaryColor,
                dotColor: Colors.grey.shade300,
              ),
            ),

            const SizedBox(height: 20),
            _buildAlertBox(),
            const SizedBox(height: 24),

            // 🔹 PROVIDER HORIZONTAL
            const Padding(
              padding: EdgeInsets.symmetric(horizontal: 16),
              child: Row(
                children: [
                  Text("Provider Tersedia", style: TextStyle(fontWeight: FontWeight.bold, fontSize: 16)),
                ],
              ),
            ),
            const SizedBox(height: 12),
            SingleChildScrollView(
              scrollDirection: Axis.horizontal,
              padding: const EdgeInsets.symmetric(horizontal: 16),
              child: Row(
                children: const [
                  ProviderWidget("Indosat", "assets/providers/indosat.png"),
                  ProviderWidget("Axis", "assets/providers/axis.png"),
                  ProviderWidget("By.u", "assets/providers/byu.png"),
                  ProviderWidget("Telkomsel", "assets/providers/telkomsel.png"),
                  ProviderWidget("Smartfren", "assets/providers/smartfren.png"),
                  ProviderWidget("XL", "assets/providers/xl-axia.png"),
                ],
              ),
            ),

            const SizedBox(height: 24),

            // 🔹 LIST CARD ITEM
            const Padding(
              padding: EdgeInsets.symmetric(horizontal: 16),
              child: Row(
                children: [
                  Text("Rate Terbaik Hari Ini", style: TextStyle(fontWeight: FontWeight.bold, fontSize: 16)),
                ],
              ),
            ),
            const CardItemWidget(
              "Telkomsel",
              "30.000 - 1.000.000",
              "86%",
              "assets/providers/telkomsel.png",
            ),
            const CardItemWidget(
              "XL/Axis",
              "30.000 - 1.000.000",
              "86%",
              "assets/providers/axis.png",
            ),
            const CardItemWidget(
              "Indosat",
              "30.000 - 1.000.000",
              "86%",
              "assets/providers/indosat.png",
            ),
            const SizedBox(height: 30), // Padding bawah tambahan
          ],
        ),
      ),
    );
  }

  // =========================
  // 🔸 SUB-WIDGET: HEADER
  // =========================
  Widget _buildHeader() {
    return Padding(
      padding: const EdgeInsets.all(20),
      child: Row(
        children: [
          const CircleAvatar(
            radius: 24,
            backgroundImage: NetworkImage("https://i.pravatar.cc/150?img=3"),
          ),
          const SizedBox(width: 12),
          const Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text("Selamat Pagi,", style: TextStyle(color: Colors.grey, fontSize: 13)),
                Text(
                  "Yoga Dinanta",
                  style: TextStyle(fontWeight: FontWeight.bold, fontSize: 16),
                ),
              ],
            ),
          ),
          IconButton(
            onPressed: () {
              Navigator.push(
                context,
                MaterialPageRoute(
                  builder: (context) => const NotifikasiPage(),
                ),
              );
            },
            icon: Stack(
              children: [
                const Icon(Icons.notifications_none_rounded, size: 28, color: Colors.black87),
                Positioned(
                  right: 2,
                  top: 2,
                  child: Container(
                    height: 10,
                    width: 10,
                    decoration: const BoxDecoration(color: Colors.red, shape: BoxShape.circle),
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  // =========================
  // 🔸 SUB-WIDGET: ALERT BOX
  // =========================
  Widget _buildAlertBox() {
    return Container(
      margin: const EdgeInsets.symmetric(horizontal: 16),
      padding: const EdgeInsets.all(14),
      decoration: BoxDecoration(
        color: const Color(0xFFFFF5F0), // Orange sangat muda
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: primaryColor.withOpacity(0.1)),
      ),
      child: Row(
        children: [
          Icon(Icons.campaign_rounded, color: primaryColor, size: 24),
          const SizedBox(width: 12),
          const Expanded(
            child: Text(
              "Promo tukar pulsa tersedia hari ini!",
              style: TextStyle(color: Color(0xFF444444), fontSize: 13, fontWeight: FontWeight.w500),
            ),
          ),
          Icon(Icons.chevron_right_rounded, color: primaryColor),
        ],
      ),
    );
  }
}