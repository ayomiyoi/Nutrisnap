import 'package:flutter/material.dart';
import '../../core/constants/app_colors.dart';
import '../../core/services/nutrition_services.dart'; // Pastikan nama file sesuai
import '../../core/routes/app_routes.dart';

class SetupProfilScreen extends StatefulWidget {
  const SetupProfilScreen({super.key});

  @override
  State<SetupProfilScreen> createState() => _SetupProfilScreenState();
}

class _SetupProfilScreenState extends State<SetupProfilScreen> {
  final _formKey = GlobalKey<FormState>();
  bool _isLoading = false;

  // Controllers untuk Input
  final _tinggiCtrl = TextEditingController();
  final _beratCtrl = TextEditingController();
  final _usiaCtrl = TextEditingController();

  // Pilihan (Default)
  String _jenisKelamin = 'L'; // 'L' atau 'P'
  String _tujuanDiet = 'maintain'; // 'turun', 'naik', 'maintain'

  // Fungsi untuk hitung & simpan ke Firestore
  Future<void> _handleSaveProfile() async {
    if (!_formKey.currentState!.validate()) return;

    setState(() => _isLoading = true);

    try {
      // MEMANGGIL SERVICE YANG SUDAH DIRECODE
      await NutritionService.instance.saveNutritionProfile(
        tinggi: double.parse(_tinggiCtrl.text),
        berat: double.parse(_beratCtrl.text),
        usia: int.parse(_usiaCtrl.text),
        jenisKelamin: _jenisKelamin,
        tujuan: _tujuanDiet,
      );

      if (!mounted) return;

      // Sukses! Lanjut ke Home dan hapus semua history navigasi
      Navigator.pushNamedAndRemoveUntil(context, AppRoutes.home, (route) => false);
    } catch (e) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text("Gagal menyimpan profil: $e")),
      );
    } finally {
      if (mounted) setState(() => _isLoading = false);
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(title: const Text("Lengkapi Profil"), centerTitle: true),
      body: _isLoading
          ? const Center(child: CircularProgressIndicator())
          : SingleChildScrollView(
              padding: const EdgeInsets.all(24),
              child: Form(
                key: _formKey,
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    const Text("Informasi Fisik", style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
                    const SizedBox(height: 20),
                    
                    // Row untuk Jenis Kelamin
                    Row(
                      children: [
                        _genderOption("Laki-laki", 'L'),
                        const SizedBox(width: 12),
                        _genderOption("Perempuan", 'P'),
                      ],
                    ),
                    const SizedBox(height: 20),

                    // Input Fields
                    _buildTextField(_tinggiCtrl, "Tinggi Badan (cm)", Icons.height),
                    const SizedBox(height: 16),
                    _buildTextField(_beratCtrl, "Berat Badan (kg)", Icons.monitor_weight_outlined),
                    const SizedBox(height: 16),
                    _buildTextField(_usiaCtrl, "Usia", Icons.calendar_today),
                    
                    const SizedBox(height: 32),
                    const Text("Tujuan Diet", style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
                    const SizedBox(height: 12),
                    
                    // Dropdown Tujuan
                    _buildGoalDropdown(),

                    const SizedBox(height: 40),
                    
                    // Tombol Submit
                    SizedBox(
                      width: double.infinity,
                      height: 55,
                      child: ElevatedButton(
                        style: ElevatedButton.styleFrom(
                          backgroundColor: AppColors.primary,
                          shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
                        ),
                        onPressed: _handleSaveProfile,
                        child: const Text("Simpan & Lihat Hasil", style: TextStyle(color: Colors.white, fontSize: 16)),
                      ),
                    ),
                  ],
                ),
              ),
            ),
    );
  }

  // Helper Widget: Input Text
  Widget _buildTextField(TextEditingController ctrl, String label, IconData icon) {
    return TextFormField(
      controller: ctrl,
      keyboardType: TextInputType.number,
      decoration: InputDecoration(
        labelText: label,
        prefixIcon: Icon(icon),
        border: OutlineInputBorder(borderRadius: BorderRadius.circular(12)),
      ),
      validator: (value) => (value == null || value.isEmpty) ? "Wajib diisi" : null,
    );
  }

  // Helper Widget: Pilihan Gender
  Widget _genderOption(String label, String value) {
    bool isSelected = _jenisKelamin == value;
    return Expanded(
      child: GestureDetector(
        onTap: () => setState(() => _jenisKelamin = value),
        child: Container(
          padding: const EdgeInsets.symmetric(vertical: 12),
          decoration: BoxDecoration(
            color: isSelected ? AppColors.primary : Colors.grey[100],
            borderRadius: BorderRadius.circular(12),
            border: Border.all(color: isSelected ? AppColors.primary : Colors.grey[300]!),
          ),
          child: Center(
            child: Text(label, style: TextStyle(color: isSelected ? Colors.white : Colors.black)),
          ),
        ),
      ),
    );
  }

  // Helper Widget: Dropdown Tujuan
  Widget _buildGoalDropdown() {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 12),
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: Colors.grey[300]!),
      ),
      child: DropdownButtonHideUnderline(
        child: DropdownButton<String>(
          value: _tujuanDiet,
          isExpanded: true,
          items: const [
            DropdownMenuItem(value: 'turun', child: Text("Turunkan Berat Badan")),
            DropdownMenuItem(value: 'maintain', child: Text("Jaga Berat Badan")),
            DropdownMenuItem(value: 'naik', child: Text("Naikkan Massa Otot")),
          ],
          onChanged: (val) => setState(() => _tujuanDiet = val!),
        ),
      ),
    );
  }
}