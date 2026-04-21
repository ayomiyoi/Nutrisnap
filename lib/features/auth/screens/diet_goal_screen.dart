import 'package:flutter/material.dart';
import 'package:firebase_auth/firebase_auth.dart';
import '../../../core/constants/app_colors.dart';
import '../../../core/services/nutrition_services.dart'; // Import service kamu
import '../../../core/routes/app_routes.dart';

class DietGoalScreen extends StatefulWidget {
  const DietGoalScreen({super.key});

  @override
  State<DietGoalScreen> createState() => _DietGoalScreenState();
}

class _DietGoalScreenState extends State<DietGoalScreen> {
  String _selectedGoal = 'maintain'; // 'turun', 'naik', 'maintain'
  bool _isLoading = false;

  Future<void> _handleFinishSetup(int height, int weight) async {
    setState(() => _isLoading = true);
    final user = FirebaseAuth.instance.currentUser;

    if (user != null) {
      try {
        // PROSES SIMPAN KE FIRESTORE (Sub-koleksi nutrition_profile)
        // Sesuai dengan NutritionService.instance.saveNutritionProfile yang kamu punya
        await NutritionService.instance.saveNutritionProfile(
          tinggi: height.toDouble(),
          berat: weight.toDouble(),
          usia: 25, // Contoh default, bisa ditambah screen input usia nanti
          jenisKelamin: 'L', // Contoh default
          tujuan: _selectedGoal,
        );

        if (!mounted) return;
        // NAVIGASI KE HOME & BERSIHKAN HISTORY (User gak bisa balik ke setup lagi)
        Navigator.pushNamedAndRemoveUntil(context, AppRoutes.home, (route) => false);
      } catch (e) {
        ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text("Gagal menyimpan: $e")));
      } finally {
        if (mounted) setState(() => _isLoading = false);
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    // AMBIL DATA DARI STEP SEBELUMNYA
    final args = ModalRoute.of(context)!.settings.arguments as Map;
    final int height = args['height'];
    final int weight = args['weight'];

    return Scaffold(
      appBar: AppBar(title: const Text("Tujuan Diet")),
      body: _isLoading 
      ? const Center(child: CircularProgressIndicator())
      : Column(
        children: [
          const SizedBox(height: 20),
          const Text("Apa tujuan kesehatanmu?", style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
          
          // Pilihan Goal
          _buildGoalTile('turun', 'Menurunkan Berat Badan', Icons.trending_down),
          _buildGoalTile('maintain', 'Menjaga Berat Badan', Icons.scale),
          _buildGoalTile('naik', 'Meningkatkan Massa Otot', Icons.trending_up),

          const Spacer(),
          Padding(
            padding: const EdgeInsets.all(24),
            child: ElevatedButton(
              style: ElevatedButton.styleFrom(backgroundColor: AppColors.primary, minimumSize: const Size(double.infinity, 55)),
              onPressed: () => _handleFinishSetup(height, weight),
              child: const Text("Selesai & Hitung Kalori", style: TextStyle(color: Colors.white)),
            ),
          )
        ],
      ),
    );
  }

  Widget _buildGoalTile(String id, String title, IconData icon) {
    bool isSelected = _selectedGoal == id;
    return ListTile(
      leading: Icon(icon, color: isSelected ? AppColors.primary : Colors.grey),
      title: Text(title, style: TextStyle(color: isSelected ? AppColors.primary : Colors.black, fontWeight: isSelected ? FontWeight.bold : FontWeight.normal)),
      onTap: () => setState(() => _selectedGoal = id),
      trailing: isSelected ? const Icon(Icons.check_circle, color: AppColors.primary) : null,
    );
  }
}