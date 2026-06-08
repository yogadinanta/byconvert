import 'package:flutter/material.dart';
import 'package:flutter/gestures.dart';
import 'dart:convert';
import 'package:http/http.dart' as http;

import 'login_page.dart';

class RegisterPage extends StatefulWidget {
  const RegisterPage({super.key});

  @override
  State<RegisterPage> createState() => _RegisterPageState();
}

class _RegisterPageState extends State<RegisterPage> {

  bool _isPasswordVisible = false;

  // CONTROLLER
  final usernameController = TextEditingController();
  final emailController = TextEditingController();
  final passwordController = TextEditingController();

  // REGISTER FUNCTION
  Future<void> register() async {

    try {

      var response = await http.post(
        Uri.parse("http://172.26.211.183/api_byconvert/register.php"),
        body: {
          "name": usernameController.text,
          "email": emailController.text,
          "password": passwordController.text,
        },
      );

      var data = jsonDecode(response.body);

      if (data['success'] == true) {

        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(
            content: Text("Register berhasil"),
          ),
        );

        // pindah ke login
        Navigator.pushReplacement(
          context,
          MaterialPageRoute(
            builder: (context) => const LoginPage(),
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
            top: 60,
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

                padding: const EdgeInsets.symmetric(
                  horizontal: 30,
                  vertical: 40,
                ),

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

                    // USERNAME
                    _buildLabel("Username"),

                    _buildTextField(
                      hint: "User1234",
                      icon: Icons.person_outline,
                      controller: usernameController,
                    ),

                    const SizedBox(height: 20),

                    // EMAIL
                    _buildLabel("Email Akun"),

                    _buildTextField(
                      hint: "Gmail",
                      icon: Icons.email_outlined,
                      controller: emailController,
                    ),

                    const SizedBox(height: 20),

                    // PASSWORD
                    _buildLabel("Password"),

                    _buildTextField(
                      hint: "*****",
                      icon: Icons.lock_outline,
                      isPassword: true,
                      controller: passwordController,
                    ),

                    const SizedBox(height: 40),

                    // BUTTON REGISTER
                    SizedBox(
                      width: double.infinity,
                      height: 55,

                      child: ElevatedButton(

                        onPressed: register,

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

                    // LINK LOGIN
                    Center(
                      child: RichText(
                        text: TextSpan(
                          text: "Sudah punya akun? ",
                          style: const TextStyle(
                            color: Colors.black54,
                            fontSize: 14,
                          ),

                          children: [

                            TextSpan(
                              text: "Login",
                              style: const TextStyle(
                                color: Color(0xFF4A90E2),
                                fontWeight: FontWeight.bold,
                              ),

                              recognizer: TapGestureRecognizer()
                                ..onTap = () {
                                  Navigator.pushReplacement(
                                    context,
                                    MaterialPageRoute(
                                      builder: (context) =>
                                          const LoginPage(),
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

  // LABEL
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
        hintStyle: const TextStyle(color: Colors.black26),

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
                    _isPasswordVisible = !_isPasswordVisible;
                  });
                },
              )
            : null,

        enabledBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(12),
          borderSide: const BorderSide(color: Colors.black12),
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