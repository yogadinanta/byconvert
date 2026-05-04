import 'package:flutter/material.dart';
import 'package:flutter/gestures.dart'; // Penting untuk TapGestureRecognizer
import 'login_page.dart'; // Import halaman login untuk navigasi

class RegisterPage extends StatefulWidget {
  const RegisterPage({super.key});

  @override
  State<RegisterPage> createState() => _RegisterPageState();
}

class _RegisterPageState extends State<RegisterPage> {
  // State untuk mengatur sembunyi/tampil password
  bool _isPasswordVisible = false;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF28B31), // Warna oranye utama
      body: Stack(
        children: [
          // 1. Bagian Logo (Top)
          Positioned(
            top: 60,
            left: 0,
            right: 0,
            child: Center(
              child: Image.asset(
                'assets/icon/splash.png', // Pastikan logo ada di folder assets
                height: 120,
              ),
            ),
          ),
          
          // 2. Kontainer Putih (Form)
          Align(
            alignment: Alignment.bottomCenter,
            child: Container(
              // Mengambil 75% tinggi layar
              height: MediaQuery.of(context).size.height * 0.75,
              width: double.infinity,
              decoration: const BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.only(
                  topLeft: Radius.circular(40),
                  topRight: Radius.circular(40),
                ),
              ),
              child: SingleChildScrollView(
                padding: const EdgeInsets.symmetric(horizontal: 30, vertical: 40),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    const Center(
                      child: Text(
                        "Selamat Datang!",
                        style: TextStyle(
                          fontSize: 28,
                          fontWeight: FontWeight.bold,
                          color: Color(0xFFF28B31),
                        ),
                      ),
                    ),
                    const SizedBox(height: 40),
                    
                    // Input Username
                    _buildLabel("Username"),
                    _buildTextField(
                      hint: "User1234",
                      icon: Icons.person_outline,
                    ),
                    const SizedBox(height: 20),
                    
                    // Input Email
                    _buildLabel("Email Akun"),
                    _buildTextField(
                      hint: "Gmail",
                      icon: Icons.email_outlined,
                    ),
                    const SizedBox(height: 20),
                    
                    // Input Password
                    _buildLabel("Password"),
                    _buildTextField(
                      hint: "*****",
                      icon: Icons.visibility_off_outlined,
                      isPassword: true,
                    ),
                    const SizedBox(height: 40),
                    
                    // Tombol Sign Up
                    SizedBox(
                      width: double.infinity,
                      height: 55,
                      child: ElevatedButton(
                        onPressed: () {
                          // Tambahkan logika pendaftaran di sini
                        },
                        style: ElevatedButton.styleFrom(
                          backgroundColor: const Color(0xFFF28B31),
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(12),
                          ),
                          elevation: 0,
                        ),
                        child: const Text(
                          "SIGN UP",
                          style: TextStyle(
                            fontSize: 18,
                            fontWeight: FontWeight.bold,
                            color: Colors.white,
                          ),
                        ),
                      ),
                    ),
                    
                    const SizedBox(height: 20),
                    
                    // Link ke Halaman Login
                    Center(
                      child: RichText(
                        text: TextSpan(
                          text: "Sudah punya akun? ",
                          style: const TextStyle(color: Colors.black54, fontSize: 14),
                          children: [
                            TextSpan(
                              text: "Login",
                              style: const TextStyle(
                                color: Color(0xFF4A90E2),
                                fontWeight: FontWeight.bold,
                              ),
                              // Navigasi saat teks "Login" diklik
                              recognizer: TapGestureRecognizer()
                                ..onTap = () {
                                  Navigator.pushReplacement(
                                    context,
                                    MaterialPageRoute(
                                      builder: (context) => const LoginPage(),
                                    ),
                                  );
                                },
                            ),
                          ],
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }

  // Widget Helper: Membuat Judul Input (Label)
  Widget _buildLabel(String label) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 8),
      child: Text(
        label,
        style: const TextStyle(
          fontSize: 16,
          fontWeight: FontWeight.bold,
          color: Colors.black,
        ),
      ),
    );
  }

  // Widget Helper: Membuat Kolom Input (TextField)
  Widget _buildTextField({
    required String hint,
    required IconData icon,
    bool isPassword = false,
  }) {
    return TextField(
      obscureText: isPassword && !_isPasswordVisible,
      decoration: InputDecoration(
        hintText: hint,
        hintStyle: const TextStyle(color: Colors.black26),
        prefixIcon: Icon(icon, color: Colors.black45),
        // Ikon mata untuk field password
        suffixIcon: isPassword 
          ? IconButton(
              icon: Icon(
                _isPasswordVisible ? Icons.visibility : Icons.visibility_off,
                color: Colors.black45,
              ),
              onPressed: () {
                setState(() {
                  _isPasswordVisible = !_isPasswordVisible;
                });
              },
            )
          : null,
        contentPadding: const EdgeInsets.symmetric(vertical: 15),
        // Border saat diam
        enabledBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(12),
          borderSide: const BorderSide(color: Colors.black87),
        ),
        // Border saat diklik
        focusedBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(12),
          borderSide: const BorderSide(color: Color(0xFFF28B31), width: 2),
        ),
      ),
    );
  }
}