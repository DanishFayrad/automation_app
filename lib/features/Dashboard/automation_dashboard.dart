import 'package:flutter/material.dart';
import 'package:jerrysmm/features/Dashboard/Widgets/automation_control_card.dart';
import 'package:jerrysmm/features/Dashboard/Widgets/quick_actions_section.dart';
import 'package:jerrysmm/features/Dashboard/Widgets/recent_activity_section.dart';
import 'package:jerrysmm/features/Dashboard/Widgets/stats_grid.dart';
import 'package:jerrysmm/features/Dashboard/Widgets/system_status_card.dart';
import '../../core/constants/app_colors.dart';


class AutomationDashboard extends StatefulWidget {
  const AutomationDashboard({super.key});

  @override
  State<AutomationDashboard> createState() => _AutomationDashboardState();
}

class _AutomationDashboardState extends State<AutomationDashboard> {
  bool isAutomationOn = true;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.scaffoldBg,
      appBar: AppBar(
        backgroundColor: AppColors.scaffoldBg,
        elevation: 0,
        leading: const Icon(Icons.menu, color: AppColors.white),
        title: const Text("Automation Hub",
            style: TextStyle(color: AppColors.white)),
        actions: const [
          Padding(
            padding: EdgeInsets.only(right: 16),
            child: Icon(Icons.notifications_none,
                color: AppColors.white),
          )
        ],
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: Column(
          children: [
            const SystemStatusCard(),
            const SizedBox(height: 20),
            const StatsGrid(),
            const SizedBox(height: 20),
            AutomationControlCard(
              isOn: isAutomationOn,
              onToggle: (val) {
                setState(() => isAutomationOn = val);
              },
            ),
            const SizedBox(height: 20),
            const RecentActivitySection(),
            const SizedBox(height: 20),
            const QuickActionsSection(),
          ],
        ),
      ),
    );
  }
}
