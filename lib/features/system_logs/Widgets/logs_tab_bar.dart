import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../controller/system_logs_controller.dart';

class LogsTabBar extends StatelessWidget {
  const LogsTabBar({super.key});

  @override
  Widget build(BuildContext context) {
    final controller = Get.find<SystemLogsController>();
    final tabs = ["Detection", "Download", "Upload", "Error"];

    return Container(
      height: 48,
      decoration: const BoxDecoration(
        border: Border(
          bottom: BorderSide(color: Colors.white10),
        ),
      ),
      child: Obx(
            () => Row(
          children: List.generate(
            tabs.length,
                (index) {
              final isSelected =
                  controller.selectedTab.value == index;

              return Expanded(
                child: GestureDetector(
                  onTap: () => controller.changeTab(index),
                  child: Container(
                    alignment: Alignment.center,
                    decoration: BoxDecoration(
                      border: isSelected
                          ? const Border(
                        bottom: BorderSide(
                            color: Colors.blue, width: 2),
                      )
                          : null,
                    ),
                    child: Text(
                      tabs[index],
                      style: TextStyle(
                        color: isSelected
                            ? Colors.white
                            : Colors.white54,
                        fontWeight: FontWeight.w500,
                      ),
                    ),
                  ),
                ),
              );
            },
          ),
        ),
      ),
    );
  }
}
