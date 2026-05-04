import 'package:flutter/material.dart';
// 1. Tambahkan import halaman login
import 'pages/auth/login_page.dart'; 
import 'package:flutter_native_splash/flutter_native_splash.dart';

void main() {
  WidgetsBinding widgetsBinding = WidgetsFlutterBinding.ensureInitialized();
  
  FlutterNativeSplash.preserve(widgetsBinding: widgetsBinding);
  
  runApp(const MyApp());
}

class MyApp extends StatefulWidget {
  const MyApp({super.key});

  @override
  State<MyApp> createState() => _MyAppState();
}

class _MyAppState extends State<MyApp> {
  @override
  void initState() {
    super.initState();
    initialization();
  }

  void initialization() async {
    // Memberi waktu splash screen tampil selama 2 detik
    await Future.delayed(const Duration(seconds: 2));
    
    FlutterNativeSplash.remove();
  }

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'ByConvert',
      theme: ThemeData(
        primarySwatch: Colors.orange,
      ),
      // 2. Ganti home menjadi LoginPage agar muncul pertama kali
      home: const LoginPage(), 
    );
  }
}