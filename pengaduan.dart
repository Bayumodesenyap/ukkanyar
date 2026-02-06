import 'package:flutter/material.dart';
import 'models.dart';

class PengaduanPage extends StatefulWidget {
  final Function(Pengaduan)? onPengaduanSubmit;

  const PengaduanPage({
    super.key,
    this.onPengaduanSubmit,
  });

  @override
  _PengaduanPageState createState() => _PengaduanPageState();
}

class _PengaduanPageState extends State<PengaduanPage> {
  final TextEditingController _namaController = TextEditingController();
  final TextEditingController _emailController = TextEditingController();
  final TextEditingController _noHpController = TextEditingController();
  final TextEditingController _deskripsiController = TextEditingController();

  String _kategoriPilihan = 'Kerusakan Fisik';
  String _lokasiPilihan = 'Ruang Kelas';
  String _prioritasPilihan = 'Sedang';

  final List<String> kategoriPengaduan = [
    'Kerusakan Fisik',
    'Lingkungan',
    'Fasilitas',
    'Masalah Administratif'
  ];

  final Map<String, List<String>> lokasiByKategori = {
    'Kerusakan Fisik': [
      'Ruang Kelas',
      'Toilet',
      'Meja & Kursi',
      'Pintu & Jendela',
      'Dinding & Lantai',
      'Atap',
      'Lainnya'
    ],
    'Lingkungan': [
      'Debu',
      'Bising',
      'Pencahayaan',
      'Ventilasi',
      'Kebersihan Umum',
      'Lainnya'
    ],
    'Fasilitas': [
      'Listrik',
      'Air Bersih',
      'Saluran Air',
      'Tempat Sampah',
      'Area Bermain',
      'Perpustakaan',
      'Lab Komputer',
      'Lainnya'
    ],
    'Masalah Administratif': [
      'Pungutan Tidak Jelas',
      'Kebijakan Sekolah',
      'Disiplin',
      'Pungli',
      'Lainnya'
    ]
  };

  final List<String> prioritasLaporan = ['Rendah', 'Sedang', 'Tinggi', 'Darurat'];

  void _submitPengaduan() {
    if (_namaController.text.isEmpty ||
        _emailController.text.isEmpty ||
        _noHpController.text.isEmpty ||
        _deskripsiController.text.isEmpty) {
      _showError('Semua field harus diisi');
      return;
    }

    if (!_emailController.text.contains('@')) {
      _showError('Format email tidak valid');
      return;
    }

    if (_noHpController.text.length < 10) {
      _showError('Nomor HP minimal 10 digit');
      return;
    }

    // Generate kode unik
    String kodeUnik = Pengaduan.generateKodeUnik();

    // Buat objek pengaduan
    Pengaduan pengaduan = Pengaduan(
      kodeUnik: kodeUnik,
      nama: _namaController.text,
      email: _emailController.text,
      noHp: _noHpController.text,
      kategori: _kategoriPilihan,
      lokasi: _lokasiPilihan,
      prioritas: _prioritasPilihan,
      deskripsi: _deskripsiController.text,
      tanggal: DateTime.now(),
    );

    // Panggil callback untuk menyimpan ke histori
    if (widget.onPengaduanSubmit != null) {
      widget.onPengaduanSubmit!(pengaduan);
    }

    _showSuccess(
      'Pengaduan Anda telah diterima!\n\n'
      'Kode Unik: $kodeUnik\n'
      'Nama: ${_namaController.text}\n'
      'Kategori: $_kategoriPilihan\n'
      'Lokasi: $_lokasiPilihan\n'
      'Prioritas: $_prioritasPilihan\n\n'
      'Simpan kode unik ini untuk melacak pengaduan Anda. '
      'Pengaduan akan diproses oleh Dinas Pendidikan. '
      'Anda akan menerima notifikasi melalui email dan SMS.',
    );

    // Reset form
    _namaController.clear();
    _emailController.clear();
    _noHpController.clear();
    _deskripsiController.clear();
    setState(() {
      _kategoriPilihan = 'Kerusakan Fisik';
      _lokasiPilihan = 'Ruang Kelas';
      _prioritasPilihan = 'Sedang';
    });
  }

  void _showError(String message) {
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text(message),
        backgroundColor: Colors.red,
        duration: Duration(seconds: 3),
      ),
    );
  }

  void _showSuccess(String message) {
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: Text('Pengaduan Berhasil Dikirim'),
        content: Text(message),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: Text('OK'),
          )
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: widget.onPengaduanSubmit != null
          ? null
          : AppBar(
              title: const Text('Sarana Pengaduan Sekolah'),
              backgroundColor: Colors.blueAccent,
              elevation: 8,
              shadowColor: const Color(0xFFFFD700).withOpacity(0.3),
              leading: IconButton(
                icon: const Icon(Icons.arrow_back),
                onPressed: () => Navigator.pop(context),
              ),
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
          padding: const EdgeInsets.all(20),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // Header Info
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
                            Icons.report_problem,
                            color: const Color(0xFFFFD700),
                            size: 28,
                          ),
                          const SizedBox(width: 12),
                          Text(
                            'Lapor Sarana & Prasarana Sekolah',
                            style: TextStyle(
                              fontSize: 18,
                              fontWeight: FontWeight.bold,
                              color: Colors.black87,
                            ),
                          ),
                        ],
                      ),
                      const SizedBox(height: 12),
                      Text(
                        'Laporkan masalah kerusakan fisik, lingkungan, fasilitas, '
                        'atau masalah administratif. Laporan Anda akan disampaikan ke '
                        'Dinas Pendidikan melalui portal SP4N-LAPOR!',
                        style: TextStyle(fontSize: 14, color: Colors.black87),
                      ),
                    ],
                  ),
                ),
              ),
              const SizedBox(height: 24),

              // Form Field
              Container(
                padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
                decoration: BoxDecoration(
                  color: const Color(0xFFFFD700).withOpacity(0.1),
                  borderRadius: BorderRadius.circular(20),
                ),
                child: Text(
                  'Data Pelapor',
                  style: TextStyle(
                    fontSize: 16,
                    fontWeight: FontWeight.bold,
                    color: Colors.black87,
                  ),
                ),
              ),
              const SizedBox(height: 16),

              // Nama
              Container(
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(12),
                  boxShadow: [
                    BoxShadow(
                      color: Colors.black.withOpacity(0.1),
                      blurRadius: 8,
                      offset: const Offset(0, 4),
                    ),
                  ],
                ),
                child: TextField(
                  controller: _namaController,
                  decoration: InputDecoration(
                    labelText: 'Nama Lengkap',
                    hintText: 'Masukkan nama Anda',
                    hintStyle: TextStyle(color: Colors.black38),
                    labelStyle: TextStyle(color: Colors.black87),
                    prefixIcon: Icon(Icons.person, color: Colors.grey),
                    border: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(12),
                      borderSide: BorderSide.none,
                    ),
                    filled: true,
                    fillColor: Colors.white,
                    contentPadding: const EdgeInsets.symmetric(vertical: 16),
                  ),
                  style: const TextStyle(color: Colors.black87),
                ),
              ),
              const SizedBox(height: 16),

              // Email
              Container(
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(12),
                  boxShadow: [
                    BoxShadow(
                      color: Colors.black.withOpacity(0.1),
                      blurRadius: 8,
                      offset: const Offset(0, 4),
                    ),
                  ],
                ),
                child: TextField(
                  controller: _emailController,
                  keyboardType: TextInputType.emailAddress,
                  decoration: InputDecoration(
                    labelText: 'Email',
                    hintText: 'contoh@email.com',
                    hintStyle: TextStyle(color: Colors.black38),
                    labelStyle: TextStyle(color: Colors.black87),
                    prefixIcon: Icon(Icons.email, color: Colors.grey),
                    border: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(12),
                      borderSide: BorderSide.none,
                    ),
                    filled: true,
                    fillColor: Colors.white,
                    contentPadding: const EdgeInsets.symmetric(vertical: 16),
                  ),
                  style: const TextStyle(color: Colors.black87),
                ),
              ),
              const SizedBox(height: 16),

              // Nomor HP
              Container(
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(12),
                  boxShadow: [
                    BoxShadow(
                      color: Colors.black.withOpacity(0.1),
                      blurRadius: 8,
                      offset: const Offset(0, 4),
                    ),
                  ],
                ),
                child: TextField(
                  controller: _noHpController,
                  keyboardType: TextInputType.phone,
                  decoration: InputDecoration(
                    labelText: 'Nomor HP',
                    hintText: '08xxxxxxxxxx',
                    hintStyle: TextStyle(color: Colors.black38),
                    labelStyle: TextStyle(color: Colors.black87),
                    prefixIcon: Icon(Icons.phone, color: Colors.grey),
                    border: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(12),
                      borderSide: BorderSide.none,
                    ),
                    filled: true,
                    fillColor: Colors.white,
                    contentPadding: const EdgeInsets.symmetric(vertical: 16),
                  ),
                  style: const TextStyle(color: Colors.black87),
                ),
              ),
              const SizedBox(height: 24),

              // Kategori Pengaduan
              Container(
                padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
                decoration: BoxDecoration(
                  color: const Color(0xFF87CEEB).withOpacity(0.1),
                  borderRadius: BorderRadius.circular(20),
                ),
                child: Text(
                  'Detail Pengaduan',
                  style: TextStyle(
                    fontSize: 16,
                    fontWeight: FontWeight.bold,
                    color: Colors.black87,
                  ),
                ),
              ),
              const SizedBox(height: 16),

              // Kategori Dropdown
              Container(
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(12),
                  boxShadow: [
                    BoxShadow(
                      color: Colors.black.withOpacity(0.1),
                      blurRadius: 8,
                      offset: const Offset(0, 4),
                    ),
                  ],
                ),
                child: Card(
                  elevation: 0,
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(12),
                  ),
                  child: Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 16),
                    child: DropdownButton<String>(
                      value: _kategoriPilihan,
                      isExpanded: true,
                      underline: const SizedBox(),
                      icon: Icon(Icons.arrow_drop_down, color: Colors.grey),
                      style: const TextStyle(color: Colors.black87, fontSize: 16),
                      items: kategoriPengaduan.map((String value) {
                        return DropdownMenuItem<String>(
                          value: value,
                          child: Text(value),
                        );
                      }).toList(),
                      onChanged: (String? newValue) {
                        setState(() {
                          _kategoriPilihan = newValue ?? 'Kerusakan Fisik';
                          _lokasiPilihan = lokasiByKategori[_kategoriPilihan]![0];
                        });
                      },
                    ),
                  ),
                ),
              ),
              const SizedBox(height: 16),

              // Lokasi Dropdown
              Container(
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(12),
                  boxShadow: [
                    BoxShadow(
                      color: Colors.black.withOpacity(0.1),
                      blurRadius: 8,
                      offset: const Offset(0, 4),
                    ),
                  ],
                ),
                child: Card(
                  elevation: 0,
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(12),
                  ),
                  child: Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 16),
                    child: DropdownButton<String>(
                      value: _lokasiPilihan,
                      isExpanded: true,
                      underline: const SizedBox(),
                      icon: Icon(Icons.arrow_drop_down, color: Colors.black87),
                      style: const TextStyle(color: Colors.black87, fontSize: 16),
                      items: (lokasiByKategori[_kategoriPilihan] ?? [])
                          .map((String value) {
                        return DropdownMenuItem<String>(
                          value: value,
                          child: Text(value),
                        );
                      }).toList(),
                      onChanged: (String? newValue) {
                        setState(() {
                          _lokasiPilihan = newValue ?? '';
                        });
                      },
                    ),
                  ),
                ),
              ),
              const SizedBox(height: 16),

              // Deskripsi
              Container(
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(12),
                  boxShadow: [
                    BoxShadow(
                      color: Colors.black.withOpacity(0.1),
                      blurRadius: 8,
                      offset: const Offset(0, 4),
                    ),
                  ],
                ),
                child: TextField(
                  controller: _deskripsiController,
                  maxLines: 5,
                  decoration: InputDecoration(
                    labelText: 'Deskripsi Masalah',
                    hintText: 'Jelaskan masalah secara detail...',
                    hintStyle: TextStyle(color: Colors.black38),
                    labelStyle: TextStyle(color: Colors.black87),
                    prefixIcon: Padding(
                      padding: const EdgeInsets.only(top: 12),
                      child: Icon(Icons.description, color: Colors.grey),
                    ),
                    alignLabelWithHint: true,
                    border: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(12),
                      borderSide: BorderSide.none,
                    ),
                    filled: true,
                    fillColor: Colors.white,
                    contentPadding: const EdgeInsets.symmetric(vertical: 16, horizontal: 16),
                  ),
                  style: const TextStyle(color: Colors.black87),
                ),
              ),
              const SizedBox(height: 24),

              // Tombol Submit
              Container(
                width: double.infinity,
                height: 55,
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(15),
                  boxShadow: [
                    BoxShadow(
                      color: const Color(0xFFFFD700).withOpacity(0.3),
                      blurRadius: 12,
                      offset: const Offset(0, 6),
                    ),
                  ],
                ),
                child: ElevatedButton.icon(
                  onPressed: _submitPengaduan,
                  icon: const Icon(Icons.send, size: 24),
                  label: const Text(
                    'Kirim Pengaduan',
                    style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
                  ),
                  style: ElevatedButton.styleFrom(
                    backgroundColor: const Color(0xFFFFD700),
                    foregroundColor: Colors.black87,
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(15),
                    ),
                    elevation: 0,
                  ),
                ),
              ),
              if (widget.onPengaduanSubmit == null) ...[
                const SizedBox(height: 16),
                Container(
                  width: double.infinity,
                  height: 55,
                  child: OutlinedButton.icon(
                    onPressed: () => Navigator.pop(context),
                    icon: const Icon(Icons.arrow_back),
                    label: const Text('Kembali'),
                    style: OutlinedButton.styleFrom(
                      side: const BorderSide(color: Color(0xFFFFD700)),
                      foregroundColor: const Color(0xFFFFD700),
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(15),
                      ),
                    ),
                  ),
                ),
              ],
              const SizedBox(height: 24),
            ],
          ),
        ),
      ),
    );
  }


  @override
  void dispose() {
    _namaController.dispose();
    _emailController.dispose();
    _noHpController.dispose();
    _deskripsiController.dispose();
    super.dispose();
  }
  
}
