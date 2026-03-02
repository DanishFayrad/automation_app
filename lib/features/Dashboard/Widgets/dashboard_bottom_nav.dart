import 'package:flutter/material.dart';
import '../../../core/constants/app_colors.dart';

class DashboardBottomNav extends StatelessWidget {
  final int currentIndex;
  final Function(int) onTap;

  const DashboardBottomNav({
    super.key,
    required this.currentIndex,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      height: 70,
      decoration: BoxDecoration(
        color: AppColors.cardBg,
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.4),
            blurRadius: 20,
            offset: const Offset(0, -5),
          )
        ],
      ),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceAround,
        children: List.generate(4, (index) {
          return GestureDetector(
            onTap: () => onTap(index),
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Image.asset(
                  _icon(index),
                  height: 45,
                  color: index == currentIndex
                      ? AppColors.primaryBlue
                      : AppColors.white60,
                ),
                const SizedBox(height: 4),
              ],
            ),
          );
        }),
      ),
    );
  }

  String _icon(int index) {
    switch (index) {
      case 0:
        return "assets/images/homeb.png";
      case 1:
        return "assets/images/analyticsb.png";
      case 2:
        return "assets/images/channelsb.png";
      default:
        return "assets/images/profileb.png";
    }
  }
}