import 'package:flutter/material.dart';
import 'dashboard_page.dart';

class LoginPetugasPage extends StatefulWidget {
  const LoginPetugasPage({super.key});

  @override
  State<LoginPetugasPage> createState() =>
      _LoginPetugasPageState();
}

class _LoginPetugasPageState
    extends State<LoginPetugasPage> {
  final TextEditingController namaController =
      TextEditingController();

  @override
  void dispose() {
    namaController.dispose();
    super.dispose();
  }

  void masukDashboard() {
    String nama = namaController.text.trim();

    if (nama.isEmpty) {
      nama = 'Petugas Bandung';
    }

    Navigator.pushReplacement(
      context,
      MaterialPageRoute(
        builder: (context) => DashboardPage(
          namaPetugas: nama,
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Center(
        child: SingleChildScrollView(
          padding: const EdgeInsets.all(25),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              const Icon(
                Icons.home,
                size: 100,
                color: Color.fromARGB(255, 8, 126, 205),
              ),
              const SizedBox(height: 15),
              const Text(
                'Bandung EcoBank',
                style: TextStyle(
                  fontSize: 27,
                  fontWeight: FontWeight.bold,
                  color: Color.fromARGB(255, 14, 149, 227),
                ),
              ),
              const Text(
                'Sistem Pengelolaan Bank Sampah',
                style: TextStyle(color: Colors.grey),
              ),
              const SizedBox(height: 40),
              TextField(
                controller: namaController,
                decoration: InputDecoration(
                  labelText: 'Nama Petugas',
                  hintText: 'Masukkan nama petugas',
                  prefixIcon: const Icon(Icons.person),
                  border: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(12),
                  ),
                ),
              ),
              const SizedBox(height: 25),
              SizedBox(
                width: double.infinity,
                height: 50,
                child: ElevatedButton(
                  onPressed: masukDashboard,
                  style: ElevatedButton.styleFrom(
                    backgroundColor: const Color.fromARGB(255, 73, 141, 193),
                    foregroundColor: Colors.white,
                  ),
                  child: const Text(
                    'Masuk Dashboard',
                    style: TextStyle(fontSize: 16),
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
