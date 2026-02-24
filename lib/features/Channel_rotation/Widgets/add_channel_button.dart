import 'package:flutter/material.dart';

class AddChannelButton extends StatelessWidget {
  const AddChannelButton({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.symmetric(vertical: 16),
      decoration: BoxDecoration(
        color: Colors.blue,
        borderRadius: BorderRadius.circular(16),
      ),
      alignment: Alignment.center,
      child: const Text(
        "+ Add Channel to Sequence",
        style: TextStyle(
            color: Colors.white,
            fontWeight: FontWeight.w600),
      ),
    );
  }
}
