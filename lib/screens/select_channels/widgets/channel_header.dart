import 'package:flutter/material.dart';
import 'back_button_widget.dart';

class HeaderWidget extends StatelessWidget {
  final int selectedCount;

  const HeaderWidget({
    super.key,
    required this.selectedCount,
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          children: [
            BackButtonWidget(
              onPressed: () => Navigator.pop(context),
            ),
            Expanded(
              child: Center(
                child: const Text(
                  'Select Channels',
                  style: TextStyle(
                    fontSize: 24,
                    fontWeight: FontWeight.bold,
                    color: Colors.white,
                  ),
                ),
              ),
            ),
            const SizedBox(width: 40),
          ],
        ),

        const Divider(
          color: Colors.white,
          thickness: 1,
          height: 8,
        ),

        const SizedBox(height: 24),

        const Padding(
          padding: EdgeInsets.symmetric(horizontal: 16),
          child: Text(
            'Choose Your Channels',
            style: TextStyle(
              fontSize: 20,
              fontWeight: FontWeight.bold,
              color: Colors.white,
            ),
          ),
        ),

        const SizedBox(height: 8),

        Padding(
          padding: const EdgeInsets.symmetric(horizontal: 16),
          child: Text(
            'Select one or more YouTube channels you manage to continue with automation setup.',
            style: TextStyle(
              fontSize: 14,
              color: Colors.grey.shade400,
              height: 1.4,
            ),
          ),
        ),

        const SizedBox(height: 16),

        Padding(
          padding: const EdgeInsets.symmetric(horizontal: 16),
          child: Container(
            width: double.infinity,
            padding: const EdgeInsets.symmetric(
              horizontal: 16,
              vertical: 12,
            ),
            decoration: BoxDecoration(
              color: Colors.white,
              borderRadius: BorderRadius.circular(12),
            ),
            child: Row(
              children: [
                Icon(
                  Icons.check_circle,
                  color: const Color(0xFF1a73e8),
                  size: 20,
                ),
                const SizedBox(width: 8),
                Text(
                  '$selectedCount selected',
                  style: const TextStyle(
                    fontSize: 14,
                    fontWeight: FontWeight.w600,
                    color: Color(0xFF1a73e8),
                  ),
                ),
              ],
            ),
          ),
        ),
      ],
    );
  }
}