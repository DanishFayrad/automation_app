import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../../core/constants/app_colors.dart';
import '../System_error/system_error_view.dart';
import 'Widgets/log_card.dart';
import 'Widgets/logs_tab_bar.dart';
import 'controller/system_logs_controller.dart';


class SystemLogsView extends StatelessWidget {
  SystemLogsView({super.key});

  final controller = Get.put(SystemLogsController());

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.scaffoldBg,
      appBar: AppBar(
        backgroundColor: AppColors.activeTabBg,
        elevation: 0,
        centerTitle: false,
        leading: const Icon(Icons.menu, color: AppColors.white),
        title: const Text(
          "System Logs",
          style: TextStyle(color: AppColors.white, fontWeight: FontWeight.bold),
        ),
        actions: const [
          Padding(
            padding: EdgeInsets.only(right: 16),
            child: Icon(Icons.filter_alt, color: AppColors.white),
          )
        ],
      ),
      body: Column(
        children: [
          const LogsTabBar(),
          Expanded(
            child: Obx(
                  () => ListView.builder(
                padding:
                const EdgeInsets.symmetric(horizontal: 16, vertical: 20),
                itemCount: controller.logs.length + 1, // +1 for button
                itemBuilder: (context, index) {
                  if (index < controller.logs.length) {
                    return Padding(
                      padding: const EdgeInsets.only(bottom: 16),
                      child: LogCard(log: controller.logs[index]),
                    );
                  }

                  /// Temporary Button at End
                  return Padding(
                    padding: const EdgeInsets.only(top: 10, bottom: 30),
                    child: ElevatedButton(
                      onPressed: () {
                        Get.to(() => SystemErrorView());
                      },
                      child: const Text("Temporary Button"),
                    ),
                  );
                },
              ),
            ),
          ),
        ],
      ),
    );
  }
}