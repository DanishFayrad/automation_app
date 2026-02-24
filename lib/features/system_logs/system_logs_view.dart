import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:jerrysmm/features/system_logs/Widgets/logs_tab_bar.dart';
import 'package:jerrysmm/features/system_logs/controller/system_logs_controller.dart';
import 'package:jerrysmm/features/system_logs/Widgets/log_card.dart';

class SystemLogsView extends StatelessWidget {
  SystemLogsView({super.key});

  final controller = Get.put(SystemLogsController());

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFF0B1220),
      appBar: AppBar(
        backgroundColor: const Color(0xFF0B1220),
        elevation: 0,
        leading: const Icon(Icons.menu, color: Colors.white,),
        title: const Text("System Logs",style: TextStyle(color: Colors.white),),
        actions: const [
          Padding(
            padding: EdgeInsets.only(right: 16),
            child: Icon(Icons.filter_list,color: Colors.white),
          )
        ],
      ),
      body: Column(
        children: [
          const LogsTabBar(),
          Expanded(
            child: Obx(
                  () => ListView.builder(
                padding: const EdgeInsets.all(16),
                itemCount: controller.logs.length,
                itemBuilder: (context, index) {
                  final log = controller.logs[index];
                  return Padding(
                    padding: const EdgeInsets.only(bottom: 14),
                    child: LogCard(log: log),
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
