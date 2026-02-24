import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../controller/channel_rotation_controller.dart';

class RotationStatusCard extends StatelessWidget {
  const RotationStatusCard({super.key});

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
        children: [
          Row(
            children: [
              Container(
                padding: const EdgeInsets.all(12),
                decoration: BoxDecoration(
                  color: Colors.blue.withOpacity(.15),
                  borderRadius: BorderRadius.circular(12),
                ),
                child: const Icon(Icons.sync, color: Colors.blue),
              ),
              const SizedBox(width: 12),
              const Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text("Rotation Active",
                        style: TextStyle(
                            color: Colors.white,
                            fontWeight: FontWeight.w600)),
                    SizedBox(height: 4),
                    Text("3 channels in sequence",
                        style:
                        TextStyle(color: Colors.white60, fontSize: 12)),
                  ],
                ),
              ),
              Obx(() => Switch(
                value: controller.isRotationActive.value,
                onChanged: controller.toggleRotation,
              )),
            ],
          ),
          const SizedBox(height: 20),
          Obx(() => Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Column(
                children: [
                  Text(
                    "00:${controller.durationSeconds.value}",
                    style: const TextStyle(
                        fontSize: 22,
                        fontWeight: FontWeight.bold,
                        color: Colors.blue),
                  ),
                  const SizedBox(height: 4),
                  const Text("Time per channel",
                      style: TextStyle(
                          color: Colors.white60, fontSize: 12)),
                ],
              ),
              Column(
                children: [
                  Text(
                    controller.cyclesCompleted.value.toString(),
                    style: const TextStyle(
                        fontSize: 22,
                        fontWeight: FontWeight.bold,
                        color: Colors.green),
                  ),
                  const SizedBox(height: 4),
                  const Text("Cycles completed",
                      style: TextStyle(
                          color: Colors.white60, fontSize: 12)),
                ],
              ),
            ],
          )),
        ],
      ),
    );
  }
}
