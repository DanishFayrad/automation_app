import 'package:flutter/material.dart';
import '/screens/upload_queue/upload_queue_screen.dart';

class SaveButtonWidget extends StatelessWidget {
  final bool isEnabled;

  const SaveButtonWidget({
    super.key,
    required this.isEnabled,
  });

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.all(16),
      child: SizedBox(
        width: double.infinity,
        height: 50,
        child: ElevatedButton(
          onPressed: isEnabled
              ? () {
            print('Save button pressed');
            Navigator.push(
              context,
              MaterialPageRoute(builder: (context) => const UploadQueueScreen()),
            );
          }
              : null,
          style: ElevatedButton.styleFrom(
            backgroundColor: const Color(0xFF1a73e8),
            disabledBackgroundColor: Colors.grey.shade800,
            foregroundColor: Colors.white,
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(12),
            ),
          ),
          child: const Text(
            'Save & Continue',
            style: TextStyle(
              fontSize: 16,
              fontWeight: FontWeight.w600,
            ),
          ),
        ),
      ),
    );
  }
}