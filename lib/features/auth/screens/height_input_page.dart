import 'package:flutter/material.dart';
import '../../../core/constants/app_colors.dart';
import '../../../core/routes/app_routes.dart';

class HeightInputScreen extends StatefulWidget {
  const HeightInputScreen({super.key});

  @override
  State<HeightInputScreen> createState() => _HeightInputScreenState();
}

class _HeightInputScreenState extends State<HeightInputScreen> {
  double _heightValue = 168.0;
  final double _minHeight = 140.0;
  final double _maxHeight = 220.0;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(title: const Text("Tinggi Badan"), centerTitle: true),
      body: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          const Text("Berapa tinggi badanmu?", style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold)),
          const SizedBox(height: 40),
          // Visualisai Angka
          Text("${_heightValue.round()} cm", style: const TextStyle(fontSize: 48, color: AppColors.primary, fontWeight: FontWeight.bold)),
          // Slider Vertical/Horizontal
          Slider(
            value: _heightValue,
            min: _minHeight,
            max: _maxHeight,
            activeColor: AppColors.primary,
            onChanged: (val) => setState(() => _heightValue = val),
          ),
          const Spacer(),
          Padding(
            padding: const EdgeInsets.all(24),
            child: ElevatedButton(
              style: ElevatedButton.styleFrom(
                backgroundColor: AppColors.primary,
                minimumSize: const Size(double.infinity, 55),
              ),
              onPressed: () {
                // KIRIM DATA KE WEIGHT INPUT
                Navigator.pushNamed(
                  context, 
                  AppRoutes.weightInput, 
                  arguments: {'height': _heightValue.round()},
                );
              },
              child: const Text("Selanjutnya", style: TextStyle(color: Colors.white)),
            ),
          )
        ],
      ),
    );
  }
}