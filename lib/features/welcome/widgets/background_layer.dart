import 'package:flutter/material.dart';
import '../../../core/constants/app_colors.dart';

class BackgroundLayer extends StatelessWidget {
  const BackgroundLayer({super.key});

  @override
  Widget build(BuildContext context) {
    return Stack(
      children: [

        /// Gradient Background
        Container(
          decoration: const BoxDecoration(
            gradient: LinearGradient(
              begin: Alignment.topCenter,
              end: Alignment.bottomCenter,
              colors: [
                AppColors.backgroundTop,
                AppColors.backgroundMiddle,
                AppColors.backgroundBottom,
              ],
            ),
          ),
        ),

        /// Decorative Circles Asset (Full Screen)
        Positioned.fill(
          child: Image.asset(
            "assets/images/div.png",
            fit: BoxFit.cover,
          ),
        ),
      ],
    );
  }
}
