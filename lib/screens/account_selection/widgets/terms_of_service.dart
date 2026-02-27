import 'package:flutter/material.dart';

class TermsOfService extends StatelessWidget {
  const TermsOfService({super.key});

  @override
  Widget build(BuildContext context) {
    return const Center(
      child: Text(
        'By continuing, you agree to Google\'s Terms of Service',
        style: TextStyle(fontSize: 12, color: Color(0xFF9CA3AF),),
        textAlign: TextAlign.center,
      ),
    );
  }
}