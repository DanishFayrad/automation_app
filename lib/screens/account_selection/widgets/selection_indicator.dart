import 'package:flutter/material.dart';

class SelectionIndicator extends StatelessWidget {
  final bool isSelected;

  const SelectionIndicator({super.key, required this.isSelected});

  @override
  Widget build(BuildContext context) {
    if (isSelected) {
      return const Icon(Icons.check_circle, color: Color(0xFF1A73E8), size: 22);
    }
    return Container(
      width: 22,
      height: 22,
      decoration: BoxDecoration(
        shape: BoxShape.circle,
        border: Border.all(
          color: const Color(0xFF9CA3AF),
          width: 2,
        ),
      ),
    );
  }
}