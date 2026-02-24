import 'package:flutter/material.dart';

class AccountAvatar extends StatelessWidget {
  final String name;
  final int index;

  const AccountAvatar({super.key, required this.name, required this.index});

  Color _getAvatarColor() {
    const colors = [
      Color(0xFF1A73E8),
      Color(0xFFE94235),
      Color(0xFF34A853),
      Color(0xFFF9AB00),
    ];
    return colors[index % colors.length];
  }

  @override
  Widget build(BuildContext context) {
    return CircleAvatar(
      radius: 20,
      backgroundColor: _getAvatarColor(),
      child: Text(
        name[0],
        style: const TextStyle(
          color: Colors.white,
          fontSize: 18,
          fontWeight: FontWeight.w400,
        ),
      ),
    );
  }
}