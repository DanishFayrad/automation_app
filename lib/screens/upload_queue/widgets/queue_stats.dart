import 'package:flutter/material.dart';

class QueueStats extends StatelessWidget {
  final int total;
  final int pending;
  final int done;
  final int failed;

  const QueueStats({
    super.key,
    required this.total,
    required this.pending,
    required this.done,
    required this.failed,
  });

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        Expanded(child: _buildStatCard('Total', total, Colors.white)),
        const SizedBox(width: 8),
        Expanded(child: _buildStatCard('Pending', pending, Colors.orange)),
        const SizedBox(width: 8),
        Expanded(child: _buildStatCard('Done', done, Colors.green)),
        const SizedBox(width: 8),
        Expanded(child: _buildStatCard('Failed', failed, Colors.red)),
      ],
    );
  }

  Widget _buildStatCard(String label, int value, Color valueColor) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 12),
      decoration: BoxDecoration(
        color: const Color(0xFF1A2634),
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: Colors.grey.shade800, width: 0.5),
      ),
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Text(
            value.toString(),
            style: TextStyle(
              fontSize: 22,
              fontWeight: FontWeight.bold,
              color: valueColor,
            ),
          ),
          const SizedBox(height: 4),
          Text(
            label,
            style: TextStyle(
              fontSize: 12,
              color: Colors.grey.shade400,
              fontWeight: FontWeight.w500,
            ),
          ),
        ],
      ),
    );
  }
}