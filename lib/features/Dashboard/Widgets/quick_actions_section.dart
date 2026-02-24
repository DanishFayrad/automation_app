import 'package:flutter/material.dart';
import 'quick_action_card.dart';
import '../../../core/constants/app_colors.dart';

class QuickActionsSection extends StatelessWidget {
  const QuickActionsSection({super.key});

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const Text("Quick Actions",
            style: TextStyle(
                color: AppColors.white,
                fontWeight: FontWeight.bold)),
        const SizedBox(height: 12),
        const Row(
          children: [
            Expanded(
              child: QuickActionCard(
                title: "Add Channel",
                icon: Icons.add,
              ),
            ),
            SizedBox(width: 12),
            Expanded(
              child: QuickActionCard(
                title: "View Queue",
                icon: Icons.list,
              ),
            ),
            SizedBox(width: 12),
            Expanded(
              child: QuickActionCard(
                title: "Settings",
                icon: Icons.settings,
              ),
            ),
          ],
        ),
      ],
    );
  }
}
