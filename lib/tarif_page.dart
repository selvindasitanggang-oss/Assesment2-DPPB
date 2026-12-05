import 'package:flutter/material.dart';

import 'data_sampah.dart';

class TarifPage extends StatelessWidget {
  const TarifPage({super.key});

  IconData getIcon(String kategori) {
    switch (kategori) {
      case 'Plastik':
        return Icons.local_drink;
      case 'Kertas':
        return Icons.description;
      case 'Logam':
        return Icons.hardware;
      case 'Kaca':
        return Icons.wine_bar;
      default:
        return Icons.delete;
    }
  }

  @override
  Widget build(BuildContext context) {
    return ListView.separated(
      padding: const EdgeInsets.all(16),
      itemCount: daftarTarif.length,
      separatorBuilder: (context, index) => const Divider(height: 15),
      itemBuilder: (context, index) {
        final item = daftarTarif[index];

        return Card(
          elevation: 2,
          child: ListTile(
            contentPadding: const EdgeInsets.all(12),
            leading: CircleAvatar(
              backgroundColor: Colors.green.shade100,
              child: Icon(getIcon(item['kategori']!), color: Colors.blue),
            ),
            title: Text(
              item['jenis']!,
              style: const TextStyle(fontWeight: FontWeight.bold),
            ),
            subtitle: Text('Kategori: ${item['kategori']}'),
            trailing: Text(
              item['harga']!,
              style: const TextStyle(
                color: Colors.blue,
                fontWeight: FontWeight.bold,
              ),
            ),
          ),
        );
      },
    );
  }
}
