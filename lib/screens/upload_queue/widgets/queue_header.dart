import 'package:flutter/material.dart';

class QueueHeader extends StatelessWidget {
  const QueueHeader({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
      decoration: BoxDecoration(
        color: const Color(0xFF111827),
        border: Border(
          bottom: BorderSide(
            color: const Color(0x1A9CA3AF),
            width: 1.0,
          ),
        ),
      ),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          IconButton(
            onPressed: () {
              ScaffoldMessenger.of(context).showSnackBar(
                const SnackBar(
                  content: Text('Menu opened'),
                  backgroundColor: Color(0xFF1a73e8),
                ),
              );
            },
            icon: const Icon(Icons.menu, color: Color(0xFFF3F4F6), size: 24),
            padding: const EdgeInsets.all(8),
            constraints: const BoxConstraints(),
            style: ButtonStyle(
              shape: MaterialStateProperty.all(const CircleBorder()),
              overlayColor: MaterialStateProperty.resolveWith<Color?>(
                    (Set<MaterialState> states) {
                  if (states.contains(MaterialState.hovered)) {
                    return const Color(0x1A9CA3AF);
                  }
                  if (states.contains(MaterialState.pressed)) {
                    return const Color(0x339CA3AF);
                  }
                  return Colors.transparent;
                },
              ),
            ),
          ),
          const Text(
            'Upload Queue',
            style: TextStyle(
              fontSize: 20,
              fontWeight: FontWeight.w600,
              color: Color(0xFFF3F4F6),
            ),
          ),
          IconButton(
            onPressed: () {
              ScaffoldMessenger.of(context).showSnackBar(
                const SnackBar(
                  content: Text('Tips & Ideas'),
                  backgroundColor: Color(0xFF1a73e8),
                ),
              );
            },
            icon: Image.asset(
              'assets/images/icon.png',
              width: 20,
              height: 28,
              fit: BoxFit.contain,
            ),
            padding: const EdgeInsets.all(8),
            constraints: const BoxConstraints(),
            style: ButtonStyle(
              shape: MaterialStateProperty.all(const CircleBorder()),
              overlayColor: MaterialStateProperty.resolveWith<Color?>(
                    (Set<MaterialState> states) {
                  if (states.contains(MaterialState.hovered)) {
                    return const Color(0x1A9CA3AF);
                  }
                  if (states.contains(MaterialState.pressed)) {
                    return const Color(0x339CA3AF);
                  }
                  return Colors.transparent;
                },
              ),
            ),
          ),
        ],
      ),
    );
  }
}