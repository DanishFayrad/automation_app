import 'package:get/get.dart';

class ChannelRotationController extends GetxController {
  var isRotationActive = true.obs;
  var randomOrder = false.obs;
  var notificationsEnabled = true.obs;

  var durationSeconds = 45.obs;
  var cyclesCompleted = 12.obs;

  void toggleRotation(bool value) {
    isRotationActive.value = value;
  }

  void toggleRandomOrder(bool value) {
    randomOrder.value = value;
  }

  void toggleNotifications(bool value) {
    notificationsEnabled.value = value;
  }
}
