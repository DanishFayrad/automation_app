import 'package:flutter/material.dart';
import '../controller/system_logs_controller.dart';

class LogCard extends StatelessWidget {
  final LogModel log;

  const LogCard({super.key, required this.log});

  Color getStatusColor() {
    switch (log.status) {
      case LogStatus.success:
        return Colors.green;
      case LogStatus.warning:
        return Colors.orange;
      case LogStatus.error:
        return Colors.red;
    }
  }

  String getStatusText() {
    switch (log.status) {
      case LogStatus.success:
        return "SUCCESS";
      case LogStatus.warning:
        return "WARNING";
      case LogStatus.error:
        return "ERROR";
    }
  }

  @override
  Widget build(BuildContext context) {
    final statusColor = getStatusColor();

    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: const Color(0xFF111827),
        borderRadius: BorderRadius.circular(14),
        border: Border.all(color: Colors.white10),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          /// Status Row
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
                getStatusText(),
                style: TextStyle(
                  color: statusColor,
                  fontWeight: FontWeight.bold,
                  fontSize: 12,
                ),
              ),
            ],
          ),

          const SizedBox(height: 10),

          /// Title
          Text(
            log.title,
            style: const TextStyle(
              color: Colors.white,
              fontWeight: FontWeight.w600,
            ),
          ),

          const SizedBox(height: 4),

          /// Channel
          Text(
            "Channel: ${log.channel}",
            style: const TextStyle(
              color: Colors.white60,
              fontSize: 12,
            ),
          ),

          const SizedBox(height: 12),

          /// Bottom Row
          Row(
            mainAxisAlignment:
            MainAxisAlignment.spaceBetween,
            children: [
              Row(
                children: [
                  const Icon(Icons.access_time,
                      size: 14, color: Colors.white38),
                  const SizedBox(width: 6),
                  Text(
                    log.time,
                    style: const TextStyle(
                        color: Colors.white38, fontSize: 11),
                  ),
                ],
              ),
              Text(
                "ID: ${log.id}",
                style: const TextStyle(
                    color: Colors.white38, fontSize: 11),
              ),
            ],
          ),
        ],
      ),
    );
  }
}
