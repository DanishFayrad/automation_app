import 'package:flutter/material.dart';

class RepeatButton extends StatelessWidget {
  const RepeatButton({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.symmetric(vertical: 14),
      decoration: BoxDecoration(
        color: const Color(0xFFFF8A00).withOpacity(.12),
        borderRadius: BorderRadius.circular(14),
      ),
      alignment: Alignment.center,
      child: const Text(
        "Repeat from Channel 1",
        style: TextStyle(
          color: Color(0xFFFF8A00),
          fontWeight: FontWeight.w600,
          fontSize: 13,
        ),
      ),
    );
  }
}