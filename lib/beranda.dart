import 'package:flutter/material.dart';

class Halaman_Utama extends StatefulWidget {
  const Halaman_Utama({super.key});

  @override
  State<Halaman_Utama> createState() => _Halaman_UtamaState();
}

class _Halaman_UtamaState extends State<Halaman_Utama> {
  final TextEditingController _namaController = TextEditingController();
  final TextEditingController _npmController = TextEditingController();
  final TextEditingController _alamatController = TextEditingController();

  final List<String> _prodiList = ['Informatika', 'Mesin', 'Sipil', 'Arsitek'];
  String? _selectedProdi;

  final List<String> _kelasList = ['5A', '5B', '5C', '5D', '5E'];
  String? _selectedKelas;

  String _jenisKelamin = 'Pria';

  @override
  void dispose() {
    _namaController.dispose();
    _npmController.dispose();
    _alamatController.dispose();
    super.dispose();
  }

  void _showModal() {
    final nama = _namaController.text.trim();
    final npm = _npmController.text.trim();
    final alamat = _alamatController.text.trim();
    final prodi = _selectedProdi ?? '-';
    final kelas = _selectedKelas ?? '-';
    final jk = _jenisKelamin;

    showDialog(
      context: context,
      builder: (_) => AlertDialog(
        title: const Text('Data Mahasiswa'),
        content: Text(
          'Nama: $nama\n'
          'NPM: $npm\n'
          'Alamat: $alamat\n'
          'Prodi: $prodi\n'
          'Kelas: $kelas\n'
          'Jenis Kelamin: $jk',
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.of(context).pop(),
            child: const Text('Tutup'),
          ),
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Beranda')),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          children: [
            // NAMA
            TextField(
              controller: _namaController,
              decoration: const InputDecoration(
                labelText: 'Nama',
                border: OutlineInputBorder(),
              ),
            ),
            const SizedBox(height: 12),

            // NPM
            TextField(
              controller: _npmController,
              decoration: const InputDecoration(
                labelText: 'NPM',
                border: OutlineInputBorder(),
              ),
            ),
            const SizedBox(height: 12),

            // KELAS
            DropdownButtonFormField<String>(
              decoration: const InputDecoration(
                labelText: 'Kelas',
                border: OutlineInputBorder(),
              ),
              value: _selectedKelas,
              items: _kelasList
                  .map((k) => DropdownMenuItem(value: k, child: Text(k)))
                  .toList(),
              onChanged: (v) => setState(() => _selectedKelas = v),
            ),
            const SizedBox(height: 12),

            // ALAMAT
            TextField(
              controller: _alamatController,
              decoration: const InputDecoration(
                labelText: 'Alamat',
                border: OutlineInputBorder(),
              ),
            ),
            const SizedBox(height: 12),

            // PRODI
            DropdownButtonFormField<String>(
              decoration: const InputDecoration(
                labelText: 'Prodi',
                border: OutlineInputBorder(),
              ),
              value: _selectedProdi,
              items: _prodiList
                  .map((p) => DropdownMenuItem(value: p, child: Text(p)))
                  .toList(),
              onChanged: (v) => setState(() => _selectedProdi = v),
            ),
            const SizedBox(height: 12),

            // JENIS KELAMIN
            Row(
              children: [
                const Text('Jenis Kelamin:'),
                const SizedBox(width: 12),
                Row(
                  children: [
                    Radio<String>(
                      value: 'Pria',
                      groupValue: _jenisKelamin,
                      onChanged: (v) => setState(() => _jenisKelamin = v!),
                    ),
                    const Text('Pria'),
                  ],
                ),
                Row(
                  children: [
                    Radio<String>(
                      value: 'Perempuan',
                      groupValue: _jenisKelamin,
                      onChanged: (v) => setState(() => _jenisKelamin = v!),
                    ),
                    const Text('Perempuan'),
                  ],
                ),
              ],
            ),

            const Spacer(),

            // BUTTON
            SizedBox(
              width: double.infinity,
              child: ElevatedButton(
                onPressed: _showModal,
                child: const Text('Submit'),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
