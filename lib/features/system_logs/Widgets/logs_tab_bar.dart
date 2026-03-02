import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../../../core/constants/app_colors.dart';
import '../controller/system_logs_controller.dart';


class LogsTabBar extends StatelessWidget {
  const LogsTabBar({super.key});

  @override
  Widget build(BuildContext context) {
    final controller = Get.find<SystemLogsController>();
    final tabs = ["Detection", "Download", "Upload", "Error"];

    return Container(
      height: 50,
      color: AppColors.activeTabBg,
      child: Obx(
            () => Row(
          children: List.generate(tabs.length, (index) {
            final isSelected = controller.selectedTab.value == index;
            return Expanded(
              child: GestureDetector(
                onTap: () => controller.changeTab(index),
                child: Container(
                  alignment: Alignment.center,
                  decoration: BoxDecoration(
                    color: isSelected ? AppColors.inactiveGrey : Colors.transparent,
                    border: isSelected
                        ? const Border(bottom: BorderSide(color: AppColors.primaryBlue, width: 2.5))
                        : Border(bottom: BorderSide(color: AppColors.white.withOpacity(0.05), width: 1)),
                  ),
                  child: Text(
                    tabs[index],
                    style: TextStyle(
                      color: isSelected ? AppColors.white : AppColors.white38,
                      fontWeight: isSelected ? FontWeight.w600 : FontWeight.normal,
                    ),
                  ),
                ),
              ),
            );
          }),
        ),
      ),
    );
  }
}