import 'package:flutter/material.dart';

class ErrorHeader extends StatelessWidget {
  const ErrorHeader({super.key});

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Stack(
          children: [
            Container(
              width: 100,
              height: 100,
              decoration: BoxDecoration(
                color: Colors.orange.withOpacity(.15),
                shape: BoxShape.circle,
              ),
              child: const Icon(
                Icons.warning_amber_rounded,
                color: Colors.orange,
                size: 50,
              ),
            ),
            const Positioned(
              right: 0,
              top: 0,
              child: CircleAvatar(
                radius: 12,
                backgroundColor: Colors.red,
                child: Icon(Icons.close,
                    size: 14, color: Colors.white),
              ),
            ),
          ],
        ),
        const SizedBox(height: 24),
        const Text(
          "System Error Occurred",
          style: TextStyle(
            fontSize: 20,
            fontWeight: FontWeight.bold,
            color: Colors.white,
          ),
          textAlign: TextAlign.center,
        ),
        const SizedBox(height: 10),
        const Text(
          "We encountered an unexpected error while processing your automation workflow. Please try again or contact support if the issue persists.",
          textAlign: TextAlign.center,
          style: TextStyle(
            color: Colors.white60,
            fontSize: 13,
          ),
        ),
      ],
    );
  }
}
