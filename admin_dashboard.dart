import 'package:flutter/material.dart';
import 'models.dart';
import 'storage_service.dart';

class AdminDashboard extends StatefulWidget {
  const AdminDashboard({super.key});

  @override
  State<AdminDashboard> createState() => _AdminDashboardState();
}

class _AdminDashboardState extends State<AdminDashboard> {
  List<Pengaduan> allPengaduan = [];
  bool isLoading = true;
  String filterType = 'semua'; // 'semua', 'tanggal', 'bulan', 'kategori'

  @override
  void initState() {
    super.initState();
    _loadPengaduan();
  }

  Future<void> _loadPengaduan() async {
    final data = await StorageService.loadPengaduan();
    setState(() {
      allPengaduan = data;
      isLoading = false;
    });
  }

  @override
  Widget build(BuildContext context) {
    if (isLoading) {
      return Scaffold(
        body: Container(
          decoration: BoxDecoration(
            gradient: LinearGradient(
              begin: Alignment.topCenter,
              end: Alignment.bottomCenter,
              colors: [
                Colors.white,
                const Color(0xFFFFD700).withOpacity(0.05),
              ],
            ),
          ),
          child: const Center(
            child: CircularProgressIndicator(
              valueColor: AlwaysStoppedAnimation<Color>(Color(0xFFFFD700)),
            ),
          ),
        ),
      );
    }

    // Hitung statistik dari semua pengaduan
    int totalPengaduan = allPengaduan.length;
    int belumDikerjakan = allPengaduan.where((p) => p.status == 'belum dikerjakan').length;
    int diproses = allPengaduan.where((p) => p.status == 'diproses').length;
    int selesai = allPengaduan.where((p) => p.status == 'selesai').length;

    return Scaffold(
      appBar: AppBar(
        title: const Text('Dashboard Admin'),
        backgroundColor: const Color(0xFFFFD700),
        elevation: 8,
        shadowColor: const Color(0xFFFFD700).withOpacity(0.3),
        actions: [
          IconButton(
            icon: const Icon(Icons.logout),
            onPressed: () {
              Navigator.of(context).pushNamedAndRemoveUntil(
                '/',
                (route) => false,
              );
            },
          ),
        ],
      ),
      body: Container(
        decoration: BoxDecoration(
          gradient: LinearGradient(
            begin: Alignment.topCenter,
            end: Alignment.bottomCenter,
            colors: [
              Colors.white,
              const Color(0xFFFFD700).withOpacity(0.05),
            ],
          ),
        ),
        child: SingleChildScrollView(
          padding: const EdgeInsets.all(16),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // Header Card
              Card(
                color: const Color(0xFFFFD700).withOpacity(0.1),
                elevation: 8,
                shadowColor: const Color(0xFFFFD700).withOpacity(0.2),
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
                            Icons.admin_panel_settings,
                            color: const Color(0xFFFFD700),
                            size: 28,
                          ),
                          const SizedBox(width: 12),
                          Text(
                            'Selamat Datang Admin',
                            style: TextStyle(
                              fontSize: 20,
                              fontWeight: FontWeight.bold,
                              color: Colors.black87,
                            ),
                          ),
                        ],
                      ),
                      const SizedBox(height: 8),
                      Text(
                        'Kelola dan monitor semua pengaduan pengguna',
                        style: TextStyle(
                          fontSize: 14,
                          color: Colors.black87,
                        ),
                      ),
                    ],
                  ),
                ),
              ),
              const SizedBox(height: 24),

              // Stats Cards
              Row(
                children: [
                  Expanded(
                    child: _buildStatCard(
                      title: 'Total Pengaduan',
                      value: totalPengaduan.toString(),
                      icon: Icons.assessment,
                      color: Colors.blue,
                    ),
                  ),
                  const SizedBox(width: 12),
                  Expanded(
                    child: _buildStatCard(
                      title: 'Belum Dikerjakan',
                      value: belumDikerjakan.toString(),
                      icon: Icons.visibility,
                      color: const Color.fromRGBO(158, 158, 158, 1),
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 12),
              Row(
                children: [
                  Expanded(
                    child: _buildStatCard(
                      title: 'Diproses',
                      value: diproses.toString(),
                      icon: Icons.cancel,
                      color: Colors.orange,
                    ),
                  ),
                  const SizedBox(width: 12),
                  Expanded(
                    child: _buildStatCard(
                      title: 'Selesai',
                      value: selesai.toString(),
                      icon: Icons.check_circle,
                      color: Colors.green,
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 24),

              // Menu Section with Filter
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Container(
                    padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
                    decoration: BoxDecoration(
                      color: const Color(0xFFFFD700).withOpacity(0.1),
                      borderRadius: BorderRadius.circular(20),
                    ),
                    child: Text(
                      'Riwayat Semua Pengaduan',
                      style: TextStyle(
                        fontSize: 16,
                        fontWeight: FontWeight.bold,
                        color: Colors.black87,
                      ),
                    ),
                  ),
                  // Filter Dropdown
                  Container(
                    padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 4),
                    decoration: BoxDecoration(
                      color: Colors.white,
                      borderRadius: BorderRadius.circular(20),
                      border: Border.all(
                        color: const Color(0xFFFFD700).withOpacity(0.3),
                        width: 1.5,
                      ),
                      boxShadow: [
                        BoxShadow(
                          color: const Color(0xFFFFD700).withOpacity(0.1),
                          blurRadius: 8,
                          offset: const Offset(0, 2),
                        ),
                      ],
                    ),
                    child: DropdownButton<String>(
                      value: filterType,
                      underline: const SizedBox(),
                      icon: const Icon(Icons.filter_list, color: Color(0xFFFFD700)),
                      style: const TextStyle(
                        fontSize: 13,
                        fontWeight: FontWeight.w600,
                        color: Colors.black87,
                      ),
                      onChanged: (String? newValue) {
                        if (newValue != null) {
                          setState(() {
                            filterType = newValue;
                          });
                        }
                      },
                      items: const [
                        DropdownMenuItem<String>(
                          value: 'semua',
                          child: Text('Semua Pengaduan'),
                        ),
                        DropdownMenuItem<String>(
                          value: 'tanggal',
                          child: Text('Per Tanggal'),
                        ),
                        DropdownMenuItem<String>(
                          value: 'bulan',
                          child: Text('Per Bulan'),
                        ),
                        DropdownMenuItem<String>(
                          value: 'kategori',
                          child: Text('Per Kategori'),
                        ),
                      ],
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 16),

              // Conditional Display based on filter type
              if (filterType == 'semua')
                _buildAllPengaduanList()
              else if (filterType == 'tanggal')
                _buildPengaduanByDate()
              else if (filterType == 'bulan')
                _buildPengaduanByMonth()
              else if (filterType == 'kategori')
                _buildPengaduanByCategory(),
              const SizedBox(height: 24),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildAllPengaduanList() {
    // Daftar Pengaduan
    if (allPengaduan.isEmpty)
      return Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Container(
              padding: const EdgeInsets.all(30),
              decoration: BoxDecoration(
                shape: BoxShape.circle,
                color: const Color(0xFFFFD700).withOpacity(0.1),
              ),
              child: Icon(
                Icons.folder_open,
                size: 60,
                color: const Color(0xFFFFD700),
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
      );
    else
      return ListView.builder(
        shrinkWrap: true,
        physics: const NeverScrollableScrollPhysics(),
        itemCount: allPengaduan.length,
        itemBuilder: (context, index) {
          return _buildPengaduanCard(allPengaduan[index], index);
        },
      );
  }

  Widget _buildPengaduanByDate() {
    Map<String, List<Pengaduan>> groupedByDate = {};
    for (var pengaduan in allPengaduan) {
      String formattedDate = '${pengaduan.tanggal.day}/${pengaduan.tanggal.month}/${pengaduan.tanggal.year}';
      groupedByDate.putIfAbsent(formattedDate, () => []).add(pengaduan);
    }

    if (groupedByDate.isEmpty) {
      return Center(
        child: Text(
          'Belum ada pengaduan',
          style: TextStyle(fontSize: 16, color: Colors.black54),
        ),
      );
    }

    // Sort by date descending
    var sortedDates = groupedByDate.entries.toList()
      ..sort((a, b) => DateTime.parse(b.key.split('/').reversed.join('-')).compareTo(
          DateTime.parse(a.key.split('/').reversed.join('-'))));

    return Column(
      children: sortedDates.map((entry) {
        return Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Container(
              padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
              margin: const EdgeInsets.only(bottom: 12),
              decoration: BoxDecoration(
                color: Colors.green.withOpacity(0.1),
                borderRadius: BorderRadius.circular(10),
                border: Border.all(color: Colors.green.withOpacity(0.3)),
              ),
              child: Row(
                children: [
                  Icon(Icons.calendar_today, color: Colors.green, size: 18),
                  const SizedBox(width: 8),
                  Text(
                    '${entry.key} (${entry.value.length})',
                    style: TextStyle(
                      fontSize: 14,
                      fontWeight: FontWeight.bold,
                      color: Colors.green[700],
                    ),
                  ),
                ],
              ),
            ),
            ...entry.value.asMap().entries.map((item) {
              return _buildPengaduanCard(item.value, item.key);
            }),
            const SizedBox(height: 12),
          ],
        );
      }).toList(),
    );
  }

  Widget _buildPengaduanByMonth() {
    Map<String, List<Pengaduan>> groupedByMonth = {};
    List<String> monthNames = [
      'Jan', 'Feb', 'Mar', 'Apr', 'May', 'Jun',
      'Jul', 'Aug', 'Sep', 'Oct', 'Nov', 'Dec'
    ];

    for (var pengaduan in allPengaduan) {
      String monthYear = '${monthNames[pengaduan.tanggal.month - 1]} ${pengaduan.tanggal.year}';
      groupedByMonth.putIfAbsent(monthYear, () => []).add(pengaduan);
    }

    if (groupedByMonth.isEmpty) {
      return Center(
        child: Text(
          'Belum ada pengaduan',
          style: TextStyle(fontSize: 16, color: Colors.black54),
        ),
      );
    }

    return Column(
      children: groupedByMonth.entries.map((entry) {
        return Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Container(
              padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
              margin: const EdgeInsets.only(bottom: 12),
              decoration: BoxDecoration(
                color: Colors.orange.withOpacity(0.1),
                borderRadius: BorderRadius.circular(10),
                border: Border.all(color: Colors.orange.withOpacity(0.3)),
              ),
              child: Row(
                children: [
                  Icon(Icons.event, color: Colors.orange, size: 18),
                  const SizedBox(width: 8),
                  Text(
                    '${entry.key} (${entry.value.length})',
                    style: TextStyle(
                      fontSize: 14,
                      fontWeight: FontWeight.bold,
                      color: Colors.orange[700],
                    ),
                  ),
                ],
              ),
            ),
            ...entry.value.asMap().entries.map((item) {
              return _buildPengaduanCard(item.value, item.key);
            }),
            const SizedBox(height: 12),
          ],
        );
      }).toList(),
    );
  }

  Widget _buildPengaduanByCategory() {
    Map<String, List<Pengaduan>> groupedByCategory = {};
    for (var pengaduan in allPengaduan) {
      groupedByCategory.putIfAbsent(pengaduan.kategori, () => []).add(pengaduan);
    }

    if (groupedByCategory.isEmpty) {
      return Center(
        child: Text(
          'Belum ada pengaduan',
          style: TextStyle(fontSize: 16, color: Colors.black54),
        ),
      );
    }

    return Column(
      children: groupedByCategory.entries.map((entry) {
        return Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Container(
              padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
              margin: const EdgeInsets.only(bottom: 12),
              decoration: BoxDecoration(
                color: Colors.blue.withOpacity(0.1),
                borderRadius: BorderRadius.circular(10),
                border: Border.all(color: Colors.blue.withOpacity(0.3)),
              ),
              child: Row(
                children: [
                  Icon(Icons.category, color: Colors.blue, size: 18),
                  const SizedBox(width: 8),
                  Text(
                    '${entry.key} (${entry.value.length})',
                    style: TextStyle(
                      fontSize: 14,
                      fontWeight: FontWeight.bold,
                      color: Colors.blue[700],
                    ),
                  ),
                ],
              ),
            ),
            ...entry.value.asMap().entries.map((item) {
              return _buildPengaduanCard(item.value, item.key);
            }),
            const SizedBox(height: 12),
          ],
        );
      }).toList(),
    );
  }

  Widget _buildPengaduanCard(Pengaduan pengaduan, int index) {
    return Card(
      margin: const EdgeInsets.only(bottom: 16),
      elevation: 6,
      shadowColor: const Color(0xFFFFD700).withOpacity(0.2),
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
                    '${pengaduan.nama} - ${pengaduan.kategori}',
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
                _buildDetailRow('Nama', pengaduan.nama),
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
                Container(
                  padding: const EdgeInsets.all(16),
                  decoration: BoxDecoration(
                    color: const Color(0xFFFFD700).withOpacity(0.1),
                    borderRadius: BorderRadius.circular(12),
                  ),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        'Update Status:',
                        style: TextStyle(
                          fontWeight: FontWeight.bold,
                          fontSize: 14,
                          color: Colors.black87,
                        ),
                      ),
                      const SizedBox(height: 12),
                      Row(
                        children: [
                          Expanded(
                            child: ElevatedButton(
                              onPressed: () => _updateStatus(pengaduan, 'belum dikerjakan'),
                              child: const Text('Belum Dikerjakan'),
                              style: ElevatedButton.styleFrom(
                                backgroundColor: const Color.fromRGBO(158, 158, 158, 1),
                                foregroundColor: Colors.white,
                                shape: RoundedRectangleBorder(
                                  borderRadius: BorderRadius.circular(10),
                                ),
                              ),
                            ),
                          ),
                          const SizedBox(width: 8),
                          Expanded(
                            child: ElevatedButton(
                              onPressed: () => _updateStatus(pengaduan, 'diproses'),
                              child: const Text('Diproses'),
                              style: ElevatedButton.styleFrom(
                                backgroundColor: Colors.orange,
                                foregroundColor: Colors.white,
                                shape: RoundedRectangleBorder(
                                  borderRadius: BorderRadius.circular(10),
                                ),
                              ),
                            ),
                          ),
                          const SizedBox(width: 8),
                          Expanded(
                            child: ElevatedButton(
                              onPressed: () => _updateStatus(pengaduan, 'selesai'),
                              child: const Text('Selesai'),
                              style: ElevatedButton.styleFrom(
                                backgroundColor: Colors.green,
                                foregroundColor: Colors.white,
                                shape: RoundedRectangleBorder(
                                  borderRadius: BorderRadius.circular(10),
                                ),
                              ),
                            ),
                          ),
                        ],
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildStatCard({
    required String title,
    required String value,
    required IconData icon,
    required Color color,
  }) {
    return Card(
      elevation: 8,
      shadowColor: color.withOpacity(0.3),
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(15),
      ),
      child: Container(
        padding: const EdgeInsets.all(20),
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(15),
          gradient: LinearGradient(
            begin: Alignment.topLeft,
            end: Alignment.bottomRight,
            colors: [
              Colors.white,
              color.withOpacity(0.05),
            ],
          ),
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Container(
              padding: const EdgeInsets.all(12),
              decoration: BoxDecoration(
                color: color.withOpacity(0.1),
                borderRadius: BorderRadius.circular(12),
                border: Border.all(color: color.withOpacity(0.2)),
              ),
              child: Icon(
                icon,
                color: color,
                size: 28,
              ),
            ),
            const SizedBox(height: 16),
            Text(
              value,
              style: TextStyle(
                fontSize: 28,
                fontWeight: FontWeight.bold,
                color: Colors.black87,
              ),
            ),
            const SizedBox(height: 4),
            Text(
              title,
              style: TextStyle(
                fontSize: 14,
                color: Colors.black54,
                fontWeight: FontWeight.w500,
              ),
            ),
          ],
        ),
      ),
    );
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

  String _formatTanggal(DateTime tanggal) {
    return '${tanggal.day}/${tanggal.month}/${tanggal.year} ${tanggal.hour}:${tanggal.minute.toString().padLeft(2, '0')}';
  }

  Widget _buildDetailRow(String label, String value) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          label,
          style: TextStyle(
            fontWeight: FontWeight.bold,
            color: Colors.grey[700],
          ),
        ),
        const SizedBox(height: 4),
        Text(
          value,
          style: TextStyle(
            color: Colors.grey[600],
          ),
        ),
      ],
    );
  }

  Future<void> _updateStatus(Pengaduan pengaduan, String newStatus) async {
    int index = allPengaduan.indexWhere((p) => p.kodeUnik == pengaduan.kodeUnik);
    if (index == -1) return;

    setState(() {
      allPengaduan[index] = Pengaduan(
        kodeUnik: allPengaduan[index].kodeUnik,
        nama: allPengaduan[index].nama,
        email: allPengaduan[index].email,
        noHp: allPengaduan[index].noHp,
        kategori: allPengaduan[index].kategori,
        lokasi: allPengaduan[index].lokasi,
        prioritas: allPengaduan[index].prioritas,
        deskripsi: allPengaduan[index].deskripsi,
        tanggal: allPengaduan[index].tanggal,
        status: newStatus,
      );
    });
    await StorageService.savePengaduan(allPengaduan);
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(content: Text('Status diperbarui menjadi $newStatus')),
    );
  }
}
