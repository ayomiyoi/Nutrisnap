import 'package:flutter/material.dart';
import '../../../core/constants/app_colors.dart';
import '../../../core/routes/app_routes.dart';

class WeightInputScreen extends StatefulWidget {
  const WeightInputScreen({super.key});

  @override
  State<WeightInputScreen> createState() => _WeightInputScreenState();
}

class _WeightInputScreenState extends State<WeightInputScreen> {
  double _weightValue = 65.0;

  @override
  Widget build(BuildContext context) {
    // AMBIL DATA HEIGHT DARI HALAMAN SEBELUMNYA
    final args = ModalRoute.of(context)!.settings.arguments as Map;
    final int height = args['height'];

    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(title: const Text("Berat Badan")),
      body: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          const Text("Berapa berat badanmu sekarang?", style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold)),
          const SizedBox(height: 20),
          Text("${_weightValue.round()} kg", style: const TextStyle(fontSize: 48, color: AppColors.primary, fontWeight: FontWeight.bold)),
          Slider(
            value: _weightValue,
            min: 30,
            max: 150,
            onChanged: (val) => setState(() => _weightValue = val),
          ),
          const Spacer(),
          Padding(
            padding: const EdgeInsets.all(24),
            child: ElevatedButton(
              style: ElevatedButton.styleFrom(backgroundColor: AppColors.primary, minimumSize: const Size(double.infinity, 55)),
              onPressed: () {
                // KIRIM DATA HEIGHT & WEIGHT KE DIET GOAL
                Navigator.pushNamed(
                  context, 
                  AppRoutes.dietGoal, 
                  arguments: {
                    'height': height,
                    'weight': _weightValue.round(),
                  },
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