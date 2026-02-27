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
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 8.0),
      child: Row(
        children: [
          Expanded(child: _buildStatCard('Total', total, Colors.white)),
          const SizedBox(width: 8),
          Expanded(child: _buildStatCard('Pending', pending, Colors.orange)),
          const SizedBox(width: 8),
          Expanded(child: _buildStatCard('Done', done, Colors.green)),
          const SizedBox(width: 8),
          Expanded(child: _buildStatCard('Failed', failed, Colors.red)),
        ],
      ),
    );
  }

  Widget _buildStatCard(String label, int value, Color valueColor) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 10),
      decoration: BoxDecoration(
        color: const Color(0xFF111827),
        borderRadius: BorderRadius.circular(10),
        border: Border.all(
          color: const Color(0x1A9CA3AF),
          width: 1.0,
        ),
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
              color: Color(0xFF9CA3AF),
              fontWeight: FontWeight.w500,
            ),
          ),
        ],
      ),
    );
  }
}