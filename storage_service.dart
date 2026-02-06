import 'package:shared_preferences/shared_preferences.dart';
import 'dart:convert';
import 'models.dart';

class StorageService {
  static const String _pengaduanKey = 'daftar_pengaduan';

  // Simpan pengaduan
  static Future<void> savePengaduan(List<Pengaduan> daftarPengaduan) async {
    try {
      final prefs = await SharedPreferences.getInstance();
      final jsonList = daftarPengaduan.map((p) => jsonEncode(p.toJson())).toList();
      await prefs.setStringList(_pengaduanKey, jsonList);
    } catch (e) {
      print('Error saving pengaduan: $e');
    }
  }

  // Load pengaduan
  static Future<List<Pengaduan>> loadPengaduan() async {
    try {
      final prefs = await SharedPreferences.getInstance();
      final jsonList = prefs.getStringList(_pengaduanKey) ?? [];
      
      if (jsonList.isEmpty) {
        return [];
      }
      
      return jsonList.map((jsonString) {
        final json = jsonDecode(jsonString) as Map<String, dynamic>;
        return Pengaduan.fromJson(json);
      }).toList();
    } catch (e) {
      print('Error loading pengaduan: $e');
      return [];
    }
  }

  // Clear semua pengaduan (untuk logout)
  static Future<void> clearPengaduan() async {
    try {
      final prefs = await SharedPreferences.getInstance();
      await prefs.remove(_pengaduanKey);
    } catch (e) {
      print('Error clearing pengaduan: $e');
    }
  }
}
