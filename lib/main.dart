import 'package:flutter/material.dart';

import 'login_petugas_page.dart';

void main() {
  runApp(const EcoBankApp());
}

class EcoBankApp extends StatelessWidget {
  const EcoBankApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Bandung EcoBank',
      theme: ThemeData(
        primarySwatch: Colors.blue,
        scaffoldBackgroundColor: const Color(0xFFF5F8F5),
        useMaterial3: true,
      ),
      home: const LoginPetugasPage(),
    );
  }
}
