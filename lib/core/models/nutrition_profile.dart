import 'package:cloud_firestore/cloud_firestore.dart';

class NutritionProfile {
  final double bmi;
  final String kategoriBmi;
  final int targetKaloriHarian;
  final int targetProteinG;
  final int targetKarboG;
  final int targetLemakG;
  final int batasNatriumMg;
  final DateTime? updatedAt;

  const NutritionProfile({
    required this.bmi,
    required this.kategoriBmi,
    required this.targetKaloriHarian,
    required this.targetProteinG,
    required this.targetKarboG,
    required this.targetLemakG,
    required this.batasNatriumMg,
    this.updatedAt,
  });

  // --- Map dari Firestore ke Object Dart ---
  factory NutritionProfile.fromMap(Map<String, dynamic> map) {
    return NutritionProfile(
      bmi: (map['bmi'] ?? 0).toDouble(),
      kategoriBmi: map['kategori_bmi'] ?? 'Tidak Diketahui',
      targetKaloriHarian: (map['target_kalori_harian'] ?? 0).toInt(),
      targetProteinG: (map['target_protein_g'] ?? 0).toInt(),
      targetKarboG: (map['target_karbo_g'] ?? 0).toInt(),
      targetLemakG: (map['target_lemak_g'] ?? 0).toInt(),
      batasNatriumMg: (map['batas_natrium_mg'] ?? 2300).toInt(),
      updatedAt: (map['updated_at'] as Timestamp?)?.toDate(),
    );
  }

  // --- Object Dart ke Map (untuk simpan ke Firestore) ---
  Map<String, dynamic> toMap() => {
    'bmi': bmi,
    'kategori_bmi': kategoriBmi,
    'target_kalori_harian': targetKaloriHarian,
    'target_protein_g': targetProteinG,
    'target_karbo_g': targetKarboG,
    'target_lemak_g': targetLemakG,
    'batas_natrium_mg': batasNatriumMg,
    'updated_at': updatedAt != null ? Timestamp.fromDate(updatedAt!) : FieldValue.serverTimestamp(),
  };
}






