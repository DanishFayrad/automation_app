import 'package:flutter/material.dart';
import 'channel_item_tile.dart';
import 'repeat_button.dart';

class RotationSequenceCard extends StatelessWidget {
  const RotationSequenceCard({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(18),
      decoration: BoxDecoration(
        color: const Color(0xFF111827),
        borderRadius: BorderRadius.circular(18),
      ),
      child: const Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text("Rotation Sequence",
              style: TextStyle(
                  color: Colors.white,
                  fontWeight: FontWeight.bold)),
          SizedBox(height: 16),
          ChannelItemTile(
              index: 1,
              title: "Marketing Channel",
              id: "CH-2847",
              isActive: true),
          ChannelItemTile(
              index: 2,
              title: "Sales Channel",
              id: "CH-1923"),
          ChannelItemTile(
              index: 3,
              title: "Support Channel",
              id: "CH-5612"),
          SizedBox(height: 16),
          RepeatButton(),
        ],
      ),
    );
  }
}
