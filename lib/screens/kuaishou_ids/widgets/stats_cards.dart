import 'package:flutter/material.dart';
import '../utils/constants.dart';

class StatsCards extends StatelessWidget {
  final int activeCount;
  final int checkingCount;
  final int errorCount;

  const StatsCards({
    super.key,
    required this.activeCount,
    required this.checkingCount,
    required this.errorCount,
  });

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        _buildStatCard(
          count: activeCount,
          label: 'Active',
          color: AppColors.active,
        ),
        const SizedBox(width: 8),
        _buildStatCard(
          count: checkingCount,
          label: 'Checking',
          color: AppColors.checking,
        ),
        const SizedBox(width: 8),
        _buildStatCard(
          count: errorCount,
          label: 'Error',
          color: AppColors.error,
        ),
      ],
    );
  }

  Widget _buildStatCard({
    required int count,
    required String label,
    required Color color,
  }) {
    return Expanded(
      child: Container(
        padding: const EdgeInsets.symmetric(vertical: 12),
        decoration: BoxDecoration(
          color: AppColors.surface,
          borderRadius: BorderRadius.circular(8),
          border: Border.all(color: AppColors.border),
        ),
        child: Column(
          children: [
            Container(
              width: 8,
              height: 8,
              decoration: BoxDecoration(
                color: color,
                shape: BoxShape.circle,
              ),
            ),
            const SizedBox(height: 6),
            Text(
              '$count',
              style: const TextStyle(
                color: AppColors.textPrimary,
                fontSize: 16,
                fontWeight: FontWeight.w600,
              ),
            ),
            const SizedBox(height: 2),
            Text(
              label,
              style: TextStyle(
                color: Colors.grey.shade500,
                fontSize: 12,
              ),
            ),
          ],
        ),
      ),
    );
  }
}