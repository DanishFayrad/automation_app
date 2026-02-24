import 'package:flutter/material.dart';
import '../../../core/constants/app_colors.dart';

class SystemStatusCard extends StatelessWidget {
  const SystemStatusCard({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        gradient: const LinearGradient(
          colors: [
            AppColors.primaryBlue,
            AppColors.primaryBlueDark,
          ],
        ),
        borderRadius: BorderRadius.circular(18),
      ),
      child: const Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text("System Status",
              style: TextStyle(color: AppColors.white70, fontSize: 13)),
          SizedBox(height: 6),
          Text("Running",
              style: TextStyle(
                  fontSize: 22,
                  fontWeight: FontWeight.bold,
                  color: AppColors.white)),
          SizedBox(height: 6),
          Text("Active since 2 hours 34 mins",
              style:
              TextStyle(color: AppColors.white70, fontSize: 12)),
        ],
      ),
    );
  }
}
