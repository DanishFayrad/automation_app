import 'package:flutter/material.dart';
import '../../core/constants/app_colors.dart';
import '../../core/utils/app_spacing.dart';
import 'Widgets/dashboard_bottom_nav.dart';
import 'Widgets/stats_grid.dart';
import 'widgets/system_status_card.dart';
import 'widgets/automation_control_card.dart';
import 'widgets/recent_activity_section.dart';
import 'widgets/quick_actions_section.dart';


class AutomationDashboard extends StatefulWidget {
  const AutomationDashboard({super.key});

  @override
  State<AutomationDashboard> createState() => _AutomationDashboardState();
}

class _AutomationDashboardState extends State<AutomationDashboard> {
  bool isAutomationOn = true;
  int currentIndex = 0;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.scaffoldBg,
      body: SafeArea(
        child: Column(
          children: [
            _buildAppBar(),
            Expanded(
              child: SingleChildScrollView(
                child: Padding(
                  padding: EdgeInsets.symmetric(
                    horizontal: AppSpacing.horizontal(context),
                    vertical: 16,
                  ),
                  child: Column(
                    children: [
                      const SystemStatusCard(),
                      const SizedBox(height: 24),
                      const StatsGrid(),
                      const SizedBox(height: 24),
                      AutomationControlCard(
                        isOn: isAutomationOn,
                        onToggle: (val) =>
                            setState(() => isAutomationOn = val),
                      ),
                      const SizedBox(height: 24),
                      const RecentActivitySection(),
                      const SizedBox(height: 24),
                      QuickActionsSection(),
                      const SizedBox(height: 24),
                    ],
                  ),
                ),
              ),
            ),
            DashboardBottomNav(
              currentIndex: currentIndex,
              onTap: (i) => setState(() => currentIndex = i),
            )
          ],
        ),
      ),
    );
  }

  Widget _buildAppBar() {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 10),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          const Icon(Icons.menu, color: AppColors.white),
          Text("Automation Hub",
              style: Theme.of(context).textTheme.titleLarge?.copyWith(
                  color: AppColors.white,
                  fontWeight: FontWeight.w600)),
          const Icon(Icons.notifications_none,
              color: AppColors.white),
        ],
      ),
    );
  }
}