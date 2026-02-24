import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../controller/system_error_controller.dart';

class ActionButtons extends StatelessWidget {
  const ActionButtons({super.key});

  @override
  Widget build(BuildContext context) {
    final controller = Get.find<SystemErrorController>();

    return Column(
      children: [
        /// Retry Button
        GestureDetector(
          onTap: controller.retryOperation,
          child: Container(
            width: double.infinity,
            padding:
            const EdgeInsets.symmetric(vertical: 16),
            decoration: BoxDecoration(
              color: Colors.orange,
              borderRadius: BorderRadius.circular(14),
            ),
            alignment: Alignment.center,
            child: const Text(
              "Retry Operation",
              style: TextStyle(
                  color: Colors.black,
                  fontWeight: FontWeight.bold),
            ),
          ),
        ),

        const SizedBox(height: 14),

        /// Contact Support
        GestureDetector(
          onTap: controller.contactSupport,
          child: Container(
            width: double.infinity,
            padding:
            const EdgeInsets.symmetric(vertical: 16),
            decoration: BoxDecoration(
              color: const Color(0xFF111827),
              borderRadius: BorderRadius.circular(14),
              border:
              Border.all(color: Colors.white10),
            ),
            alignment: Alignment.center,
            child: const Text(
              "Contact Support",
              style: TextStyle(
                  color: Colors.white,
                  fontWeight: FontWeight.w500),
            ),
          ),
        ),

        const SizedBox(height: 20),

        const Text(
          "← Back to Dashboard",
          style: TextStyle(
              color: Colors.white60, fontSize: 13),
        ),

        const SizedBox(height: 20),

        const Text(
          "Need immediate assistance?",
          style: TextStyle(
              color: Colors.white38, fontSize: 12),
        ),

        const SizedBox(height: 6),

        const Text(
          "View Status Page",
          style: TextStyle(
              color: Colors.orange,
              fontWeight: FontWeight.w600),
        ),
      ],
    );
  }
}
