import 'package:flutter/material.dart';
import '../constants/app_colors.dart';

class FeatureItem {
  final IconData icon;
  final String   label;
  final String   subtitle;
  final Color    bgColor;
  final Color    iconColor;
  final String?  route;
  const FeatureItem({required this.icon, required this.label, required this.subtitle, required this.bgColor, required this.iconColor, this.route});
}

class FoodItem {
  final String name;
  final String imageUrl;
  final String calories;
  final String tag;
  final Color  tagColor;
  final String price;
  const FoodItem({required this.name, required this.imageUrl, required this.calories, required this.tag, required this.price, this.tagColor = AppColors.primary});
}

class NutrientData {
  final String   label;
  final double   progress;
  final String   detail;
  final Color    color;
  final IconData icon;
  const NutrientData({required this.label, required this.progress, required this.detail, required this.color, required this.icon});
}

class CategoryItem {
  final String   emoji;
  final String   label;
  final bool     isSelected;
  const CategoryItem({required this.emoji, required this.label, this.isSelected = false});
}