import 'package:flutter/material.dart';
import '../../../core/constants/app_colors.dart';

class LogoSection extends StatelessWidget {
  const LogoSection({super.key});

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Image.asset(
          "assets/images/logo.png",
          height: 200,
          width: 210,
        ),

        const Text(
          "Jerry SMM",
          style: TextStyle(
            color: AppColors.white,
            fontSize: 40,
            fontWeight: FontWeight.bold,
          ),
        ),
        const SizedBox(height: 8),
        const Text(
          "Automation Solutions",
          style: TextStyle(
            color: AppColors.white70,
            fontSize: 14,
          ),
        ),
      ],
    );
  }
}
