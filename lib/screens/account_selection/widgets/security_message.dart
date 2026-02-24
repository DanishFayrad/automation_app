import 'package:flutter/material.dart';

class SecurityMessage extends StatelessWidget {
  const SecurityMessage({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: const Color(0xFF1A1A1A),
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: Colors.grey.shade800),
      ),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Icon(Icons.lock_outline, size: 18, color: Colors.blue.shade300),
          const SizedBox(width: 12),
          Expanded(
            child: Text(
              'Secure Sign-In: No email or password is stored on this device. Your credentials are verified through Google\'s secure authentication.',
              style: TextStyle(fontSize: 13, color: Colors.grey.shade400, height: 1.4),
            ),
          ),
        ],
      ),
    );
  }
}