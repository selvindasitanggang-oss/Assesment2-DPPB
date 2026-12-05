import 'package:flutter/material.dart';

import 'beranda_page.dart';
import 'tarif_page.dart';
import 'setoran_page.dart';
import 'data_sampah.dart';

class DashboardPage extends StatefulWidget {
  final String namaPetugas;

  const DashboardPage({super.key, required this.namaPetugas});

  @override
  State<DashboardPage> createState() => _DashboardPageState();
}

class _DashboardPageState extends State<DashboardPage> {
  int selectedIndex = 0;

  @override
  Widget build(BuildContext context) {
    final List<Widget> halaman = [
      BerandaPage(namaPetugas: widget.namaPetugas),
      const TarifPage(),

    ];

    final List<String> judul = [
      'Bandung EcoBank',
      'Tarif Sampah',
      'Setoran Sampah',
    ];

    return Scaffold(
      appBar: AppBar(
        title: Text(
          judul[selectedIndex],
          style: const TextStyle(fontWeight: FontWeight.bold),
        ),
        backgroundColor: const Color.fromARGB(255, 65, 195, 251),
        foregroundColor: Colors.white,
      ),
      body: halaman[selectedIndex],
      bottomNavigationBar: BottomNavigationBar(
        currentIndex: selectedIndex,
        onTap: (index) {
          setState(() {
            selectedIndex = index;
          });
        },
        selectedItemColor: const Color.fromARGB(255, 73, 141, 193),
        unselectedItemColor: Colors.grey,
        items: const [
          BottomNavigationBarItem(icon: Icon(Icons.home), label: 'Beranda'),
          BottomNavigationBarItem(
            icon: Icon(Icons.price_change),
            label: 'Tarif',
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.home),
            label: 'Setoran',
          ),
        ],
      ),
    );
  }
}
