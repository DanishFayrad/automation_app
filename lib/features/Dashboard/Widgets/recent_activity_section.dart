import 'package:flutter/material.dart';
import 'package:jerrysmm/core/constants/app_colors.dart';
import 'activity_tile.dart';


class RecentActivitySection extends StatelessWidget {
  const RecentActivitySection({super.key});

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        /// Header
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: const [
            Text(
              "Recent Activity",
              style: TextStyle(
                color: Colors.white,
                fontSize: 16,
                fontWeight: FontWeight.w600,
              ),
            ),
            Text(
              "View All",
              style: TextStyle(
                color: Color(0xFF3B82F6),
                fontSize: 13,
                fontWeight: FontWeight.w500,
              ),
            ),
          ],
        ),

        const SizedBox(height: 14),

        /// Activity Tiles
        ActivityTile(
          title: "Video uploaded successfully",
          subtitle: "Channel: Tech Reviews • 5 mins ago",
          iconAsset: "assets/images/upload.png",
          iconBgColor: AppColors.dcardcolors,
        ),

        const SizedBox(height: 10),

        ActivityTile(
          title: "Sync completed",
          subtitle: "12 new videos detected • 18 mins ago",
          iconAsset: "assets/images/sync.png",
          iconBgColor: AppColors.dcardcolors,
        ),

        const SizedBox(height: 10),

        ActivityTile(
          title: "New channel added",
          subtitle: "Gaming Highlights • 1 hour ago",
          iconAsset: "assets/images/star.png",
          iconBgColor:AppColors.dcardcolors,
        ),
      ],
    );
  }
}