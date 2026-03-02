import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:jerrysmm/core/constants/app_colors.dart';
import '../controller/channel_rotation_controller.dart';
import 'customswitch.dart';

class RotationSettingsCard extends StatelessWidget {
  const RotationSettingsCard({super.key});

  @override
  Widget build(BuildContext context) {

    final controller = Get.find<ChannelRotationController>();

    return Container(
      padding: const EdgeInsets.all(24),
      decoration: BoxDecoration(
        color: AppColors.containercolor,
        borderRadius: BorderRadius.circular(24),
        border: Border.all(
          color:AppColors.bordercolor,
          width: 1.5,
        ),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Text(
            "Rotation Settings",
            style: TextStyle(
              color: Colors.white,
              fontWeight: FontWeight.w600,
              fontSize: 16,
            ),
          ),
          const SizedBox(height: 20),

          Obx(() => _buildSettingRow(
            icon: Icons.access_time_filled,
            title: "Duration",
            subtitle: "${controller.durationSeconds.value} seconds",
            trailing: _buildEditButton(),
          )),

          const SizedBox(height: 20),

          // 2. Random Order Toggle
          Obx(() => _buildSettingRow(
            icon: Icons.shuffle,
            title: "Random Order",
            subtitle: controller.randomOrder.value ? "Random" : "Sequential",
            trailing: CustomSwitch(
              value: controller.randomOrder.value,
              onChanged: controller.toggleRandomOrder,
            ),
          )),

          const SizedBox(height: 20),

          // 3. Notifications Toggle
          Obx(() => _buildSettingRow(
            icon: Icons.notifications,
            title: "Notifications",
            subtitle: controller.notificationsEnabled.value ? "On switch" : "Off",
            trailing: CustomSwitch(
              value: controller.notificationsEnabled.value,
              onChanged: controller.toggleNotifications,
            ),
          )),
        ],
      ),
    );
  }

  // UI Helper for the rows
  Widget _buildSettingRow({
    required IconData icon,
    required String title,
    required String subtitle,
    required Widget trailing,
  }) {
    return Row(
      children: [
        Container(
          padding: const EdgeInsets.all(10),
          decoration: BoxDecoration(
            color: const Color(0xFF2A3441).withOpacity(0.5),
            borderRadius: BorderRadius.circular(10),
          ),
          child: Icon(icon, color: const Color(0xFF9CA3AF), size: 20),
        ),
        const SizedBox(width: 16),
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                title,
                style: const TextStyle(
                  color: Colors.white,
                  fontWeight: FontWeight.w500,
                  fontSize: 15,
                ),
              ),
              Text(
                subtitle,
                style: const TextStyle(
                  color: Color(0xFF6B7280),
                  fontSize: 13,
                ),
              ),
            ],
          ),
        ),
        trailing,
      ],
    );
  }


  Widget _buildEditButton() {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
      decoration: BoxDecoration(
        color: const Color(0xFF2A3441),
        borderRadius: BorderRadius.circular(8),
      ),
      child: const Text(
        "Edit",
        style: TextStyle(
          color: Colors.white,
          fontSize: 13,
          fontWeight: FontWeight.w500,
        ),
      ),
    );
  }
}