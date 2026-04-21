// lib/core/services/nutrition_service.dart
//
// RECODE: Service untuk kalkulasi nutrisi & sinkronisasi Firestore
// Sesuai dengan struktur ERD: users -> nutrition_profile (sub-collection)

import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/foundation.dart';
import '../models/user_model.dart'; // Pastikan path benar
import '../models/nutrition_profile.dart' as nutrition_profile; // Pastikan path benar



class NutritionService {
  // Singleton pattern agar service ini mudah dipanggil di mana saja
  NutritionService._();
  static final NutritionService instance = NutritionService._();

  final FirebaseFirestore _db = FirebaseFirestore.instance;
  final FirebaseAuth _auth = FirebaseAuth.instance;

  // Helper untuk referensi dokumen agar kode tidak berulang (DRY)
  DocumentReference _userDoc(String uid) => _db.collection('users').doc(uid);

  DocumentReference _nutritionProfileDoc(String uid) => _db
      .collection('users')
      .doc(uid)
      .collection('nutrition_profile')
      .doc('current_stats');

  // =========================================================================
  //  FUNGSI UTAMA: SIMPAN & HITUNG PROFIL NUTRISI
  // =========================================================================
  Future<void> saveNutritionProfile({
    required double tinggi,
    required double berat,
    required int usia,
    required String jenisKelamin, // 'L' atau 'P'
    required String tujuan, // 'turun', 'naik', 'maintain'
  }) async {
    final user = _auth.currentUser;
    if (user == null) throw Exception("User tidak ditemukan/belum login");

    try {
      // 1. Hitung BMI
      double bmi = berat / ((tinggi / 100) * (tinggi / 100));
      String kategori = _kategoriBmi(bmi);

      // 2. Hitung BMR (Basal Metabolic Rate) - Rumus Mifflin-St Jeor
      double bmr;
      if (jenisKelamin == 'L') {
        bmr = (10 * berat) + (6.25 * tinggi) - (5 * usia) + 5;
      } else {
        bmr = (10 * berat) + (6.25 * tinggi) - (5 * usia) - 161;
      }

      // 3. Hitung TDEE (Anggap aktivitas moderat x 1.55)
      double tdee = bmr * 1.55;

      // 4. Hitung Target Kalori Berdasarkan Tujuan
      int targetKalori = _hitungTargetKalori(tdee, tujuan);

      // 5. Hitung Makronutrisi (Protein 20%, Lemak 25%, Karbo 55%)
      int protein = ((targetKalori * 0.20) / 4).round();
      int karbo = ((targetKalori * 0.55) / 4).round();
      int lemak = ((targetKalori * 0.25) / 9).round();

      // Gunakan Write Batch untuk memastikan kedua operasi (Update User & Set Profile)
      // berhasil secara bersamaan atau gagal semua (Atomic)
      WriteBatch batch = _db.batch();

      // Update data fisik di dokumen User Utama
      batch.update(_userDoc(user.uid), {
        'tinggi_cm': tinggi,
        'berat_kg': berat,
        'tujuan_diet': tujuan,
        'jenis_kelamin': jenisKelamin,
        'updated_at': FieldValue.serverTimestamp(),
      });

      // Simpan/Update data di Sub-Koleksi nutrition_profile
      batch.set(_nutritionProfileDoc(user.uid), {
        'bmi': double.parse(bmi.toStringAsFixed(1)),
        'kategori_bmi': kategori,
        'target_kalori_harian': targetKalori,
        'target_protein_g': protein,
        'target_karbo_g': karbo,
        'target_lemak_g': lemak,
        'batas_natrium_mg': 2300, // Rekomendasi umum
        'updated_at': FieldValue.serverTimestamp(),
      });

      await batch.commit();
      debugPrint("Nutrition Profile Berhasil Disimpan!");
    } catch (e) {
      debugPrint("Error saveNutritionProfile: $e");
      rethrow;
    }
  }

  // =========================================================================
  //  HELPER KALKULASI (LOGIKA INTERNAL)
  // =========================================================================

  String _kategoriBmi(double bmi) {
    if (bmi < 18.5) return 'Kurus';
    if (bmi < 25.0) return 'Ideal';
    if (bmi < 30.0) return 'Overweight';
    return 'Obesitas';
  }

  int _hitungTargetKalori(double tdee, String tujuan) {
    switch (tujuan) {
      case 'turun':
        return (tdee - 500).round(); // Defisit 500 kkal
      case 'naik':
        return (tdee + 500).round(); // Surplus 500 kkal
      case 'maintain':
      default:
        return tdee.round();
    }
  }

  /// Ambil data profil untuk ditampilkan di Dashboard
  Future<Map<String, dynamic>?> getNutritionProfileMap(String uid) async {
    final snap = await _nutritionProfileDoc(uid).get();
    return snap.exists ? snap.data() as Map<String, dynamic> : null;
  }

  /// Ambil data user dari Firestore dan ubah ke Object UserModel
  Future<UserModel?> getUser(String uid) async {
    final snap = await _db.collection('users').doc(uid).get();
    if (!snap.exists) return null;

    // Memanggil factory fromMap yang kamu buat tadi
    return UserModel.fromMap(snap.id, snap.data() as Map<String, dynamic>);
  }

  /// Ambil data profil gizi dari sub-koleksi
  Future<nutrition_profile.NutritionProfile?> getNutritionProfile(String uid) async {
    final snap = await _db
        .collection('users')
        .doc(uid)
        .collection('nutrition_profile')
        .doc('current_stats')
        .get();

    if (!snap.exists) return null;

    // Memanggil factory fromMap dari class NutritionProfile kamu
    return nutrition_profile.NutritionProfile.fromMap(snap.data() as Map<String, dynamic>);
  }
}
