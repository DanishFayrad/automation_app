import 'package:flutter/material.dart';
import 'package:jerrysmm/features/Dashboard/Widgets/stats_grid.dart';

import '../../../core/constants/app_colors.dart';
import '../../../core/constants/app_text_styles.dart';
class StatCard extends StatelessWidget {
  final StatItem item;

  const StatCard({
    super.key,
    required this.item,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(
        horizontal: 22,
        vertical: 22,
      ),
      decoration: BoxDecoration(
        color: AppColors.dcardcolors,
        borderRadius: BorderRadius.circular(22),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.35),
            blurRadius: 30,
            spreadRadius: -6,
            offset: const Offset(0, 14),
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          /// Icon container
          Container(
            height: 46,
            width: 46,
            decoration: BoxDecoration(
              color: AppColors.primaryBlue.withOpacity(0.12),
              borderRadius: BorderRadius.circular(14),
            ),
            child: Center(
              child: Image.asset(
                item.iconPath,
                height: 70,
                width: 70,
              ),
            ),
          ),

          const Spacer(),

          /// Big Value
          Text(
            item.value,
            style: AppTextStyles.statValue,
          ),

          const SizedBox(height: 5),

          /// Title
          Text(
            item.title,
            style: AppTextStyles.statTitle,
          ),

          const SizedBox(height: 3),

          /// Subtitle
          Text(
            item.subtitle,
            style: AppTextStyles.statSubtitle,
          ),
        ],
      ),
    );
  }
}