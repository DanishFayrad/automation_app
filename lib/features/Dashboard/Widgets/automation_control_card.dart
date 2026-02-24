import 'package:flutter/material.dart';
import '../../../core/constants/app_colors.dart';

class AutomationControlCard extends StatelessWidget {
  final bool isOn;
  final ValueChanged<bool> onToggle;

  const AutomationControlCard({
    super.key,
    required this.isOn,
    required this.onToggle,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(18),
      decoration: BoxDecoration(
        color: AppColors.cardBg,
        borderRadius: BorderRadius.circular(18),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Text("Automation Control",
              style: TextStyle(
                  color: AppColors.white,
                  fontWeight: FontWeight.bold)),
          const SizedBox(height: 15),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              const Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text("Master Switch",
                      style: TextStyle(color: AppColors.white)),
                  SizedBox(height: 4),
                  Text("Control all automation tasks",
                      style: TextStyle(
                          color: AppColors.white60,
                          fontSize: 12)),
                ],
              ),
              Switch(
                value: isOn,
                onChanged: onToggle,
                activeColor: Colors.green,
              ),
            ],
          ),
        ],
      ),
    );
  }
}
