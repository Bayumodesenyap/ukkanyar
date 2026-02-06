import 'dart:math';

class Pengaduan {
  final String kodeUnik;
  final String nama;
  final String email;
  final String noHp;
  final String kategori;
  final String lokasi;
  final String prioritas;
  final String deskripsi;
  final DateTime tanggal;
  final String status;

  Pengaduan({
    required this.kodeUnik,
    required this.nama,
    required this.email,
    required this.noHp,
    required this.kategori,
    required this.lokasi,
    required this.prioritas,
    required this.deskripsi,
    required this.tanggal,
    this.status = 'belum dikerjakan',
  });

  // Generate kode unik
  static String generateKodeUnik() {
    const chars = 'ABCDEFGHIJKLMNOPQRSTUVWXYZ0123456789';
    final random = Random();
    String result = '';
    for (int i = 0; i < 12; i++) {
      result += chars[random.nextInt(chars.length)];
      if (i == 3 || i == 7) result += '-';
    }
    return result;
  }

  // Convert to JSON
  Map<String, dynamic> toJson() {
    return {
      'kodeUnik': kodeUnik,
      'nama': nama,
      'email': email,
      'noHp': noHp,
      'kategori': kategori,
      'lokasi': lokasi,
      'prioritas': prioritas,
      'deskripsi': deskripsi,
      'tanggal': tanggal.toIso8601String(),
      'status': status,
    };
  }

  // Convert from JSON
  factory Pengaduan.fromJson(Map<String, dynamic> json) {
    return Pengaduan(
      kodeUnik: json['kodeUnik'] as String,
      nama: json['nama'] as String,
      email: json['email'] as String,
      noHp: json['noHp'] as String,
      kategori: json['kategori'] as String,
      lokasi: json['lokasi'] as String,
      prioritas: json['prioritas'] as String,
      deskripsi: json['deskripsi'] as String,
      tanggal: DateTime.parse(json['tanggal'] as String),
      status: json['status'] as String? ?? 'belum dikerjakan',
    );
  }
}
