import 'package:flutter/services.dart';
import 'package:get/get.dart';

class SystemErrorController extends GetxController {
  final referenceId = "ERR-2024-AX7K-9M3P-5Q8W".obs;

  void copyReference() {
    Clipboard.setData(ClipboardData(text: referenceId.value));
    Get.snackbar(
      "Copied",
      "Reference ID copied to clipboard",
      snackPosition: SnackPosition.BOTTOM,
      duration: const Duration(seconds: 2),
    );
  }

  void retryOperation() {
    // Add retry logic here
    Get.snackbar(
      "Retrying",
      "Attempting operation again...",
      snackPosition: SnackPosition.BOTTOM,
    );
  }

  void contactSupport() {
    Get.snackbar(
      "Support",
      "Redirecting to support...",
      snackPosition: SnackPosition.BOTTOM,
    );
  }
}
