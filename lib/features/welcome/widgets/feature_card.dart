import 'package:flutter/material.dart';
import '../../../core/constants/app_colors.dart';

class FeatureCard extends StatelessWidget {
  const FeatureCard({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 15),
      decoration: BoxDecoration(
        color: AppColors.white.withOpacity(0.05),
        borderRadius: BorderRadius.circular(20),
        border: Border.all(
          color: AppColors.white.withOpacity(0.1),
        ),
      ),
      child: const Text.rich(
        TextSpan(
          children: [
            TextSpan(
              text: "Kuaishou ",
              style: TextStyle(
                color: AppColors.accentCyan,
                fontWeight: FontWeight.bold,
              ),
            ),
            TextSpan(
              text: "to ",
              style: TextStyle(color: AppColors.white70),
            ),
            TextSpan(
              text: "YouTube",
              style: TextStyle(
                color: Colors.redAccent,
                fontWeight: FontWeight.bold,
              ),
            ),
            TextSpan(
              text: "\nAutomation System",
              style: TextStyle(color: AppColors.white70),
            ),
          ],
        ),
        textAlign: TextAlign.center,
      ),
    );
  }
}
