import 'package:flutter/material.dart';

import 'data_sampah.dart';

class SetoranPage extends StatefulWidget {
  final List<Map<String, dynamic>> setoran;
  final VoidCallback onUpdate;

  const SetoranPage({super.key, required this.setoran, required this.onUpdate});

  @override
  State<SetoranPage> createState() => _SetoranPageState();
}

class _SetoranPageState extends State<SetoranPage> {
  final TextEditingController namaController = TextEditingController();

  final TextEditingController beratController = TextEditingController();

  String jenisTerpilih = daftarTarif[0]['jenis']!;

  @override
  void dispose() {
    namaController.dispose();
    beratController.dispose();
    super.dispose();
  }

  void pilihJenisSampah() {
    showModalBottomSheet(
      context: context,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(20)),
      ),
      builder: (context) {
        return Padding(
          padding: const EdgeInsets.all(20),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const Text(
                'Pilih Jenis Sampah',
                style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
              ),
              const SizedBox(height: 15),

              ...daftarTarif.map((item) {
                return ListTile(
                  leading: const Icon(Icons.recycling, color: Colors.blue),
                  title: Text(item['jenis']!),
                  subtitle: Text(item['harga']!),
                  onTap: () {
                    setState(() {
                      jenisTerpilih = item['jenis']!;
                    });

                    Navigator.pop(context);
                  },
                );
              }),
            ],
          ),
        );
      },
    );
  }

  void simpanSetoran() {
    String nama = namaController.text.trim();

    double berat = double.tryParse(beratController.text) ?? 1.0;

    if (nama.isEmpty) {
      nama = 'Warga Bandung';
    }

    if (berat <= 0) {
      berat = 1.0;
    }

    setState(() {
      widget.setoran.add({
        'warga': nama,
        'jenis': jenisTerpilih,
        'berat': berat,
      });
    });

    widget.onUpdate();

    namaController.clear();
    beratController.clear();

    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(
        content: Text('Setoran berhasil disimpan!'),
        backgroundColor: Colors.blue,
      ),
    );
  }

  void hapusSetoran(int index) {
    showDialog(
      context: context,
      barrierDismissible: false,
      builder: (context) {
        return AlertDialog(
          title: const Text('Hapus Setoran'),
          content: const Text(
            'Apakah Anda yakin ingin menghapus data setoran ini?',
          ),
          actions: [
            TextButton(
              onPressed: () {
                Navigator.pop(context);
              },
              child: const Text('Batal'),
            ),
            ElevatedButton(
              style: ElevatedButton.styleFrom(
                backgroundColor: Colors.red,
                foregroundColor: Colors.white,
              ),
              onPressed: () {
                setState(() {
                  widget.setoran.removeAt(index);
                });

                widget.onUpdate();

                Navigator.pop(context);

                ScaffoldMessenger.of(context).showSnackBar(
                  const SnackBar(
                    content: Text('Data setoran berhasil dihapus'),
                  ),
                );
              },
              child: const Text('Hapus'),
            ),
          ],
        );
      },
    );
  }

  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView(
      padding: const EdgeInsets.all(16),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Text(
            'Form Tambah Setoran',
            style: TextStyle(fontSize: 19, fontWeight: FontWeight.bold),
          ),

          const SizedBox(height: 15),

          TextField(
            controller: namaController,
            decoration: InputDecoration(
              labelText: 'Nama Warga',
              prefixIcon: const Icon(Icons.person),
              border: OutlineInputBorder(
                borderRadius: BorderRadius.circular(12),
              ),
            ),
          ),

          const SizedBox(height: 12),
          TextField(
            controller: beratController,
            keyboardType: const TextInputType.numberWithOptions(decimal: true),
            decoration: InputDecoration(
              labelText: 'Berat Sampah (kg)',
              prefixIcon: const Icon(Icons.scale),
              border: OutlineInputBorder(
                borderRadius: BorderRadius.circular(12),
              ),
            ),
          ),

          const SizedBox(height: 12),

          SizedBox(
            width: double.infinity,
            child: OutlinedButton.icon(
              onPressed: pilihJenisSampah,
              icon: const Icon(Icons.recycling),
              label: const Text('Pilih Jenis Sampah'),
            ),
          ),

          Card(
            child: ListTile(
              leading: const Icon(Icons.check_circle, color: Colors.blue),
              title: const Text('Jenis Terpilih'),
              subtitle: Text(jenisTerpilih),
            ),
          ),

          const SizedBox(height: 12),

          SizedBox(
            width: double.infinity,
            height: 48,
            child: ElevatedButton.icon(
              onPressed: simpanSetoran,
              icon: const Icon(Icons.save),
              label: const Text('Simpan Setoran'),
              style: ElevatedButton.styleFrom(
                backgroundColor: Colors.blue,
                foregroundColor: Colors.white,
              ),
            ),
          ),

          const SizedBox(height: 25),

          const Text(
            'Daftar Setoran Warga',
            style: TextStyle(fontSize: 19, fontWeight: FontWeight.bold),
          ),

          const SizedBox(height: 10),


          ListView.separated(
            shrinkWrap: true,
            physics: const NeverScrollableScrollPhysics(),
            itemCount: widget.setoran.length,
            separatorBuilder: (context, index) => const Divider(),
            itemBuilder: (context, index) {
              final item = widget.setoran[index];

              return Card(
                child: ListTile(
                  leading: const CircleAvatar(
                    backgroundColor: Colors.blue,
                    child: Icon(Icons.recycling, color: Colors.white),
                  ),
                  title: Text(
                    item['warga'],
                    style: const TextStyle(fontWeight: FontWeight.bold),
                  ),
                  subtitle: Text(
                    '${item['jenis']}\n'
                    'Berat: ${item['berat']} kg',
                  ),
                  isThreeLine: true,
                  trailing: IconButton(
                    icon: const Icon(Icons.delete, color: Colors.red),
                    onPressed: () {
                      hapusSetoran(index);
                    },
                  ),
                ),
              );
            },
          ),
        ],
      ),
    );
  }
}
