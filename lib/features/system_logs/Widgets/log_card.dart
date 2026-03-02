import 'package:flutter/material.dart';
import '../../../core/constants/app_colors.dart';
import '../controller/system_logs_controller.dart';

class LogCard extends StatelessWidget {
  final LogModel log;
  const LogCard({super.key, required this.log});

  Color _getStatusColor() {
    if (log.status == LogStatus.success) return const Color(0xFF22C55E);
    if (log.status == LogStatus.warning) return const Color(0xFFEAB308);
    return const Color(0xFFEF4444);
  }

  @override
  Widget build(BuildContext context) {
    final statusColor = _getStatusColor();

    return Container(
      padding: const EdgeInsets.all(19),
      decoration: BoxDecoration(
        color: AppColors.activeTabBg,
        borderRadius: BorderRadius.circular(10),
        border: Border.all(color: AppColors.inactiveGrey.withOpacity(0.3)),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // Status Row
          Row(
            children: [
              Container(
                width: 8,
                height: 8,
                decoration: BoxDecoration(
                  color: statusColor,
                  shape: BoxShape.circle,
                ),
              ),
              const SizedBox(width: 8),
              Text(
                log.status.name.toUpperCase(),
                style: TextStyle(
                  color: statusColor,
                  fontWeight: FontWeight.bold,
                  fontSize: 11,
                  letterSpacing: 0.5,
                ),
              ),
            ],
          ),
          const SizedBox(height: 8),
          Text(
            log.title,
            style: const TextStyle(
              color: AppColors.white,
              fontWeight: FontWeight.w600,
              fontSize: 15,
            ),
          ),
          const SizedBox(height: 4),
          Text(
            "Channel: ${log.channel}",
            style: const TextStyle(color: AppColors.white60, fontSize: 13),
          ),

          Padding(
            padding: const EdgeInsets.symmetric(vertical: 12),
            child: Divider(color: AppColors.white.withOpacity(0.05), height: 1),
          ),

          // Bottom Metadata Row
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Row(
                children: [
                  Icon(Icons.access_time, size: 14, color: AppColors.white38),
                  const SizedBox(width: 6),
                  Text(
                    log.time,
                    style: TextStyle(color: AppColors.white38, fontSize: 12),
                  ),
                ],
              ),
              Text(
                "ID: ${log.id}",
                style: const TextStyle(color: AppColors.white38, fontSize: 12),
              ),
            ],
          ),
        ],
      ),
    );
  }
}
