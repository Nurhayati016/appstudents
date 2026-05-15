import 'package:flutter/material.dart';
import 'package:appstudents/detail_screen.dart';

class HomeScreen extends StatelessWidget {
  final List<Map<String, String>> daftarMahasiswa;

  const HomeScreen({super.key, required this.daftarMahasiswa});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text(
          '🎓 StudentApp',
          style: TextStyle(fontWeight: FontWeight.bold),
        ),
        backgroundColor: Color(0xFF0D47A1),
        foregroundColor: Color(0xFF00BCD4),
      ),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // ── Judul bagian statistik ──
            const Text(
              'Ringkasan Data',
              style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 12),

            // ── Dua kartu statistik berdampingan (Row) ──
            Row(
              children: [
                Expanded(
                  child: _buildStatCard(
                    label: 'Total Mahasiswa',
                    value: '${daftarMahasiswa.length}',
                    icon: Icons.groups,
                    color: Color(0xFF0D47A1),
                  ),
                ),
                const SizedBox(width: 12),
                Expanded(
                  child: _buildStatCard(
                    label: 'Status Aktif',
                    value: '${daftarMahasiswa.length}',
                    icon: Icons.check_circle,
                    color: Color(0xFF0D47A1),
                  ),
                ),
              ],
            ),
            const SizedBox(height: 24),

            // ── Judul daftar mahasiswa ──
            const Text(
              'Daftar Mahasiswa',
              style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 12),

            // ── ListView ──
            // Expanded wajib di sini agar ListView mengisi sisa ruang
            Expanded(
              child: ListView.builder(
                itemCount: daftarMahasiswa.length,
                itemBuilder: (context, index) {
                  final mhs = daftarMahasiswa[index];
                  return _buildMahasiswaCard(
                    context: context,
                    nama: mhs['nama']!,
                    nim: mhs['nim']!,
                    jurusan: mhs['jurusan']!,
                    index: index,
                    mahasiswa: mhs,
                  );
                },
              ),
            ),
          ],
        ),
      ),
    );
  }

  // ── Kartu Statistik ──────────────────────────────
  Widget _buildStatCard({
    required String label,
    required String value,
    required IconData icon,
    required Color color,
  }) {
    return Card(
      color: color,
      elevation: 2,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
      child: Padding(
        padding: const EdgeInsets.all(20.0),
        child: Column(
          children: [
            Icon(icon, color: Colors.white, size: 32),
            const SizedBox(height: 12),
            Text(
              value,
              style: const TextStyle(
                fontSize: 28,
                fontWeight: FontWeight.bold,
                color: Colors.white,
              ),
            ),
            const SizedBox(height: 6),
            Text(
              label,
              style: const TextStyle(fontSize: 14, color: Colors.white70),
              textAlign: TextAlign.center,
            ),
          ],
        ),
      ),
    );
  }

  // ── Item Daftar Mahasiswa ─────────────────────────
  Widget _buildMahasiswaCard({
    required BuildContext context,
    required String nama,
    required String nim,
    required String jurusan,
    required int index,
    required Map<String, String> mahasiswa,
  }) {
    // Warna avatar berganti-ganti berdasarkan indeks
    final colors = [
      Color(0xFF0D47A1),
      Colors.orange,
      Colors.green,
      Colors.purple,
      const Color.fromARGB(255, 59, 122, 238),
    ];

    return Card(
      margin: const EdgeInsets.only(bottom: 8),
      child: ListTile(
        leading: CircleAvatar(
          backgroundColor: colors[index % colors.length],
          child: Text(
            nama[0], // huruf pertama nama
            style: const TextStyle(
              color: Color.fromARGB(255, 22, 21, 21),
              fontWeight: FontWeight.bold,
            ),
          ),
        ),
        title: Text(nama, style: const TextStyle(fontWeight: FontWeight.w600)),
        subtitle: Text('NIM: $nim  ·  $jurusan'),
        trailing: const Icon(Icons.arrow_forward_ios, size: 14),
        onTap: () {
          // Navigate ke detail screen
          Navigator.push(
            context,
            MaterialPageRoute(
              builder: (context) =>
                  DetailScreen(mahasiswa: mahasiswa, index: index),
            ),
          );
        },
      ),
    );
  }
}
