import 'package:flutter/material.dart';
import '../../../core/constants/app_colors.dart';


class DotsIndicator extends StatelessWidget {
  final int totalDots;
  final int currentIndex;

  const DotsIndicator({
    super.key,
    required this.totalDots,
    required this.currentIndex,
  });

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.center,
      children: List.generate(
        totalDots,
            (index) => _Dot(
          isActive: index == currentIndex,
        ),
      ),
    );
  }
}

class _Dot extends StatelessWidget {
  final bool isActive;

  const _Dot({required this.isActive});

  @override
  Widget build(BuildContext context) {
    return AnimatedContainer(
      duration: const Duration(milliseconds: 250),
      margin: const EdgeInsets.symmetric(horizontal: 4),
      height: 8,
      width: isActive ? 16 : 8,
      decoration: BoxDecoration(
        color: isActive
            ? AppColors.primaryBlue
            : AppColors.white38,
        borderRadius: BorderRadius.circular(20),
      ),
    );
  }
}
