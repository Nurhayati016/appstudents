import 'package:flutter/material.dart';

class DetailScreen extends StatelessWidget {
  final Map<String, String> mahasiswa;
  final int index;

  const DetailScreen({super.key, required this.mahasiswa, required this.index});

  @override
  Widget build(BuildContext context) {
    // Warna avatar
    final colors = [
      Color(0xFF0D47A1),
      const Color.fromARGB(255, 255, 140, 0),
      const Color.fromARGB(255, 0, 200, 0),
      const Color.fromARGB(255, 128, 0, 128),
      const Color.fromARGB(255, 59, 122, 238),
    ];

    return Scaffold(
      appBar: AppBar(
        title: const Text(
          '👤 Detail Mahasiswa',
          style: TextStyle(fontWeight: FontWeight.bold),
        ),
        backgroundColor: Color.fromARGB(255, 67, 139, 247),
        foregroundColor: const Color.fromARGB(255, 37, 31, 31),
      ),
      body: SingleChildScrollView(
        child: Column(
          children: [
            // ── Header dengan Avatar ──
            Container(
              width: double.infinity,
              color: Color(0xFF0D47A1),
              padding: const EdgeInsets.symmetric(vertical: 32, horizontal: 16),
              child: Column(
                children: [
                  CircleAvatar(
                    radius: 60,
                    backgroundColor: colors[index % colors.length],
                    child: Text(
                      mahasiswa['nama']![0].toUpperCase(),
                      style: const TextStyle(
                        fontSize: 48,
                        fontWeight: FontWeight.bold,
                        color: Colors.white,
                      ),
                    ),
                  ),
                  const SizedBox(height: 16),
                  Text(
                    mahasiswa['nama'] ?? '-',
                    style: const TextStyle(
                      fontSize: 24,
                      fontWeight: FontWeight.bold,
                      color: Colors.black87,
                    ),
                  ),
                  const SizedBox(height: 4),
                  Text(
                    mahasiswa['jurusan'] ?? '-',
                    style: const TextStyle(fontSize: 14, color: Colors.black54),
                  ),
                ],
              ),
            ),

            // ── Detail Info ──
            Padding(
              padding: const EdgeInsets.all(24),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const Text(
                    'Informasi Lengkap',
                    style: TextStyle(
                      fontSize: 18,
                      fontWeight: FontWeight.bold,
                      color: Colors.black87,
                    ),
                  ),
                  const SizedBox(height: 16),

                  // NIM
                  _buildDetailTile(
                    icon: Icons.badge,
                    label: 'NIM',
                    value: mahasiswa['nim'] ?? '-',
                  ),

                  // Nama
                  _buildDetailTile(
                    icon: Icons.person,
                    label: 'Nama Lengkap',
                    value: mahasiswa['nama'] ?? '-',
                  ),

                  // Jurusan
                  _buildDetailTile(
                    icon: Icons.school,
                    label: 'Jurusan',
                    value: mahasiswa['jurusan'] ?? '-',
                  ),

                  // Email (jika ada)
                  if (mahasiswa['email'] != null &&
                      mahasiswa['email']!.isNotEmpty)
                    _buildDetailTile(
                      icon: Icons.email,
                      label: 'Email',
                      value: mahasiswa['email'] ?? '-',
                    ),

                  // Telepon (jika ada)
                  if (mahasiswa['telepon'] != null &&
                      mahasiswa['telepon']!.isNotEmpty)
                    _buildDetailTile(
                      icon: Icons.phone,
                      label: 'No. Telepon',
                      value: mahasiswa['telepon'] ?? '-',
                    ),

                  const SizedBox(height: 24),

                  // Tombol Kembali
                  SizedBox(
                    width: double.infinity,
                    child: ElevatedButton.icon(
                      onPressed: () => Navigator.pop(context),
                      icon: const Icon(Icons.arrow_back),
                      label: const Text('Kembali'),
                      style: ElevatedButton.styleFrom(
                        backgroundColor: Color(0xFF0D47A1),
                        foregroundColor: Colors.black87,
                        padding: const EdgeInsets.symmetric(vertical: 14),
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildDetailTile({
    required IconData icon,
    required String label,
    required String value,
  }) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 16),
      child: Container(
        decoration: BoxDecoration(
          border: Border.all(color: Colors.grey.shade300),
          borderRadius: BorderRadius.circular(8),
        ),
        child: ListTile(
          leading: Icon(icon, color: Color(0xFF0D47A1)),
          title: Text(
            label,
            style: const TextStyle(
              fontSize: 12,
              fontWeight: FontWeight.w600,
              color: Colors.grey,
            ),
          ),
          subtitle: Text(
            value,
            style: const TextStyle(
              fontSize: 16,
              fontWeight: FontWeight.w500,
              color: Colors.black87,
            ),
          ),
        ),
      ),
    );
  }
}
