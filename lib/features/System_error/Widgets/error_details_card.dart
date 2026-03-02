import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../controller/system_error_controller.dart';

class ErrorDetailsCard extends StatelessWidget {
  const ErrorDetailsCard({super.key});

  @override
  Widget build(BuildContext context) {
    final controller = Get.find<SystemErrorController>();

    const Color cardBg = Color(0xFF252D47);
    const Color darkerReferenceBox = Color(0xFF12172A);
    const Color accentColor = Color(0xFFFBBF24);
    const Color borderColor = Colors.white10;

    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        color: cardBg,
        borderRadius: BorderRadius.circular(35),
        border: Border.all(color: borderColor, width: 1),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // Error Icon and Text Section
          Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Container(
                padding: const EdgeInsets.all(10),
                decoration: BoxDecoration(
                  color: const Color(0xFF23151E), // Reddish dark tint
                  borderRadius: BorderRadius.circular(12),
                ),
                child: const Icon(
                  Icons.error,
                  color: Color(0xFFEF4444),
                  size: 28,
                ),
              ),
              const SizedBox(width: 16),
              const Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      "Error Details",
                      style: TextStyle(
                        color: Colors.white,
                        fontWeight: FontWeight.bold,
                        fontSize: 20,
                      ),
                    ),
                    SizedBox(height: 8),
                    Text(
                      "Failed to execute automation task.\nConnection timeout while attempting to sync data with external service.",
                      style: TextStyle(
                        color: Colors.white60,
                        fontSize: 15,
                        height: 1.5,
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),
          const SizedBox(height: 28),

          Container(
            padding: const EdgeInsets.all(20),
            decoration: BoxDecoration(
              color: darkerReferenceBox,
              borderRadius: BorderRadius.circular(20),
              border: Border.all(color: borderColor),
            ),
            child: Column(
              children: [
                // Label + Copy Row
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    const Text(
                      "Reference ID",
                      style: TextStyle(color: Colors.white38, fontSize: 15),
                    ),
                    GestureDetector(
                      onTap: controller.copyReference,
                      behavior: HitTestBehavior.opaque,
                      child: Row(
                        children: [
                          Image.asset(
                            'assets/images/copy.png',
                            width: 18,
                            height: 18,
                            color: accentColor,
                          ),
                          const SizedBox(width: 8),
                          const Text(
                            "Copy",
                            style: TextStyle(
                              color: accentColor,
                              fontWeight: FontWeight.bold,
                              fontSize: 15,
                            ),
                          ),
                        ],
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 16),

                Container(
                  width: double.infinity,
                  padding: const EdgeInsets.symmetric(
                    horizontal: 16,
                    vertical: 20,
                  ),
                  decoration: BoxDecoration(
                    color: cardBg,
                    borderRadius: BorderRadius.circular(12),
                  ),
                  child: Obx(
                    () => Text(
                      controller.referenceId.value,
                      style: const TextStyle(
                        color: accentColor,
                        fontWeight: FontWeight.w500,
                        fontSize: 14,
                        letterSpacing: 1.5,
                      ),
                    ),
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
