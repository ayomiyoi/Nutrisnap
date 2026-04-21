import 'package:flutter/material.dart';
import '../services/vision_service.dart';

class ScanResultSheet extends StatelessWidget {
  final FoodScanResult result;
  final VoidCallback onSave;
  final VoidCallback onRescan;

  const ScanResultSheet({super.key, required this.result, required this.onSave, required this.onRescan});

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: const BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.vertical(top: Radius.circular(24)),
      ),
      padding: const EdgeInsets.all(24),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          Text(result.foodName, style: const TextStyle(fontSize: 22, fontWeight: FontWeight.bold)),
          const SizedBox(height: 8),
          Text("${result.nutrition.calories} kkal / porsi", style: const TextStyle(color: Colors.green, fontWeight: FontWeight.bold)),
          const SizedBox(height: 20),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceAround,
            children: [
              _MacroInfo(label: "Protein", value: "${result.nutrition.protein}g", color: Colors.blue),
              _MacroInfo(label: "Carbs", value: "${result.nutrition.carbs}g", color: Colors.orange),
              _MacroInfo(label: "Fat", value: "${result.nutrition.fat}g", color: Colors.red),
            ],
          ),
          const SizedBox(height: 30),
          ElevatedButton(
            onPressed: onSave,
            style: ElevatedButton.styleFrom(
              backgroundColor: Colors.green,
              minimumSize: const Size(double.infinity, 50),
              shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
            ),
            child: const Text("Simpan ke Riwayat", style: TextStyle(color: Colors.white)),
          ),
          TextButton(onPressed: onRescan, child: const Text("Coba Lagi")),
        ],
      ),
    );
  }
}

class _MacroInfo extends StatelessWidget {
  final String label, value;
  final Color color;
  const _MacroInfo({required this.label, required this.value, required this.color});

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Text(value, style: TextStyle(color: color, fontWeight: FontWeight.bold, fontSize: 16)),
        Text(label, style: const TextStyle(color: Colors.grey, fontSize: 12)),
      ],
    );
  }
}