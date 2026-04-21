import 'package:firebase_auth/firebase_auth.dart';
import 'package:google_sign_in/google_sign_in.dart';
import 'package:cloud_firestore/cloud_firestore.dart';

class AuthService {
  final FirebaseAuth _auth = FirebaseAuth.instance;
  final FirebaseFirestore _db = FirebaseFirestore.instance;

  // Konfigurasi Google Sign In
  final GoogleSignIn _googleSignIn = GoogleSignIn(
    // Gunakan CLIENT ID tipe WEB dari Cloud Console
    serverClientId: '306095607636-kc2arkq64hlh3c110turs3ci8svfmv2l.apps.googleusercontent.com',
  );

  /// Fungsi utama Login Google
  Future<User?> signInWithGoogle() async {
    try {
      // 1. Trigger jendela pilihan akun Google
      final GoogleSignInAccount? googleUser = await _googleSignIn.signIn();
      if (googleUser == null) return null;

      // 2. Ambil detail autentikasi (token)
      final GoogleSignInAuthentication googleAuth =
          await googleUser.authentication;

      // 3. Buat kredensial
      final AuthCredential credential = GoogleAuthProvider.credential(
        accessToken: googleAuth.accessToken,
        idToken: googleAuth.idToken,
      );

      // 4. Masuk ke Firebase
      final UserCredential userCredential = await _auth.signInWithCredential(
        credential,
      );
      final User? user = userCredential.user;

      if (user != null) {
        // 5. Sinkronisasi Data & Inisialisasi Log Harian
        await _syncUserToFirestore(user);
        await initializeDailyLog(user.uid);
      }

      return user;
    } catch (e) {
      print("Detail Error Login: $e");
      return null;
    }
  }

  /// Fungsi privat untuk sinkronisasi data ke tabel USERS di Firestore
  Future<void> _syncUserToFirestore(User user) async {
    final userDoc = _db.collection('users').doc(user.uid);

    // Cek apakah dokumen user sudah ada di database
    final docSnapshot = await userDoc.get();

    if (!docSnapshot.exists) {
      // JIKA USER BARU: Buat dokumen baru dengan kolom lengkap sesuai ERD
      await userDoc.set({
        'id': user.uid, // PK di ERD
        'nama': user.displayName ?? '',
        'email': user.email ?? '',
        'tinggi_cm': 0.0, // Placeholder, diisi nanti
        'berat_kg': 0.0, // Placeholder, diisi nanti
        'tujuan_diet': '', // Sesuai ERD
        'kondisi_kesehatan': '', // Sesuai ERD
        'tanggal_lahir': null, // Sesuai ERD
        'jenis_kelamin': '', // Sesuai ERD
        'created_at': FieldValue.serverTimestamp(),
      });
    } else {
      // JIKA USER LAMA: Cukup update nama/foto/email kalau ada perubahan
      // Kita gunakan merge agar data tinggi/berat tidak hilang
      await userDoc.set({
        'nama': user.displayName ?? '',
        'email': user.email ?? '',
      }, SetOptions(merge: true));
    }
  }

  Future<void> initializeDailyLog(String uid) async {
    final today = DateTime.now();
    final dateId = "${today.year}-${today.month}-${today.day}";

    final logDoc = _db.collection('daily_logs').doc("${uid}_$dateId");

    final doc = await logDoc.get();
    if (!doc.exists) {
      // Sesuai ERD: Membuat entry baru di DAILY_LOGS jika belum ada hari ini
      await logDoc.set({
        'user_id': uid,
        'tanggal': Timestamp.fromDate(today),
        'total_kalori': 0.0,
        'total_protein': 0.0,
        'total_karbo': 0.0,
        'total_lemak': 0.0,
        'total_natrium': 0.0,
        'status_harian': 'Normal',
        'updated_at': FieldValue.serverTimestamp(),
      });
    }
  }

  /// Fungsi untuk cek apakah profil fisik sudah lengkap
  /// Berguna untuk menentukan rute: ke Home atau ke Input Data Badan
  Future<bool> isProfileComplete(String uid) async {
    final doc = await _db.collection('users').doc(uid).get();
    if (doc.exists) {
      final data = doc.data();
      // Jika tinggi atau berat masih 0, anggap belum lengkap
      return (data?['tinggi_cm'] ?? 0) > 0 && (data?['berat_kg'] ?? 0) > 0;
    }
    return false;
  }

  Future<void> updateNutritionProfile(
    String uid,
    double tinggi,
    double berat,
  ) async {
    // 1. Hitung BMI sederhana
    double bmi = berat / ((tinggi / 100) * (tinggi / 100));
    String kategori = (bmi < 18.5)
        ? "Kurus"
        : (bmi < 25)
        ? "Ideal"
        : "Overweight";

    // 2. Update data di koleksi users (Tinggi & Berat)
    await _db.collection('users').doc(uid).update({
      'tinggi_cm': tinggi,
      'berat_kg': berat,
    });

    // 3. Simpan hasil hitungan ke Sub-koleksi nutrition_profile
    await _db
        .collection('users')
        .doc(uid)
        .collection('nutrition_profile')
        .doc(
          'current_stats',
        ) // Kita kasih nama dokumennya 'current_stats' biar gampang dicari
        .set({
          'bmi': double.parse(bmi.toStringAsFixed(1)),
          'kategori_bmi': kategori,
          'target_kalori_harian': 2100, // Nanti kita buat rumus aslinya
          'updated_at': FieldValue.serverTimestamp(),
        });
  }

  /// Fungsi Logout
  Future<void> signOut() async {
    await _googleSignIn.signOut();
    await _auth.signOut();
  }
}
