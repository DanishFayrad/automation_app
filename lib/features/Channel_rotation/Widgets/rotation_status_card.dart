import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../controller/channel_rotation_controller.dart';
import 'customswitch.dart';

class RotationStatusCard extends StatelessWidget {
  const RotationStatusCard({super.key});

  @override
  Widget build(BuildContext context) {
    final controller = Get.find<ChannelRotationController>();

    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 24),
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(20),
        gradient: const LinearGradient(
          colors: [Color(0xFF2A3441), Color(0xFF1A1F28)],
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
        ),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.2),
            blurRadius: 20,
            offset: const Offset(0, 10),
          ),
        ],
      ),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          Row(
            children: [
              Container(
                padding: const EdgeInsets.all(12),
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(14),
                  color: const Color(0xFF3B82F6),
                ),
                child: const Icon(Icons.sync, color: Colors.white, size: 30),
              ),
              const SizedBox(width: 16),
              const Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      "Rotation Active",
                      style: TextStyle(
                        color: Colors.white,
                        fontSize: 18,
                        fontWeight: FontWeight.w800,
                      ),
                    ),
                    SizedBox(height: 2),
                    Text(
                      "3 channels in sequence",
                      style: TextStyle(
                        color: Color(0xFF9CA3AF),
                        fontSize: 14,
                        fontWeight: FontWeight.w400,
                      ),
                    ),
                  ],
                ),
              ),

              Obx(
                () => CustomSwitch(
                  value: controller.isRotationActive.value,
                  onChanged: controller.toggleRotation,
                ),
              ),
            ],
          ),

          const SizedBox(height: 20),

          Container(height: 1, color: Colors.white.withOpacity(0.06)),

          const SizedBox(height: 20),

          Row(
            children: [
              const Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.center,
                  children: [
                    Text(
                      // "00:${controller.durationSeconds.value.toString().padLeft(2, '0')}",
                      "00:45",
                      style: TextStyle(
                        fontSize: 28,
                        fontWeight: FontWeight.bold,
                        color: Color(0xFF60A5FA), // Light blue
                      ),
                    ),
                    SizedBox(height: 4),
                    Text(
                      "Time per channel",
                      style: TextStyle(color: Color(0xFF8B92A0), fontSize: 13),
                    ),
                  ],
                ),
              ),
              Container(
                width: 1,
                height: 40,
                color: Colors.white.withOpacity(0.06),
              ),
              const Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.center,
                  children: [
                    Text(
                      // controller.cyclesCompleted.value.toString(),
                      "12",
                      style: TextStyle(
                        fontSize: 28,
                        fontWeight: FontWeight.bold,
                        color: Color(0xFF4ADE80), // Green
                      ),
                    ),
                    SizedBox(height: 4),
                    Text(
                      "Cycles completed",
                      style: TextStyle(color: Color(0xFF8B92A0), fontSize: 13),
                    ),
                  ],
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }
}
