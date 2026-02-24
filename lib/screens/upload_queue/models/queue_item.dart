class QueueItem {
  final String title;
  final String channel;
  final String status;
  final String? from;
  final String? time;
  final int? progress;
  final String? speed;
  final String? error;
  final bool showRetry;
  final String? queueStatus;

  QueueItem({
    required this.title,
    required this.channel,
    required this.status,
    this.from,
    this.time,
    this.progress,
    this.speed,
    this.error,
    this.showRetry = false,
    this.queueStatus,
  });
}