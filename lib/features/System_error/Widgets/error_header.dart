import 'package:flutter/material.dart';

class ErrorHeader extends StatelessWidget {
  const ErrorHeader({super.key});

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Stack(
          alignment: Alignment.topRight,
          children: [
            Container(
              width: 100,
              height: 100,
              decoration: BoxDecoration(
                color: const Color(0xFF1A1F28),
                shape: BoxShape.circle,
                border: Border.all(
                  color: Colors.orange.withOpacity(0.2),
                  width: 2,
                ),
              ),
              child: const Icon(
                Icons.warning_rounded,
                color: Colors.orange,
                size: 50,
              ),
            ),
            // The red "X" badge
            Transform.translate(
              offset: const Offset(-5, 5),
              child: Container(
                padding: const EdgeInsets.all(4),
                decoration: const BoxDecoration(
                  color: Colors.red,
                  shape: BoxShape.circle,
                ),
                child: const Icon(Icons.close, size: 14, color: Colors.white),
              ),
            ),
          ],
        ),
        const SizedBox(height: 32),
        const Text(
          "System Error Occurred",
          style: TextStyle(
            fontSize: 24,
            fontWeight: FontWeight.bold,
            color: Colors.white,
          ),
          textAlign: TextAlign.center,
        ),
        const SizedBox(height: 12),
        const Padding(
          padding: EdgeInsets.symmetric(horizontal: 20),
          child: Text(
            "We encountered an unexpected error while processing your automation workflow. Please try again or contact support if the issue persists.",
            textAlign: TextAlign.center,
            style: TextStyle(color: Colors.white60, fontSize: 14, height: 1.5),
          ),
        ),
      ],
    );
  }
}
