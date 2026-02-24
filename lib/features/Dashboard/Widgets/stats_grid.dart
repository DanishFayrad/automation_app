import 'package:flutter/material.dart';
import 'stat_card.dart';

class StatsGrid extends StatelessWidget {
  const StatsGrid({super.key});

  @override
  Widget build(BuildContext context) {
    return const Column(
      children: [
        Row(
          children: [
            Expanded(
              child: StatCard(
                title: "Kuaishou IDs",
                value: "24",
                subtitle: "+3 this week",
                icon: Icons.video_library_outlined,
              ),
            ),
            SizedBox(width: 12),
            Expanded(
              child: StatCard(
                title: "YT Channels",
                value: "12",
                subtitle: "All active",
                icon: Icons.ondemand_video_outlined,
              ),
            ),
          ],
        ),
        SizedBox(height: 12),
        Row(
          children: [
            Expanded(
              child: StatCard(
                title: "Upload Queue",
                value: "4",
                subtitle: "Processing 3",
                icon: Icons.schedule,
              ),
            ),
            SizedBox(width: 12),
            Expanded(
              child: StatCard(
                title: "Success Rate",
                value: "98.5%",
                subtitle: "Last 30 days",
                icon: Icons.check_circle_outline,
              ),
            ),
          ],
        ),
      ],
    );
  }
}
