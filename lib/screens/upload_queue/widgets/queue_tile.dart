import 'package:flutter/material.dart';
import '../models/queue_item.dart';

class QueueTile extends StatelessWidget {
  final QueueItem item;

  const QueueTile({super.key, required this.item});

  Color _getStatusColor(String status) {
    switch (status) {
      case 'Completed':
        return Colors.green;
      case 'Uploading':
        return Colors.blue;
      case 'Failed':
        return const Color(0xFFF87171);
      case 'Pending':
        return const Color(0xFFFACC15);
      default:
        return Colors.grey;
    }
  }

  Color _getTileBorderColor(String status) {
    switch (status) {
      case 'Uploading':
        return Colors.blue;
      case 'Failed':
        return const Color(0xFFF87171);
      default:
        return const Color(0x1A9CA3AF);
    }
  }

  @override
  Widget build(BuildContext context) {
    final statusColor = _getStatusColor(item.status);
    final tileBorderColor = _getTileBorderColor(item.status);
    const Color myGrey = Color(0xFF9CA3AF);
    final bool isFailed = item.status == 'Failed';

    return Container(
      margin: const EdgeInsets.symmetric(horizontal: 14, vertical: 7),
      decoration: BoxDecoration(
        color: const Color(0xFF111827),
        borderRadius: BorderRadius.circular(12),
        border: Border.all(
          color: tileBorderColor,
          width: 1.0,
        ),
      ),
      child: Padding(
        padding: const EdgeInsets.fromLTRB(10, 10, 10, 14),
        child: IntrinsicHeight(
          child: Column(
            children: [
              Row(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Stack(
                    children: [
                      Container(
                        width: 100,
                        height: 80,
                        decoration: BoxDecoration(
                          gradient: const LinearGradient(
                            begin: Alignment.topLeft,
                            end: Alignment.bottomRight,
                            colors: [
                              Color(0xFF2A3747),
                              Color(0xFF1A2634),
                            ],
                          ),
                          borderRadius: BorderRadius.circular(10),
                          border: Border.all(
                            color: Colors.grey.shade800,
                            width: 1,
                          ),
                        ),
                        child: Center(
                          child: Icon(
                            Icons.image_rounded,
                            size: 36,
                            color: Colors.grey.shade600,
                          ),
                        ),
                      ),
                      if (isFailed)
                        Positioned(
                          left: 34,
                          top: 20,
                          child: Container(
                            width: 32,
                            height: 32,
                            decoration: const BoxDecoration(
                              color: Colors.red,
                              shape: BoxShape.circle,
                            ),
                            child: const Icon(
                              Icons.error_outline,
                              color: Colors.white,
                              size: 18,
                            ),
                          ),
                        ),
                    ],
                  ),
                  const SizedBox(width: 12),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Padding(
                          padding: const EdgeInsets.only(top: 4),
                          child: Text(
                            item.title,
                            style: const TextStyle(
                              fontSize: 14,
                              fontWeight: FontWeight.w800,
                              color: Colors.white,
                            ),
                            maxLines: 2,
                          ),
                        ),
                        const SizedBox(height: 7),
                        Row(
                          children: [
                            SizedBox(
                              width: 13.5,
                              height: 16,
                              child: Center(
                                child: Image.asset(
                                  'assets/images/youtube.png',
                                  width: 13.5,
                                  height: 16,
                                  fit: BoxFit.contain,
                                ),
                              ),
                            ),
                            const SizedBox(width: 6),
                            Expanded(
                              child: Text(
                                item.channel,
                                style: const TextStyle(
                                  fontSize: 12,
                                  color: myGrey,
                                ),
                                maxLines: 1,
                                overflow: TextOverflow.ellipsis,
                              ),
                            ),
                          ],
                        ),
                        const SizedBox(height: 7),
                        Row(
                          children: [
                            Container(
                              width: 6,
                              height: 8,
                              decoration: BoxDecoration(
                                color: statusColor,
                                shape: BoxShape.circle,
                              ),
                            ),
                            const SizedBox(width: 6),
                            Text(
                              item.status,
                              style: TextStyle(
                                fontSize: 13,
                                color: statusColor,
                                fontWeight: FontWeight.w600,
                              ),
                            ),
                          ],
                        ),
                        if (isFailed) ...[
                          const SizedBox(height: 6),
                          Padding(
                            padding: const EdgeInsets.only(right: 8.0, bottom: 0), // right aur bottom padding
                            child: const Text(
                              'Network error - Connection timeout',
                              maxLines: 2,
                              overflow: TextOverflow.ellipsis,
                              style: TextStyle(
                                fontSize: 12,
                                color: myGrey,
                                fontWeight: FontWeight.w400,
                              ),
                            ),
                          ),
                        ],
                        const SizedBox(height: 0),
                        if (item.status == 'Uploading' &&
                            item.progress != null) ...[
                          FractionallySizedBox(
                            widthFactor: 1.0,
                            alignment: Alignment.centerLeft,
                            child: ClipRRect(
                              borderRadius: BorderRadius.circular(2),
                              child: LinearProgressIndicator(
                                value: item.progress! / 100,
                                backgroundColor: Colors.grey.shade800,
                                valueColor:
                                const AlwaysStoppedAnimation<Color>(
                                    Colors.blue),
                                minHeight: 6,
                              ),
                            ),
                          ),
                          const SizedBox(height: 4),
                          Row(
                            children: [
                              Expanded(
                                child: Text(
                                  '${item.progress}% - ${item.speed ?? ''}',
                                  style: const TextStyle(
                                    fontSize: 12,
                                    color: myGrey,
                                    fontWeight: FontWeight.w500,
                                  ),
                                  overflow: TextOverflow.ellipsis,
                                  maxLines: 1,
                                ),
                              ),
                            ],
                          ),
                        ],
                      ],
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 14),
              Row(
                crossAxisAlignment: CrossAxisAlignment.center,
                children: [
                  Expanded(
                    child: Text(
                      'From: ${item.from ?? 'Unknown'}',
                      style: const TextStyle(
                        fontSize: 12,
                        color: myGrey,
                        fontWeight: FontWeight.w400,
                      ),
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                    ),
                  ),
                  if (isFailed)
                    ElevatedButton.icon(
                      onPressed: () {},
                      style: ElevatedButton.styleFrom(
                        backgroundColor: Colors.red,
                        padding: const EdgeInsets.symmetric(
                            horizontal: 16, vertical: 10),
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(10),
                        ),
                      ),
                      icon: const Icon(Icons.refresh,
                          size: 16, color: Colors.white),
                      label: const Text(
                        'Retry',
                        style: TextStyle(color: Colors.white),
                      ),
                    )
                  else ...[
                    const SizedBox(width: 8),
                    Text(
                      _getTimeText(),
                      style: const TextStyle(
                        fontSize: 11,
                        color: myGrey,
                        fontWeight: FontWeight.w400,
                      ),
                    ),
                  ],
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }

  String _getTimeText() {
    if (item.time != null) return item.time!;
    if (item.status == 'Uploading') return 'Uploading now';
    if (item.status == 'Pending') return 'In queue';
    return 'Just now';
  }
}