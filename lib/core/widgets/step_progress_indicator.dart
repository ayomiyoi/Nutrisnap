import 'package:flutter/material.dart';
import '../constants/app_colors.dart';

class StepProgressIndicator extends StatelessWidget {
  final int currentStep;
  final int totalSteps;

  const StepProgressIndicator({
    super.key, 
    required this.currentStep, 
    this.totalSteps = 5
  });

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.center,
      children: List.generate(totalSteps, (index) {
        int step = index + 1;
        bool isActive = step <= currentStep;
        return Row(
          children: [
            Container(
              width: 30, height: 30,
              decoration: BoxDecoration(
                color: isActive ? AppColors.primary : AppColors.border,
                shape: BoxShape.circle,
              ),
              child: Center(
                child: Text('$step', 
                  style: TextStyle(color: isActive ? Colors.white : AppColors.grey, fontWeight: FontWeight.bold)
                ),
              ),
            ),
            if (step < totalSteps)
              Container(
                width: 30, height: 2, 
                color: step < currentStep ? AppColors.primary : AppColors.border
              ),
          ],
        );
      }),
    );
  }
}