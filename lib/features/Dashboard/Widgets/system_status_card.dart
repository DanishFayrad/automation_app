import 'package:flutter/material.dart';
import '../../../core/constants/app_colors.dart';
import '../../../core/constants/app_text_styles.dart';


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
        borderRadius: BorderRadius.circular(20),
        boxShadow: [

        ],
      ),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text("System Status",
                  style: AppTextStyles.statusLabel),
              const SizedBox(height: 6),
              Text("Running",
                  style: AppTextStyles.statusTitle),
              const SizedBox(height: 6),
              Text("Active since 2 hours 34 mins",
                  style: AppTextStyles.statSubtitle),
            ],
          ),
          Container(
            height: 100,
            width: 50,
            decoration: const BoxDecoration(
              color: Colors.white24,
              shape: BoxShape.circle,
            ),
            child: Center(
              child: Image.asset(
                "assets/images/tick.png",
                height: 80,
              ),
            ),
          ),
          ],
      ),
    );
  }
}