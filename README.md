
#  1. Deskripsi Sistem

**NutriSnap** merupakan aplikasi berbasis AI yang berfungsi sebagai *personal nutrition assistant* dengan kemampuan:

* Mengolah data profil pengguna
* Menghitung kebutuhan nutrisi harian
* Menganalisis makanan dari gambar
* Memberikan rekomendasi dan peringatan berbasis kondisi pengguna

---

#  2. Arsitektur Logika Backend (High-Level)

Sistem backend terdiri dari beberapa modul utama:

### 1. **User Management Module**

Mengelola data pengguna dan autentikasi

### 2. **Nutrition Calculation Module**

Menghitung kebutuhan kalori dan batas nutrisi

### 3. **Food Analysis Module**

Menganalisis makanan dari gambar

### 4. **Recommendation Engine (AI Logic)**

Membandingkan data makanan dengan kondisi pengguna

### 5. **Tracking Module**

Menyimpan dan mengelola riwayat konsumsi

---

#  3. Alur Sistem Secara Keseluruhan

---

##  A. Alur Onboarding Pengguna

### Tahapan:

1. Pengguna memasukkan data:

   * Tinggi badan
   * Berat badan
   * Tujuan diet
   * Kondisi kesehatan (opsional)

2. Sistem memproses data:

   * Menghitung BMI
   * Menentukan kebutuhan kalori harian
   * Menentukan batas nutrisi (natrium, protein, dll)

3. Sistem menghasilkan ringkasan:

   * Status tubuh
   * Rekomendasi awal
   * Potensi risiko (misalnya natrium tinggi)

4. Data disimpan ke database

---

##  B. Alur Analisis Makanan (Scan)

### Tahapan:

1. Pengguna mengunggah atau mengambil gambar makanan

2. Backend menerima gambar dan:

   * Menyimpan file sementara
   * Mengirim ke layanan AI Vision

3. Sistem menerima hasil:

   * Nama makanan
   * Kategori makanan (opsional)

4. Backend mengambil data nutrisi dari:

   * Database internal atau API eksternal

5. Sistem membentuk objek nutrisi:

   * Kalori
   * Protein
   * Karbohidrat
   * Lemak
   * Natrium

---

##  C. Alur Analisis Kontekstual (Core AI Logic)

### Tahapan:

1. Sistem mengambil data pengguna:

   * Batas nutrisi harian
   * Riwayat konsumsi hari ini

2. Sistem melakukan perbandingan:

   Contoh:

   * total_natrium_harian + natrium_makanan > batas_natrium

3. Sistem menentukan status:

| Kondisi         | Status  |
| --------------- | ------- |
| Aman            | safe    |
| Mendekati batas | warning |
| Melebihi batas  | danger  |

4. Sistem menghasilkan insight:

   * Peringatan
   * Rekomendasi alternatif
   * Saran konsumsi

---

##  D. Alur Penyimpanan Data (Tracking)

### Tahapan:

1. Jika pengguna memilih menyimpan:

   * Data makanan disimpan

2. Sistem memperbarui:

   * Total kalori harian
   * Total nutrisi

3. Sistem menghitung ulang status harian

---

##  E. Alur Rekomendasi Harian

### Tahapan:

1. Sistem membaca:

   * Total nutrisi yang sudah dikonsumsi

2. Sistem membandingkan dengan target

3. Sistem menghasilkan rekomendasi:

   * Kekurangan nutrisi
   * Saran makanan
   * Pola makan

---

#  4. Rancangan Logic Inti (Decision Engine)

---

##  A. Perhitungan BMI

* BMI = berat / (tinggi²)

Kategori:

* < 18.5 → underweight
* 18.5–24.9 → normal
* ≥ 25 → overweight

---

##  B. Penentuan Kebutuhan Kalori

Berdasarkan:

* berat badan
* tujuan (diet / maintain / bulk)

Output:

* target kalori harian

---

##  C. Penentuan Batas Nutrisi

Contoh:

* Natrium: 2000 mg/hari
* Protein: berdasarkan berat badan

---

##  D. Rule-Based Analysis

Contoh aturan:

1. Jika:

   * natrium_makanan tinggi
   * dan user memiliki risiko natrium

→ tampilkan peringatan

---

2. Jika:

   * protein harian < target

→ tampilkan rekomendasi protein

---

3. Jika:

   * kalori melebihi target

→ tampilkan peringatan konsumsi

---

# 5. Struktur Data Logika (Konseptual)

---

##  User Profile

* tinggi
* berat
* tujuan
* kondisi kesehatan
* target kalori
* batas nutrisi

---

##  Food Data

* nama makanan
* kalori
* protein
* karbo
* lemak
* natrium

---

##  Daily Log

* daftar makanan
* total nutrisi harian

---

#  6. Interaksi Antar Modul

---

### Alur Integrasi:

1. User → User Module
2. User Data → Nutrition Module
3. Scan → Food Analysis Module
4. Data makanan + data user → Recommendation Engine
5. Output → UI
6. Data → Tracking Module

---

# 7. Prinsip Utama Sistem

---

## 1. Personalization

Semua output berdasarkan data pengguna

---

## 2. Context Awareness

Analisis tidak berdiri sendiri, tetapi mempertimbangkan kondisi user

---

## 3. Real-Time Feedback

Setiap aksi menghasilkan respon langsung

---

## 4. Non-Restrictive Guidance

Sistem memberi saran, bukan larangan mutlak

---

#  =8. Kesimpulan Rancangan

Sistem backend NutriSnap dirancang sebagai:

> **Sistem berbasis rule + AI assistance yang memproses data pengguna dan makanan untuk menghasilkan rekomendasi nutrisi secara kontekstual dan real-time**
