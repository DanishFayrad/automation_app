import 'package:flutter/material.dart';
import 'activity_tile.dart';
import '../../../core/constants/app_colors.dart';

class RecentActivitySection extends StatelessWidget {
  const RecentActivitySection({super.key});

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Text("Recent Activity",
                style: TextStyle(
                    color: AppColors.white,
                    fontWeight: FontWeight.bold)),
            Text("View All",
                style: TextStyle(color: AppColors.primaryBlue)),
          ],
        ),
        const SizedBox(height: 12),
        const ActivityTile(
          title: "Video uploaded successfully",
          subtitle: "Channel: Tech Reviews • 5 mins ago",
          icon: Icons.cloud_upload_outlined,
        ),
        const SizedBox(height: 10),
        const ActivityTile(
          title: "Sync completed",
          subtitle: "12 new videos detected • 18 mins ago",
          icon: Icons.sync,
        ),
        const SizedBox(height: 10),
        const ActivityTile(
          title: "New channel added",
          subtitle: "Gaming Highlights • 1 hour ago",
          icon: Icons.add_circle_outline,
        ),
      ],
    );
  }
}
