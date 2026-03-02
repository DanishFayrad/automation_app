import 'package:flutter/material.dart';
import 'stat_card.dart';

class StatItem {
  final String title;
  final String value;
  final String subtitle;
  final String iconPath;
  const StatItem({
    required this.title,
    required this.value,
    required this.subtitle,
    required this.iconPath,
  });
}

class StatsGrid extends StatelessWidget {
  const StatsGrid({super.key});
  @override
  Widget build(BuildContext context) {
    final stats = [
      const StatItem(
        title: "Kuaishou IDs",
        value: "24",
        subtitle: "+3 this week",
        iconPath: "assets/images/kuaishou.png",
      ),
      const StatItem(
        title: "YT Channels",
        value: "12",
        subtitle: "All active",
        iconPath: "assets/images/youtube.png",
      ),
      const StatItem(
        title: "Upload Queue",
        value: "47",
        subtitle: "Processing 3",
        iconPath: "assets/images/upload.png",
      ),
      const StatItem(
        title: "Success Rate",
        value: "98.5%",
        subtitle: "Last 30 days",
        iconPath: "assets/images/success.png",
      ),
    ];
    final width = MediaQuery.of(context).size.width;
    int crossAxisCount = 2;
    if (width > 1000) {
      crossAxisCount = 4;
    } else if (width > 700) {
      crossAxisCount = 3;
    }
    return GridView.builder(
      shrinkWrap: true,
      physics: const NeverScrollableScrollPhysics(),
      itemCount: stats.length,
      gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
        crossAxisCount: crossAxisCount,
        crossAxisSpacing: 20,
        mainAxisSpacing: 20,
        childAspectRatio: 1.00,
      ),
      itemBuilder: (context, index) {
        return StatCard(item: stats[index]);
      },
    );
  }
}
