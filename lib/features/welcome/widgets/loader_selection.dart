import 'package:flutter/material.dart';
import '../../../core/constants/app_colors.dart';

class LoaderSection extends StatelessWidget {
  const LoaderSection({super.key});

  @override
  Widget build(BuildContext context) {
    return Column(
      children: const [
        SizedBox(height: 20),
        CircularProgressIndicator(
          strokeWidth: 3,
          color: AppColors.primaryBlue,
        ),
        SizedBox(height: 15),
        Text(
          "Initializing System",
          style: TextStyle(
            color: AppColors.white60,
            fontSize: 13,
          ),
        ),
        SizedBox(height: 10),
        Text(
          "v1.0.0",
          style: TextStyle(
            color: AppColors.white38,
            fontSize: 13,
          ),
        ),
        SizedBox(height: 30),
      ],
    );
  }
}
