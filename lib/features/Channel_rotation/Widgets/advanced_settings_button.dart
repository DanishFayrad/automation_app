import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:jerrysmm/core/constants/app_colors.dart';
import 'package:jerrysmm/features/System_error/system_error_view.dart';
import 'package:jerrysmm/features/system_logs/system_logs_view.dart';


class AdvancedSettingsButton extends StatelessWidget {
  final VoidCallback onPressed;

  const AdvancedSettingsButton({super.key, required this.onPressed});

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: () {
        Get.to(() => SystemLogsView());
      },
      borderRadius: BorderRadius.circular(16),
      child: Container(
        width: double.infinity,
        padding: const EdgeInsets.symmetric(vertical: 18),
        decoration: BoxDecoration(
          color: AppColors.containercolor,
          borderRadius: BorderRadius.circular(16),
          border: Border.all(
            color: AppColors.bordercolor,
            width: 1.5,
          ),
        ),
        child: const Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(Icons.settings, color: Color(0xFF9CA3AF), size: 22),
            SizedBox(width: 10),
            Text(
              "Advanced Settings",
              style: TextStyle(
                color: Color(0xFFD1D5DB),
                fontWeight: FontWeight.bold,
                fontSize: 16,
              ),
            ),
          ],
        ),
      ),
    );
  }
}