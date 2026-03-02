import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:jerrysmm/features/Dashboard/automation_dashboard.dart';
import '../controller/system_error_controller.dart';


class ActionButtons extends StatelessWidget {
  const ActionButtons({super.key});

  @override
  Widget build(BuildContext context) {
    final controller = Get.find<SystemErrorController>();

    return Column(
      children: [
        _buildButton(
          onTap: controller.retryOperation,
          color: Colors.orange,
          textColor: Colors.black,
          icon: Icons.refresh_rounded,
          label: "Retry Operation",
        ),
        const SizedBox(height: 12),
        _buildButton(
          onTap: controller.contactSupport,
          color: const Color(0xFF111827),
          textColor: Colors.white,
          icon: Icons.headset_mic_outlined,
          label: "Contact Support",
          showBorder: true,
        ),
        const SizedBox(height: 24),

        /// ✅ UPDATED NAVIGATION HERE
        TextButton.icon(
          onPressed: () => Get.offAll(() => const AutomationDashboard()),
          icon: const Icon(Icons.arrow_back, size: 16, color: Colors.white60),
          label: const Text(
            "Back to Dashboard",
            style: TextStyle(color: Colors.white60),
          ),
        ),

        const SizedBox(height: 30),
        const Text(
          "Need immediate assistance?",
          style: TextStyle(color: Colors.white38, fontSize: 13),
        ),
        TextButton(
          onPressed: () {},
          child: const Text(
            "View Status Page",
            style: TextStyle(
              color: Colors.orange,
              fontWeight: FontWeight.bold,
            ),
          ),
        ),
      ],
    );
  }

  Widget _buildButton({
    required VoidCallback onTap,
    required Color color,
    required Color textColor,
    required IconData icon,
    required String label,
    bool showBorder = false,
  }) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        width: double.infinity,
        padding: const EdgeInsets.symmetric(vertical: 16),
        decoration: BoxDecoration(
          color: color,
          borderRadius: BorderRadius.circular(12),
          border: showBorder ? Border.all(color: Colors.white10) : null,
        ),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(icon, color: textColor, size: 20),
            const SizedBox(width: 10),
            Text(
              label,
              style: TextStyle(
                color: textColor,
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