import 'dart:io';

class FoodScanResult {
  final String foodName;
  final String category;
  final NutritionData nutrition;
  final double confidence;

  const FoodScanResult({
    required this.foodName,
    required this.category,
    required this.nutrition,
    required this.confidence,
  });
}

class NutritionData {
  final int calories;
  final double protein;
  final double carbs;
  final double fat;

  const NutritionData({
    required this.calories,
    required this.protein,
    required this.carbs,
    required this.fat,
  });
}

abstract class VisionService {
  Future<FoodScanResult> analyzeFood(File imageFile);
}

class MockVisionService implements VisionService {
  @override
  Future<FoodScanResult> analyzeFood(File imageFile) async {
    await Future.delayed(const Duration(milliseconds: 1800)); // Simulasi mikir
    return const FoodScanResult(
      foodName: "Salad Buah Segar",
      category: "Healthy",
      confidence: 0.95,
      nutrition: NutritionData(calories: 150, protein: 2.0, carbs: 35.0, fat: 0.5),
    );
  }
}