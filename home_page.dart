import 'package:flutter/material.dart';
import 'pengaduan.dart';
import 'histori.dart';
import 'models.dart';
import 'storage_service.dart';

class HomePage extends StatefulWidget {
  const HomePage({super.key});

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  List<Pengaduan> daftarPengaduan = [];
  bool isLoading = true;

  @override
  void initState() {
    super.initState();
    _loadPengaduan();
  }

  Future<void> _loadPengaduan() async {
    final data = await StorageService.loadPengaduan();
    setState(() {
      daftarPengaduan = data;
      isLoading = false;
    });
  }

  void _tambahPengaduan(Pengaduan pengaduan) {
    setState(() {
      daftarPengaduan.add(pengaduan);
    });
    // Simpan ke storage
    StorageService.savePengaduan(daftarPengaduan);
  }

  @override
  Widget build(BuildContext context) {
    if (isLoading) {
      return const Scaffold(
        body: Center(
          child: CircularProgressIndicator(),
        ),
      );
    }

    return DefaultTabController(
      length: 2,
      child: Scaffold(
        appBar: AppBar(
          title: const Text(
            'Sarana Pengaduan Sekolah',
            style: TextStyle(
              fontWeight: FontWeight.bold,
              letterSpacing: 1.0,
            ),
          ),
          backgroundColor: Color(0xFFFFD700),
          elevation: 4,
          shadowColor: Color(0xFFFFD700).withOpacity(0.3),
          actions: [
            IconButton(
              icon: const Icon(Icons.logout, color: Colors.black87),
              tooltip: 'Logout',
              onPressed: () {
                Navigator.of(context).pushNamedAndRemoveUntil(
                  '/',
                  (route) => false,
                );
              },
            ),
          ],
          bottom: TabBar(
            indicatorColor: Colors.black87,
            indicatorWeight: 4,
            labelColor: Colors.black87,
            unselectedLabelColor: Colors.black54,
            tabs: const [
              Tab(
                icon: Icon(Icons.edit_note, size: 28),
                text: 'Buat Pengaduan',
              ),
              Tab(
                icon: Icon(Icons.history, size: 28),
                text: 'Histori Pengaduan',
              ),
            ],
          ),
        ),
        body: Container(
          decoration: BoxDecoration(
            gradient: LinearGradient(
              begin: Alignment.topCenter,
              end: Alignment.bottomCenter,
              colors: [
                Colors.white,
                Color(0xFFFFD700).withOpacity(0.05),
              ],
            ),
          ),
          child: TabBarView(
            children: [
              // Tab 1: Buat Pengaduan
              PengaduanPage(
                onPengaduanSubmit: _tambahPengaduan,
              ),
              // Tab 2: Histori Pengaduan
              HistoriPage(
                daftarPengaduan: daftarPengaduan,
              ),
            ],
          ),
        ),
      ),
    );
  }
}
