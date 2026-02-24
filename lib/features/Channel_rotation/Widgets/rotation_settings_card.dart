import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../controller/channel_rotation_controller.dart';

class RotationSettingsCard extends StatelessWidget {
  const RotationSettingsCard({super.key});

  @override
  Widget build(BuildContext context) {
    final controller = Get.find<ChannelRotationController>();

    return Container(
      padding: const EdgeInsets.all(18),
      decoration: BoxDecoration(
        color: const Color(0xFF111827),
        borderRadius: BorderRadius.circular(18),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Text("Rotation Settings",
              style: TextStyle(
                  color: Colors.white,
                  fontWeight: FontWeight.bold)),
          const SizedBox(height: 16),
          Obx(() => SwitchListTile(
            value: controller.randomOrder.value,
            onChanged: controller.toggleRandomOrder,
            title: const Text("Random Order",
                style: TextStyle(color: Colors.white)),
            subtitle: const Text("Sequential",
                style: TextStyle(color: Colors.white60)),
          )),
          Obx(() => SwitchListTile(
            value: controller.notificationsEnabled.value,
            onChanged: controller.toggleNotifications,
            title: const Text("Notifications",
                style: TextStyle(color: Colors.white)),
            subtitle: const Text("On switch",
                style: TextStyle(color: Colors.white60)),
          )),
        ],
      ),
    );
  }
}
