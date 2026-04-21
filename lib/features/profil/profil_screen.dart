import 'package:flutter/material.dart';
import '../../core/constants/app_colors.dart';
import '../auth/services/auth_service.dart';
import '../../core/services/nutrition_services.dart';
import '../../core/routes/app_routes.dart';

class SetupProfilScreen extends StatefulWidget {
  const SetupProfilScreen({super.key});

  @override
  State<SetupProfilScreen> createState() => _SetupProfilScreenState();
}

class _SetupProfilScreenState extends State<SetupProfilScreen> {
  final _formKey = GlobalKey<FormState>();
  bool _isLoading = false;

  // Controllers
  final _tinggiCtrl = TextEditingController();
  final _beratCtrl = TextEditingController();
  final _usiaCtrl = TextEditingController();

  // State Pilihan
  String _jenisKelamin = 'L'; // 'L' atau 'P'
  String _tujuanDiet = 'maintain'; // 'turun', 'naik', 'maintain'

  // Fungsi Simpan Profil ke Firestore
  Future<void> _handleSave() async {
    if (!_formKey.currentState!.validate()) return;

    setState(() => _isLoading = true);

    try {
      // 1. Simpan via NutritionService (yg hitung kalori & BMI otomatis)
      await NutritionService.instance.saveNutritionProfile(
        tinggi: double.parse(_tinggiCtrl.text),
        berat: double.parse(_beratCtrl.text),
        usia: int.parse(_usiaCtrl.text),
        jenisKelamin: _jenisKelamin,
        tujuan: _tujuanDiet,
      );

      if (!mounted) return;

      // 2. Jika sukses, pindah ke Home dan bersihkan stack navigasi
      Navigator.pushNamedAndRemoveUntil(context, AppRoutes.home, (route) => false);
    } catch (e) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text("Error: $e")),
      );
    } finally {
      if (mounted) setState(() => _isLoading = false);
    }
  }

  // Fungsi Logout (Pintu Keluar)
  Future<void> _handleLogout() async {
    final authService = AuthService(); // Pastikan AuthService sudah ada fungsinya
    await authService.signOut();
    if (!mounted) return;
    Navigator.pushNamedAndRemoveUntil(context, AppRoutes.login, (route) => false);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        title: const Text("Lengkapi Profil", style: TextStyle(color: Colors.black87)),
        backgroundColor: Colors.white,
        elevation: 0,
        centerTitle: true,
        actions: [
          // Tombol Logout di Pojok Kanan Atas
          IconButton(
            icon: const Icon(Icons.logout_rounded, color: Colors.redAccent),
            onPressed: () => _showLogoutDialog(),
          ),
        ],
      ),
      body: _isLoading
          ? const Center(child: CircularProgressIndicator(color: AppColors.primary))
          : SingleChildScrollView(
              padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 16),
              child: Form(
                key: _formKey,
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    const Text(
                      "Halo! Kami butuh data fisikmu untuk menghitung kebutuhan kalori harianmu secara akurat.",
                      style: TextStyle(color: Colors.grey, fontSize: 14),
                    ),
                    const SizedBox(height: 30),

                    // Input Data Fisik
                    _buildLabel("Jenis Kelamin"),
                    Row(
                      children: [
                        _genderCard("Laki-laki", 'L', Icons.male),
                        const SizedBox(width: 16),
                        _genderCard("Perempuan", 'P', Icons.female),
                      ],
                    ),
                    const SizedBox(height: 20),

                    _buildTextField(_tinggiCtrl, "Tinggi Badan", "cm", Icons.height),
                    const SizedBox(height: 16),
                    _buildTextField(_beratCtrl, "Berat Badan", "kg", Icons.monitor_weight_outlined),
                    const SizedBox(height: 16),
                    _buildTextField(_usiaCtrl, "Usia", "tahun", Icons.cake_outlined),
                    
                    const SizedBox(height: 24),
                    _buildLabel("Tujuan Diet"),
                    _buildGoalDropdown(),

                    const SizedBox(height: 40),

                    // Tombol Simpan
                    SizedBox(
                      width: double.infinity,
                      height: 56,
                      child: ElevatedButton(
                        style: ElevatedButton.styleFrom(
                          backgroundColor: AppColors.primary,
                          shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
                          elevation: 0,
                        ),
                        onPressed: _handleSave,
                        child: const Text(
                          "Simpan & Lanjutkan",
                          style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold, color: Colors.white),
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            ),
    );
  }

  // Helper: Dialog Konfirmasi Logout
  void _showLogoutDialog() {
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text("Logout?"),
        content: const Text("Apakah kamu yakin ingin keluar dan kembali ke halaman login?"),
        actions: [
          TextButton(onPressed: () => Navigator.pop(context), child: const Text("Batal")),
          TextButton(onPressed: _handleLogout, child: const Text("Ya, Keluar", style: TextStyle(color: Colors.red))),
        ],
      ),
    );
  }

  // Helper Widget: Label
  Widget _buildLabel(String text) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 8),
      child: Text(text, style: const TextStyle(fontSize: 16, fontWeight: FontWeight.bold)),
    );
  }

  // Helper Widget: Input Text
  Widget _buildTextField(TextEditingController ctrl, String label, String suffix, IconData icon) {
    return TextFormField(
      controller: ctrl,
      keyboardType: TextInputType.number,
      decoration: InputDecoration(
        labelText: label,
        suffixText: suffix,
        prefixIcon: Icon(icon, color: AppColors.primary),
        filled: true,
        fillColor: Colors.grey[50],
        border: OutlineInputBorder(
          borderRadius: BorderRadius.circular(16),
          borderSide: BorderSide.none,
        ),
      ),
      validator: (v) => (v == null || v.isEmpty) ? "Tidak boleh kosong" : null,
    );
  }

  // Helper Widget: Card Gender
  Widget _genderCard(String label, String value, IconData icon) {
    bool isSelected = _jenisKelamin == value;
    return Expanded(
      child: GestureDetector(
        onTap: () => setState(() => _jenisKelamin = value),
        child: Container(
          padding: const EdgeInsets.symmetric(vertical: 16),
          decoration: BoxDecoration(
            color: isSelected ? AppColors.primary.withOpacity(0.1) : Colors.grey[50],
            borderRadius: BorderRadius.circular(16),
            border: Border.all(color: isSelected ? AppColors.primary : Colors.transparent, width: 2),
          ),
          child: Column(
            children: [
              Icon(icon, color: isSelected ? AppColors.primary : Colors.grey),
              const SizedBox(height: 8),
              Text(label, style: TextStyle(color: isSelected ? AppColors.primary : Colors.grey, fontWeight: FontWeight.bold)),
            ],
          ),
        ),
      ),
    );
  }

  // Helper Widget: Dropdown Goal
  Widget _buildGoalDropdown() {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 16),
      decoration: BoxDecoration(
        color: Colors.grey[50],
        borderRadius: BorderRadius.circular(16),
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