import 'package:flutter/material.dart';

class BottomNav extends StatelessWidget {
  final int currentIndex;

  const BottomNav({super.key, required this.currentIndex});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(vertical: 8),
      decoration: BoxDecoration(
        color: const Color(0xFF111827),
        border: const Border(
          top: BorderSide(
            color: Color(0x1A9CA3AF),
            width: 1.0,
          ),
        ),
      ),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceAround,
        children: [
          _buildNavItem('home', 'Home', 0),
          _buildNavItem('queue', 'Queue', 1),
          _buildNavItem('stats', 'Stats', 2),
          _buildNavItem('settings', 'Settings', 3),
        ],
      ),
    );
  }

  Widget _buildNavItem(String assetName, String label, int index) {
    final isSelected = currentIndex == index;
    final color = isSelected ? Colors.blue : const Color(0xFF9CA3AF);

    return Column(
      mainAxisSize: MainAxisSize.min,
      children: [
        Image.asset(
          'assets/images/$assetName.png',
          width: 20,
          height: 28,
          color: color,
          fit: BoxFit.contain,
        ),
        const SizedBox(height: 4),
        Text(
          label,
          style: TextStyle(
            color: color,
            fontSize: 12,
            fontWeight: isSelected ? FontWeight.w500 : FontWeight.normal,
          ),
        ),
      ],
    );
  }
}