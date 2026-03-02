import 'package:flutter/material.dart';
import 'quick_action_card.dart';

class QuickActionsSection extends StatelessWidget {
  const QuickActionsSection({super.key});

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const Text(
          "Quick Actions",
          style: TextStyle(
            color: Colors.white,
            fontSize: 17,
            fontWeight: FontWeight.bold,
          ),
        ),
        const SizedBox(height: 16),

        Row(
          children: [
            Expanded(
              child: QuickActionCard(
                title: "Add Channel",
                icon: Icons.add,
                iconBgColor: const Color(0xFF1E3A8A), // Blue shade
                iconColor: const Color(0xFF60A5FA),
              ),
            ),
            const SizedBox(width: 14),
            Expanded(
              child: QuickActionCard(
                title: "View Queue",
                icon: Icons.list,
                iconBgColor: const Color(0xFF3B1E54), // Purple shade
                iconColor: const Color(0xFFA78BFA),
              ),
            ),
            const SizedBox(width: 14),
            Expanded(
              child: QuickActionCard(
                title: "Settings",
                icon: Icons.settings,
                iconBgColor: const Color(0xFF3F2A1D), // Brown shade
                iconColor: const Color(0xFFF59E0B),
              ),
            ),
          ],
        ),
      ],
    );
  }
}