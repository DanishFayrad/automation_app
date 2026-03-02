import 'package:flutter/material.dart';

class RotationSequenceCard extends StatelessWidget {
  const RotationSequenceCard({super.key});

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const Padding(
          padding: EdgeInsets.only(left: 4, bottom: 12),
          child: Text(
            "Rotation Sequence",
            style: TextStyle(
              color: Colors.white,
              fontWeight: FontWeight.w600,
              fontSize: 16,
            ),
          ),
        ),
        Container(
          padding: const EdgeInsets.all(24),
          decoration: BoxDecoration(
            color: const Color(0xFF1A1F28),
            borderRadius: BorderRadius.circular(24),
            border: Border.all(color: const Color(0xFF2A3441), width: 1.5),
          ),
          child: Column(
            children: [
              const ChannelItemTile(
                index: 1,
                title: "Marketing Channel",
                id: "CH-2847",
                color: Color(0xFF9333EA),
                status: ChannelStatus.completed,
              ),
              const _Connector(icon: Icons.south, color: Color(0xFF3B82F6)),
              const ChannelItemTile(
                index: 2,
                title: "Sales Channel",
                id: "CH-1923",
                color: Color(0xFF2563EB),
                status: ChannelStatus.waiting,
              ),
              const _Connector(icon: Icons.south, color: Color(0xFF3B82F6)),
              const ChannelItemTile(
                index: 3,
                title: "Support Channel",
                id: "CH-5612",
                color: Color(0xFF0D9488),
                status: ChannelStatus.waiting,
              ),
              const _Connector(icon: Icons.refresh, color: Color(0xFFF97316)),
              const SizedBox(height: 8),
              const RepeatButton(),
            ],
          ),
        ),
      ],
    );
  }
}

enum ChannelStatus { completed, waiting }

class ChannelItemTile extends StatelessWidget {
  final int index;
  final String title;
  final String id;
  final Color color;
  final ChannelStatus status;

  const ChannelItemTile({
    super.key,
    required this.index,
    required this.title,
    required this.id,
    required this.color,
    required this.status,
  });

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        // Index Box
        Container(
          width: 48,
          height: 48,
          decoration: BoxDecoration(
            color: color,
            borderRadius: BorderRadius.circular(12),
          ),
          alignment: Alignment.center,
          child: Text(
            index.toString(),
            style: const TextStyle(
              color: Colors.white,
              fontWeight: FontWeight.bold,
              fontSize: 18,
            ),
          ),
        ),
        const SizedBox(width: 16),
        // Text Content
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                title,
                style: const TextStyle(
                  color: Colors.white,
                  fontWeight: FontWeight.w600,
                  fontSize: 15,
                ),
              ),
              const SizedBox(height: 2),
              Text(
                "ID: $id",
                style: const TextStyle(color: Color(0xFF9CA3AF), fontSize: 13),
              ),
            ],
          ),
        ),
        // Status Icon
        Container(
          width: 38,
          height: 38,
          decoration: BoxDecoration(
            color: status == ChannelStatus.completed
                ? const Color(0xFF064E3B).withOpacity(0.5)
                : const Color(0xFF1F2937),
            borderRadius: BorderRadius.circular(10),
          ),
          child: Icon(
            status == ChannelStatus.completed
                ? Icons.check
                : Icons.access_time_filled,
            size: 18,
            color: status == ChannelStatus.completed
                ? const Color(0xFF10B981)
                : const Color(0xFF4B5563),
          ),
        ),
      ],
    );
  }
}

class _Connector extends StatelessWidget {
  final IconData icon;
  final Color color;

  const _Connector({required this.icon, required this.color});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 8),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Container(
            width: 6,
            height: 6,
            decoration: BoxDecoration(
              color: color.withOpacity(0.6),
              shape: BoxShape.circle,
            ),
          ),
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 12),
            child: Icon(icon, color: color, size: 20),
          ),
          Container(
            width: 6,
            height: 6,
            decoration: BoxDecoration(
              color: color.withOpacity(0.6),
              shape: BoxShape.circle,
            ),
          ),
        ],
      ),
    );
  }
}

class RepeatButton extends StatelessWidget {
  const RepeatButton({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.symmetric(vertical: 18),
      decoration: BoxDecoration(
        color: const Color(0xFF0F172A),
        borderRadius: BorderRadius.circular(16),
        border: Border.all(
          color: const Color(0xFF2A3441),
          width: 1,
        ),
      ),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          const Icon(Icons.repeat, color: Color(0xFFF97316), size: 20),
          const SizedBox(width: 10),
          const Text(
            "Repeat from Channel 1",
            style: TextStyle(
              color: Color(0xFFF97316),
              fontWeight: FontWeight.bold,
              fontSize: 14,
            ),
          ),
        ],
      ),
    );
  }
}
