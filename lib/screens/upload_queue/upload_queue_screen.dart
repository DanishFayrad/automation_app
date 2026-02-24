import 'package:flutter/material.dart';
import 'models/queue_item.dart';
import 'widgets/queue_header.dart';
import 'widgets/queue_stats.dart';
import 'widgets/queue_tile.dart';
import 'widgets/bottom_nav.dart';

class UploadQueueScreen extends StatefulWidget {
  const UploadQueueScreen({super.key});

  @override
  State<UploadQueueScreen> createState() => _UploadQueueScreenState();
}

class _UploadQueueScreenState extends State<UploadQueueScreen> {
  late List<QueueItem> queueItems;

  @override
  void initState() {
    super.initState();
    queueItems = _getInitialItems();
  }

  List<QueueItem> _getInitialItems() {
    return [
      QueueItem(
        title: 'Easy Pasta Recipe Tutorial',
        channel: 'Cooking Channel',
        status: 'Completed',
        from: '@kuaishou_chef',
        time: '2 hours ago',
      ),
      QueueItem(
        title: 'Epic Gaming Moments #45',
        channel: 'Gaming Pro',
        status: 'Uploading',
        progress: 67,
        speed: '2.3 MB/s',
        from: '@kuaishou_gamer',
        queueStatus: 'Uploading now',
      ),
      QueueItem(
        title: 'Amazing Travel Vlog - Day 3',
        channel: 'Travel Diaries',
        status: 'Completed',
        from: '@kuaishou_travel',
        time: '5 hours ago',
      ),
      QueueItem(
        title: '30 Min Full Body Workout',
        channel: 'Fitness Hub',
        status: 'Failed',
        error: 'Network error - Connection timeout',
        from: '@kuaishou_fitness',
        showRetry: true,
      ),
      QueueItem(
        title: 'Guitar Cover - Popular Song',
        channel: 'Music Studio',
        status: 'Completed',
        from: '@kuaishou_music',
        time: '1 day ago',
      ),
      QueueItem(
        title: 'Latest Phone Review 2024',
        channel: 'Tech Reviews',
        status: 'Pending',
        from: '@kuaishou_tech',
        queueStatus: 'In queue',
      ),
      QueueItem(
        title: 'Spring Fashion Haul 2024',
        channel: 'Style Guide',
        status: 'Completed',
        from: '@kuaishou_fashion',
        time: '1 day ago',
      ),
      QueueItem(
        title: 'Hilarious Comedy Sketch #12',
        channel: 'Comedy Central',
        status: 'Pending',
        from: '@kuaishou_comedy',
        queueStatus: 'In queue',
      ),
    ];
  }

  int get totalItems => queueItems.length;
  int get pendingItems => queueItems.where((item) => item.status == 'Pending').length;
  int get completedItems => queueItems.where((item) => item.status == 'Completed').length;
  int get failedItems => queueItems.where((item) => item.status == 'Failed').length;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.black,
      body: SafeArea(
        child: Column(
          children: [
            const QueueHeader(),
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 12),
              child: QueueStats(
                total: totalItems,
                pending: pendingItems,
                done: completedItems,
                failed: failedItems,
              ),
            ),
            Expanded(
              child: ListView.builder(
                padding: EdgeInsets.zero,
                itemCount: queueItems.length,
                itemBuilder: (context, index) {
                  return QueueTile(item: queueItems[index]);
                },
              ),
            ),
            const BottomNav(currentIndex: 1),
          ],
        ),
      ),
    );
  }
}