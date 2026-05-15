import 'package:flutter/material.dart';

class ProfileScreen extends StatelessWidget {
  const ProfileScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text(
          '👤 Profil',
          style: TextStyle(fontWeight: FontWeight.bold),
        ),
        backgroundColor: Color.fromARGB(255, 67, 139, 247),
        foregroundColor: const Color.fromARGB(255, 10, 9, 9),
      ),
      body: SingleChildScrollView(
        child: Column(
          children: [
            // ── Header Biru ───────────────────────────
            Container(
              width: double.infinity,
              color: Color(0xFF0D47A1),
              padding: const EdgeInsets.all(32),
              child: const Column(
                children: [
                  CircleAvatar(
                    radius: 48,
                    backgroundColor: Color.fromARGB(255, 247, 240, 240),
                    child: Icon(
                      Icons.person,
                      size: 56,
                      color: Color(0xFF0D47A1),
                    ),
                  ),
                  SizedBox(height: 12),
                  Text(
                    'Nurhayati',
                    style: TextStyle(
                      color: Color.fromARGB(255, 32, 30, 30),
                      fontSize: 22,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  SizedBox(height: 4),
                  Text(
                    'Akun Mahasiswa',
                    style: TextStyle(
                      color: Color.fromARGB(179, 17, 16, 16),
                      fontSize: 14,
                    ),
                  ),
                ],
              ),
            ),
            // ── Daftar Info ──────────────────────────
            Padding(
              padding: const EdgeInsets.all(16),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const Text(
                    'Informasi Akun',
                    style: TextStyle(
                      fontSize: 16,
                      fontWeight: FontWeight.bold,
                      color: Color.fromARGB(255, 22, 21, 21),
                    ),
                  ),
                  const SizedBox(height: 12),

                  _buildInfoTile(
                    icon: Icons.email,
                    label: 'Email',
                    value: 'nurhayatihayatii@gmail.com',
                  ),
                  _buildInfoTile(
                    icon: Icons.location_on,
                    label: 'Lokasi',
                    value: 'Sigli, Jln.Keuniree,Aceh',
                  ),
                  _buildInfoTile(
                    icon: Icons.school,
                    label: 'Departemen',
                    value: 'Teknik Informatika',
                  ),
                  _buildInfoTile(
                    icon: Icons.phone,
                    label: 'Telepon',
                    value: '0822-1113-5048',
                  ),
                  _buildInfoTile(
                    icon: Icons.message,
                    label: 'Instagram',
                    value: '_nurhayati__ti',
                  ),
                  _buildInfoTile(
                    icon: Icons.tiktok,
                    label: 'Tiktok',
                    value: '@hayati_ti16',
                  ),

                  const SizedBox(height: 24),
                  const Divider(),
                  const SizedBox(height: 12),

                  // ── Tombol Keluar ────────────────────
                  SizedBox(
                    width: double.infinity,
                    child: ElevatedButton.icon(
                      onPressed: () {
                        showDialog(
                          context: context,
                          builder: (ctx) => AlertDialog(
                            title: const Text('Konfirmasi Keluar'),
                            content: const Text('Yakin ingin keluar?'),
                            actions: [
                              TextButton(
                                onPressed: () => Navigator.pop(ctx),
                                child: const Text('Batal'),
                              ),
                              ElevatedButton(
                                onPressed: () => Navigator.pop(ctx),
                                style: ElevatedButton.styleFrom(
                                  backgroundColor: Colors.red,
                                  foregroundColor: const Color.fromARGB(
                                    255,
                                    247,
                                    243,
                                    243,
                                  ),
                                ),
                                child: const Text('Keluar'),
                              ),
                            ],
                          ),
                        );
                      },
                      icon: const Icon(Icons.logout),
                      label: const Text('Keluar'),
                      style: ElevatedButton.styleFrom(
                        backgroundColor: Colors.red,
                        foregroundColor: const Color.fromARGB(
                          255,
                          247,
                          243,
                          243,
                        ),
                        padding: const EdgeInsets.symmetric(vertical: 12),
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

  // ── Helper: baris informasi profil ──────────────────
  Widget _buildInfoTile({
    required IconData icon,
    required String label,
    required String value,
  }) {
    return Card(
      margin: const EdgeInsets.only(bottom: 8),
      child: ListTile(
        leading: CircleAvatar(
          backgroundColor: const Color.fromARGB(255, 236, 234, 234),
          child: Icon(icon, color: Color(0xFF0D47A1)),
        ),
        title: Text(
          label,
          style: const TextStyle(
            fontSize: 12,
            color: Color.fromARGB(255, 99, 97, 97),
          ),
        ),
        subtitle: Text(
          value,
          style: const TextStyle(fontSize: 15, fontWeight: FontWeight.w500),
        ),
      ),
    );
  }
}
