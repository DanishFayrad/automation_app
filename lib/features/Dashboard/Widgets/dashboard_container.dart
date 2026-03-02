import 'package:flutter/material.dart';
import 'package:jerrysmm/features/Dashboard/Widgets/quick_actions_section.dart';
import 'package:jerrysmm/features/Dashboard/Widgets/recent_activity_section.dart';
import 'package:jerrysmm/features/Dashboard/Widgets/stats_grid.dart';
import 'package:jerrysmm/features/Dashboard/Widgets/system_status_card.dart';

import 'automation_control_card.dart';
class DashboardContainer extends StatelessWidget {
  final bool isAutomationOn;
  final ValueChanged<bool> onToggle;

  const DashboardContainer({
    super.key,
    required this.isAutomationOn,
    required this.onToggle,
  });

  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView(
      child: Container(
        padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 20),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const SystemStatusCard(),
            const SizedBox(height: 20),
            const StatsGrid(),
            const SizedBox(height: 20),
            AutomationControlCard(
              isOn: isAutomationOn,
              onToggle: onToggle,
            ),
            const SizedBox(height: 20),
            const RecentActivitySection(),
            const SizedBox(height: 20),
            const QuickActionsSection(),
            const SizedBox(height: 30),
          ],
        ),
      ),
    );
  }
}