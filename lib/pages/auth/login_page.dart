import 'package:flutter/material.dart';
import 'register_page.dart';
import '../home_page.dart';

// API LOGIN
import 'dart:convert';
import 'package:http/http.dart' as http;

class LoginPage extends StatefulWidget {
  const LoginPage({super.key});

  @override
  State<LoginPage> createState() => _LoginPageState();
}

class _LoginPageState extends State<LoginPage> {

  // CONTROLLER
  final emailController = TextEditingController();
  final passwordController = TextEditingController();

  bool _isPasswordVisible = false;

  // FUNCTION LOGIN
  Future<void> login() async {

    try {

      var response = await http.post(
        Uri.parse("http://172.26.211.183/api_byconvert/login.php"),
        body: {
          "email": emailController.text,
          "password": passwordController.text,
        },
      );

      var data = jsonDecode(response.body);

      if (data['success'] == true) {

        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(
            content: Text("Login berhasil"),
          ),
        );

        Navigator.pushReplacement(
          context,
          MaterialPageRoute(
            builder: (context) => const HomePage(),
          ),
        );

      } else {

        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: Text(data['message']),
          ),
        );
      }

    } catch (e) {

      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text("Error: $e"),
        ),
      );
    }
  }

  @override
  Widget build(BuildContext context) {

    return Scaffold(
      backgroundColor: const Color(0xFFF28B31),

      body: Stack(
        children: [

          // LOGO
          Positioned(
            top: 80,
            left: 0,
            right: 0,
            child: Center(
              child: Image.asset(
                'assets/icon/splash.png',
                height: 120,
              ),
            ),
          ),

          // FORM
          Align(
            alignment: Alignment.bottomCenter,

            child: Container(
              height: MediaQuery.of(context).size.height * 0.65,
              width: double.infinity,

              decoration: const BoxDecoration(
                color: Colors.white,

                borderRadius: BorderRadius.only(
                  topLeft: Radius.circular(40),
                  topRight: Radius.circular(40),
                ),
              ),

              child: SingleChildScrollView(

                padding: const EdgeInsets.symmetric(
                  horizontal: 30,
                  vertical: 50,
                ),

                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,

                  children: [

                    // EMAIL
                    _buildLabel("Email Akun"),

                    _buildTextField(
                      hint: "Masukkan Email",
                      icon: Icons.email_outlined,
                      controller: emailController,
                    ),

                    const SizedBox(height: 25),

                    // PASSWORD
                    _buildLabel("Password"),

                    _buildTextField(
                      hint: "Masukkan Password",
                      icon: Icons.lock_outline,
                      isPassword: true,
                      controller: passwordController,
                    ),

                    const SizedBox(height: 60),

                    // BUTTON LOGIN
                    SizedBox(
                      width: double.infinity,
                      height: 55,

                      child: ElevatedButton(

                        onPressed: login,

                        style: ElevatedButton.styleFrom(
                          backgroundColor: const Color(0xFFF28B31),

                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(12),
                          ),

                          elevation: 0,
                        ),

                        child: const Text(
                          "LOGIN",

                          style: TextStyle(
                            fontSize: 18,
                            fontWeight: FontWeight.bold,
                            color: Colors.white,
                          ),
                        ),
                      ),
                    ),

                    const SizedBox(height: 25),

                    // SIGN UP
                    Center(
                      child: Row(
                        mainAxisAlignment: MainAxisAlignment.center,

                        children: [

                          const Text(
                            "Belum punya akun?",
                            style: TextStyle(color: Colors.black54),
                          ),

                          GestureDetector(

                            onTap: () {

                              Navigator.push(
                                context,
                                MaterialPageRoute(
                                  builder: (context) =>
                                      const RegisterPage(),
                                ),
                              );
                            },

                            child: const Padding(
                              padding: EdgeInsets.only(left: 5),

                              child: Text(
                                "Sign Up",

                                style: TextStyle(
                                  color: Color(0xFF4A90E2),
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
              ),
            ),
          ),
        ],
      ),
    );
  }

  // LABEL
  Widget _buildLabel(String label) {

    return Padding(
      padding: const EdgeInsets.only(bottom: 8),

      child: Text(
        label,

        style: const TextStyle(
          fontSize: 16,
          fontWeight: FontWeight.bold,
          color: Colors.black87,
        ),
      ),
    );
  }

  // TEXTFIELD
  Widget _buildTextField({
    required String hint,
    required IconData icon,
    bool isPassword = false,
    TextEditingController? controller,
  }) {

    return TextField(

      controller: controller,

      obscureText: isPassword && !_isPasswordVisible,

      decoration: InputDecoration(

        hintText: hint,

        hintStyle: const TextStyle(
          color: Colors.black26,
        ),

        prefixIcon: Icon(
          icon,
          color: Colors.black45,
        ),

        suffixIcon: isPassword
            ? IconButton(

                icon: Icon(
                  _isPasswordVisible
                      ? Icons.visibility
                      : Icons.visibility_off,

                  color: Colors.black45,
                ),

                onPressed: () {

                  setState(() {
                    _isPasswordVisible =
                        !_isPasswordVisible;
                  });
                },
              )
            : null,

        enabledBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(12),

          borderSide: const BorderSide(
            color: Colors.black12,
            width: 1.5,
          ),
        ),

        focusedBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(12),

          borderSide: const BorderSide(
            color: Color(0xFFF28B31),
            width: 2,
          ),
        ),
      ),
    );
  }
}