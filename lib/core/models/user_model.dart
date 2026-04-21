class UserModel {
  final String uid;
  final String nama;
  final String email;
  final String jenisKelamin;   // "L" | "P" | ""
  final String kondisiKesehatan;
  final String tujuanDiet;     // "turun" | "naik" | "jaga" | ""
  final double tinggiCm;
  final double beratKg;
  final DateTime? tanggalLahir;
  final DateTime? createdAt;

  const UserModel({
    required this.uid,
    required this.nama,
    required this.email,
    this.jenisKelamin = '',
    this.kondisiKesehatan = 'sehat',
    this.tujuanDiet = '',
    this.tinggiCm = 0,
    this.beratKg = 0,
    this.tanggalLahir,
    this.createdAt,
  });

  // ── Dari Firestore ──────────────────────────────────────────────────────
  factory UserModel.fromMap(String uid, Map<String, dynamic> map) {
    return UserModel(
      uid: uid,
      nama: map['nama'] ?? '',
      email: map['email'] ?? '',
      jenisKelamin: map['jenis_kelamin'] ?? '',
      kondisiKesehatan: map['kondisi_kesehatan'] ?? 'sehat',
      tujuanDiet: map['tujuan_diet'] ?? '',
      tinggiCm: (map['tinggi_cm'] ?? 0).toDouble(),
      beratKg: (map['berat_kg'] ?? 0).toDouble(),
      tanggalLahir: map['tanggal_lahir']?.toDate(),
      createdAt: map['created_at']?.toDate(),
    );
  }

  // ── Ke Firestore ────────────────────────────────────────────────────────
  Map<String, dynamic> toMap() => {
    'nama': nama,
    'email': email,
    'jenis_kelamin': jenisKelamin,
    'kondisi_kesehatan': kondisiKesehatan,
    'tujuan_diet': tujuanDiet,
    'tinggi_cm': tinggiCm,
    'berat_kg': beratKg,
  };

  // Cek apakah profil sudah lengkap (untuk redirect ke halaman setup)
  bool get isProfileComplete =>
      tinggiCm > 0 && beratKg > 0 && jenisKelamin.isNotEmpty && tujuanDiet.isNotEmpty;
}

// ── NutritionProfile — sub-koleksi `users/{uid}/nutrition_profile/current_stats`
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

  factory NutritionProfile.fromMap(Map<String, dynamic> map) {
    return NutritionProfile(
      bmi: (map['bmi'] ?? 0).toDouble(),
      kategoriBmi: map['kategori_bmi'] ?? '',
      targetKaloriHarian: (map['target_kalori_harian'] ?? 0).toInt(),
      targetProteinG: (map['target_protein_g'] ?? 0).toInt(),
      targetKarboG: (map['target_karbo_g'] ?? 0).toInt(),
      targetLemakG: (map['target_lemak_g'] ?? 0).toInt(),
      batasNatriumMg: (map['batas_natrium_mg'] ?? 0).toInt(),
      updatedAt: map['updated_at']?.toDate(),
    );
  }

  Map<String, dynamic> toMap() => {
    'bmi': bmi,
    'kategori_bmi': kategoriBmi,
    'target_kalori_harian': targetKaloriHarian,
    'target_protein_g': targetProteinG,
    'target_karbo_g': targetKarboG,
    'target_lemak_g': targetLemakG,
    'batas_natrium_mg': batasNatriumMg,
  };
}