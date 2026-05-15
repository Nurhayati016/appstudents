import 'package:flutter/material.dart';
import 'package:appstudents/home_screen.dart';
import 'package:appstudents/form_screen.dart';
import 'package:appstudents/profile_screen.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Aplikasi Rekan Data Mahasiswa',
      debugShowCheckedModeBanner: false, // hapus banner DEBUG
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(seedColor: Color(0xFF0D47A1)),
        useMaterial3: true,
      ),
      home: const MainHome(),
    );
  }
}

// buat class baru MainWrapper
class MainHome extends StatefulWidget {
  const MainHome({super.key});

  State<MainHome> createState() => _MainHomeState();
}

// buat class baru _MainHomeState
class _MainHomeState extends State<MainHome> {
  // Simpan halaman mana yang sedang aktif
  // 0 = Home, 1 = Form, 2 = Profil
  int _selectedIndex = 0;

  // Data mahasiswa yang dapat diubah
  List<Map<String, String>> _daftarMahasiswa = [
    {
      'nama': 'Nurhayati',
      'nim': '23105111148',
      'jurusan': 'Teknik Informatika',
    },
    {'nama': 'Munira', 'nim': '23105111092', 'jurusan': 'Teknik Informatika'},
    {
      'nama': 'Alfisyahrina',
      'nim': '23105111145',
      'jurusan': 'Teknik Informatika',
    },
    {'nama': 'Munira', 'nim': '23105111091', 'jurusan': 'Teknik Informatika'},
    {
      'nama': 'Dina Akmalia',
      'nim': '23105111100',
      'jurusan': 'Teknik Informatika',
    },
    {'nama': 'Nurdiana', 'nim': '23105111143', 'jurusan': 'Teknik Informatika'},
  ];

  // Method untuk tambah mahasiswa baru
  void _tambahMahasiswa(Map<String, String> mahasiswa) {
    setState(() {
      _daftarMahasiswa.add(mahasiswa);
      print('✅ Mahasiswa ditambahkan: ${mahasiswa['nama']}');
      print('📊 Total mahasiswa sekarang: ${_daftarMahasiswa.length}');
    });
  }

  // Method untuk membangun pages dengan data terbaru
  List<Widget> _buildPages() {
    return [
      HomeScreen(daftarMahasiswa: _daftarMahasiswa),
      FormScreen(onTambahMahasiswa: _tambahMahasiswa),
      ProfileScreen(),
    ];
  }

  // Fungsi ini dipanggil ketika pengguna mengetuk ikon navigasi
  void _onItemTapped(int index) {
    setState(() {
      _selectedIndex = index; // update → Flutter rebuild UI
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      // Tampilkan halaman sesuai indeks aktif
      // _buildPages() dipanggil setiap build untuk memastikan data terbaru
      body: _buildPages()[_selectedIndex],

      // BottomNavigationBar
      bottomNavigationBar: BottomNavigationBar(
        currentIndex: _selectedIndex,
        onTap: _onItemTapped,
        selectedItemColor: Color(0xFF0D47A1),
        unselectedItemColor: Color(0xFF00BCD4),
        items: const [
          BottomNavigationBarItem(icon: Icon(Icons.home), label: 'Home'),
          BottomNavigationBarItem(icon: Icon(Icons.edit_note), label: 'Daftar'),
          BottomNavigationBarItem(icon: Icon(Icons.person), label: 'Profil'),
        ],
      ),
    );
  }
}
