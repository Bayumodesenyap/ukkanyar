import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'models.dart';

class HistoriPage extends StatefulWidget {
  final List<Pengaduan> daftarPengaduan;

  const HistoriPage({
    super.key,
    required this.daftarPengaduan,
  });

  @override
  State<HistoriPage> createState() => _HistoriPageState();
}

class _HistoriPageState extends State<HistoriPage> {
  late List<Pengaduan> _filteredPengaduan;
  final TextEditingController _searchController = TextEditingController();

  @override
  void initState() {
    super.initState();
    _filteredPengaduan = widget.daftarPengaduan;
    _searchController.addListener(_filterPengaduan);
  }

  @override
  void dispose() {
    _searchController.dispose();
    super.dispose();
  }

  void _filterPengaduan() {
    final query = _searchController.text;
    setState(() {
      if (query.isEmpty) {
        _filteredPengaduan = widget.daftarPengaduan;
      } else {
        _filteredPengaduan = widget.daftarPengaduan
            .where((p) => p.kodeUnik.toLowerCase() == query.toLowerCase())
            .toList();
      }
    });
  }

  Color _getStatusColor(String status) {
    switch (status) {
      case 'belum dikerjakan':
        return Colors.grey;
      case 'diproses':
        return Colors.orange;
      case 'selesai':
        return Colors.green;
      default:
        return Colors.grey;
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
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
        child: SingleChildScrollView(
          padding: const EdgeInsets.all(16),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // Header Info
              Card(
                color: Color(0xFFFFD700).withOpacity(0.1),
                elevation: 8,
                shadowColor: Color(0xFFFFD700).withOpacity(0.2),
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(15),
                ),
                child: Padding(
                  padding: const EdgeInsets.all(20),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Row(
                        children: [
                          Icon(
                            Icons.history,
                            color: Color(0xFFFFD700),
                            size: 28,
                          ),
                          const SizedBox(width: 12),
                          Text(
                            'Histori Pengaduan Anda',
                            style: TextStyle(
                              fontSize: 20,
                              fontWeight: FontWeight.bold,
                              color: Colors.black87,
                            ),
                          ),
                        ],
                      ),
                      const SizedBox(height: 12),
                      Container(
                        padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
                        decoration: BoxDecoration(
                          color: Color(0xFFFFD700).withOpacity(0.2),
                          borderRadius: BorderRadius.circular(20),
                        ),
                        child: Text(
                          'Total Pengaduan: ${_filteredPengaduan.length}',
                          style: TextStyle(
                            fontSize: 16,
                            fontWeight: FontWeight.w600,
                            color: Colors.black87,
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
              ),
              const SizedBox(height: 20),
              // Search Bar
              Container(
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(25),
                  boxShadow: [
                    BoxShadow(
                      color: Colors.black.withOpacity(0.1),
                      blurRadius: 10,
                      offset: const Offset(0, 5),
                    ),
                  ],
                ),
                child: TextField(
                  controller: _searchController,
                  decoration: InputDecoration(
                    hintText: 'Cari berdasarkan Kode Unik...',
                    hintStyle: TextStyle(color: Colors.black38),
                    border: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(25),
                      borderSide: BorderSide.none,
                    ),
                    filled: true,
                    fillColor: Colors.white,
                    prefixIcon: Icon(Icons.search, color: Color(0xFFFFD700)),
                    contentPadding: const EdgeInsets.symmetric(vertical: 16),
                  ),
                  style: const TextStyle(fontSize: 16, color: Colors.black87),
                ),
              ),
              const SizedBox(height: 24),

              // Daftar Pengaduan
              if (_filteredPengaduan.isEmpty)
                Center(
                  child: Column(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Container(
                        padding: const EdgeInsets.all(30),
                        decoration: BoxDecoration(
                          shape: BoxShape.circle,
                          color: Color(0xFFFFD700).withOpacity(0.1),
                        ),
                        child: Icon(
                          Icons.folder_open,
                          size: 60,
                          color: Color(0xFFFFD700),
                        ),
                      ),
                      const SizedBox(height: 20),
                      Text(
                        'Belum ada pengaduan',
                        style: TextStyle(
                          fontSize: 18,
                          color: Colors.black54,
                          fontWeight: FontWeight.w500,
                        ),
                      ),
                    ],
                  ),
                )
              else
                ListView.builder(
                  shrinkWrap: true,
                  physics: const NeverScrollableScrollPhysics(),
                  itemCount: _filteredPengaduan.length,
                  itemBuilder: (context, index) {
                    final pengaduan = _filteredPengaduan[index];
                    return Card(
                      margin: const EdgeInsets.only(bottom: 16),
                      elevation: 6,
                      shadowColor: Color(0xFFFFD700).withOpacity(0.2),
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(15),
                      ),
                      child: ExpansionTile(
                        title: Row(
                          children: [
                            Container(
                              padding: const EdgeInsets.all(8),
                              decoration: BoxDecoration(
                                color: _getStatusColor(pengaduan.status).withOpacity(0.1),
                                borderRadius: BorderRadius.circular(10),
                              ),
                              child: Icon(
                                Icons.report_problem,
                                color: _getStatusColor(pengaduan.status),
                                size: 24,
                              ),
                            ),
                            const SizedBox(width: 12),
                            Expanded(
                              child: Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  Text(
                                    'Kode: ${pengaduan.kodeUnik}',
                                    style: const TextStyle(
                                      fontWeight: FontWeight.bold,
                                      fontSize: 16,
                                      color: Colors.black87,
                                    ),
                                  ),
                                  const SizedBox(height: 4),
                                  Text(
                                    pengaduan.kategori,
                                    style: TextStyle(
                                      fontSize: 14,
                                      color: Colors.black54,
                                    ),
                                  ),
                                ],
                              ),
                            ),
                            Container(
                              padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
                              decoration: BoxDecoration(
                                color: _getStatusColor(pengaduan.status),
                                borderRadius: BorderRadius.circular(20),
                              ),
                              child: Text(
                                pengaduan.status,
                                style: const TextStyle(
                                  color: Colors.white,
                                  fontSize: 12,
                                  fontWeight: FontWeight.bold,
                                ),
                              ),
                            ),
                          ],
                        ),
                        subtitle: Padding(
                          padding: const EdgeInsets.only(top: 8),
                          child: Text(
                            _formatTanggal(pengaduan.tanggal),
                            style: TextStyle(fontSize: 12, color: Colors.black45),
                          ),
                        ),
                        children: [
                          Padding(
                            padding: const EdgeInsets.all(20),
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                _buildDetailRow('Kode Unik', pengaduan.kodeUnik),
                                const SizedBox(height: 12),
                                _buildDetailRow('Nama Pelapor', pengaduan.nama),
                                const SizedBox(height: 12),
                                _buildDetailRow('Email', pengaduan.email),
                                const SizedBox(height: 12),
                                _buildDetailRow('No. HP', pengaduan.noHp),
                                const SizedBox(height: 12),
                                _buildDetailRow('Kategori', pengaduan.kategori),
                                const SizedBox(height: 12),
                                _buildDetailRow('Lokasi', pengaduan.lokasi),
                                const SizedBox(height: 12),
                                _buildDetailRow('Status', pengaduan.status),
                                const SizedBox(height: 12),
                                Text(
                                  'Deskripsi:',
                                  style: TextStyle(
                                    fontWeight: FontWeight.bold,
                                    fontSize: 14,
                                    color: Colors.black87,
                                  ),
                                ),
                                const SizedBox(height: 8),
                                Container(
                                  padding: const EdgeInsets.all(12),
                                  decoration: BoxDecoration(
                                    color: Colors.grey[50],
                                    borderRadius: BorderRadius.circular(10),
                                  ),
                                  child: Text(
                                    pengaduan.deskripsi,
                                    style: const TextStyle(fontSize: 14, color: Colors.black87),
                                  ),
                                ),
                                const SizedBox(height: 16),
                                Row(
                                  mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                                  children: [
                                    ElevatedButton.icon(
                                      icon: const Icon(Icons.copy),
                                      label: const Text('Salin Kode'),
                                      style: ElevatedButton.styleFrom(
                                        backgroundColor: Color(0xFFFFD700),
                                        foregroundColor: Colors.black87,
                                        shape: RoundedRectangleBorder(
                                          borderRadius: BorderRadius.circular(10),
                                        ),
                                      ),
                                      onPressed: () {
                                        Clipboard.setData(ClipboardData(text: pengaduan.kodeUnik)).then((_) {
                                          ScaffoldMessenger.of(context).showSnackBar(
                                            SnackBar(
                                              content: Text('Kode ${pengaduan.kodeUnik} berhasil disalin'),
                                              backgroundColor: Color(0xFFFFD700),
                                              behavior: SnackBarBehavior.floating,
                                            ),
                                          );
                                        });
                                      },
                                    ),
                                    ElevatedButton.icon(
                                      icon: const Icon(Icons.share),
                                      label: const Text('Bagikan'),
                                      style: ElevatedButton.styleFrom(
                                        backgroundColor: Colors.grey[200],
                                        foregroundColor: Colors.black87,
                                        shape: RoundedRectangleBorder(
                                          borderRadius: BorderRadius.circular(10),
                                        ),
                                      ),
                                      onPressed: () {
                                        ScaffoldMessenger.of(context).showSnackBar(
                                          const SnackBar(
                                            content: Text('Fitur bagikan segera hadir'),
                                            backgroundColor: Colors.grey,
                                            behavior: SnackBarBehavior.floating,
                                          ),
                                        );
                                      },
                                    ),
                                  ],
                                ),
                              ],
                            ),
                          ),
                        ],
                      ),
                    );
                  },
                ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildDetailRow(String label, String value) {
    return Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          '$label:',
          style: const TextStyle(
            fontWeight: FontWeight.bold,
            fontSize: 13,
          ),
        ),
        const SizedBox(width: 12),
        Expanded(
          child: Text(
            value,
            style: const TextStyle(fontSize: 13),
          ),
        ),
      ],
    );
  }

  String _formatTanggal(DateTime tanggal) {
    final bulan = [
      'Jan', 'Feb', 'Mar', 'Apr', 'May', 'Jun',
      'Jul', 'Aug', 'Sep', 'Oct', 'Nov', 'Dec'
    ];
    return '${tanggal.day} ${bulan[tanggal.month - 1]} ${tanggal.year} '
        '${tanggal.hour.toString().padLeft(2, '0')}:${tanggal.minute.toString().padLeft(2, '0')}';
  }
}
