import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../controller/system_error_controller.dart';
import 'info_row.dart';

class ErrorDetailsCard extends StatelessWidget {
  const ErrorDetailsCard({super.key});

  @override
  Widget build(BuildContext context) {
    final controller = Get.find<SystemErrorController>();

    return Container(
      padding: const EdgeInsets.all(18),
      decoration: BoxDecoration(
        color: const Color(0xFF111827),
        borderRadius: BorderRadius.circular(18),
        border: Border.all(color: Colors.white10),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: const [
              Icon(Icons.error_outline,
                  color: Colors.red, size: 18),
              SizedBox(width: 8),
              Text(
                "Error Details",
                style: TextStyle(
                    color: Colors.white,
                    fontWeight: FontWeight.w600),
              ),
            ],
          ),
          const SizedBox(height: 14),
          const Text(
            "Failed to execute automation task. Connection timed out while attempting to sync data with external service.",
            style: TextStyle(
              color: Colors.white70,
              fontSize: 13,
            ),
          ),
          const SizedBox(height: 18),

          /// Reference ID box
          Container(
            padding: const EdgeInsets.all(14),
            decoration: BoxDecoration(
              color: const Color(0xFF0F172A),
              borderRadius: BorderRadius.circular(12),
            ),
            child: Row(
              mainAxisAlignment:
              MainAxisAlignment.spaceBetween,
              children: [
                Obx(
                      () => Text(
                    controller.referenceId.value,
                    style: const TextStyle(
                        color: Colors.orange,
                        fontWeight: FontWeight.w500),
                  ),
                ),
                GestureDetector(
                  onTap: controller.copyReference,
                  child: const Row(
                    children: [
                      Icon(Icons.copy,
                          size: 16, color: Colors.orange),
                      SizedBox(width: 6),
                      Text("Copy",
                          style: TextStyle(
                              color: Colors.orange,
                              fontSize: 12)),
                    ],
                  ),
                ),
              ],
            ),
          ),

          const SizedBox(height: 18),

          const InfoRow(
              title: "Timestamp", value: "Feb 16, 4:48 PM"),
          const SizedBox(height: 8),
          const InfoRow(
              title: "Service", value: "Automation Engine"),
        ],
      ),
    );
  }
}
