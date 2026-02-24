import 'package:flutter/material.dart';

class ChannelItemTile extends StatelessWidget {
  final int index;
  final String title;
  final String id;
  final bool isActive;

  const ChannelItemTile({
    super.key,
    required this.index,
    required this.title,
    required this.id,
    this.isActive = false,
  });

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 18),
      child: Row(
        children: [
          Container(
            width: 34,
            height: 34,
            alignment: Alignment.center,
            decoration: BoxDecoration(
              color: Colors.blue,
              borderRadius: BorderRadius.circular(10),
            ),
            child: Text("$index",
                style: const TextStyle(color: Colors.white)),
          ),
          const SizedBox(width: 12),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(title,
                    style: const TextStyle(
                        color: Colors.white,
                        fontWeight: FontWeight.w500)),
                Text("ID: $id",
                    style: const TextStyle(
                        color: Colors.white60,
                        fontSize: 12)),
              ],
            ),
          ),
          Container(
            padding: const EdgeInsets.all(8),
            decoration: BoxDecoration(
              color: isActive
                  ? Colors.green.withOpacity(.2)
                  : Colors.white10,
              borderRadius: BorderRadius.circular(8),
            ),
            child: Icon(
              isActive ? Icons.check : Icons.circle,
              size: 16,
              color: isActive ? Colors.green : Colors.white38,
            ),
          )
        ],
      ),
    );
  }
}
