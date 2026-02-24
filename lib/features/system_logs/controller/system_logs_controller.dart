import 'package:get/get.dart';

enum LogStatus { success, warning, error }

class LogModel {
  final LogStatus status;
  final String title;
  final String channel;
  final String time;
  final String id;

  LogModel({
    required this.status,
    required this.title,
    required this.channel,
    required this.time,
    required this.id,
  });
}

class SystemLogsController extends GetxController {
  var selectedTab = 0.obs;

  final logs = <LogModel>[
    LogModel(
      status: LogStatus.success,
      title: "Object Detection Completed",
      channel: "#video-stream-01",
      time: "2024-02-16 16:42:21",
      id: "DET-4521",
    ),
    LogModel(
      status: LogStatus.success,
      title: "Face Recognition Executed",
      channel: "#security-cam-03",
      time: "2024-02-16 16:40:15",
      id: "DET-4520",
    ),
    LogModel(
      status: LogStatus.warning,
      title: "Low Confidence Detection",
      channel: "#parking-lot-02",
      time: "2024-02-16 16:38:42",
      id: "DET-4519",
    ),
    LogModel(
      status: LogStatus.success,
      title: "Motion Detection Triggered",
      channel: "#entrance-main",
      time: "2024-02-16 16:35:18",
      id: "DET-4518",
    ),
    LogModel(
      status: LogStatus.success,
      title: "Vehicle Plate Recognition",
      channel: "#gate-scanner-01",
      time: "2024-02-16 16:32:55",
      id: "DET-4517",
    ),
    LogModel(
      status: LogStatus.success,
      title: "Anomaly Detection Alert",
      channel: "#warehouse-04",
      time: "2024-02-16 16:28:33",
      id: "DET-4516",
    ),
  ].obs;

  void changeTab(int index) {
    selectedTab.value = index;
  }
}
