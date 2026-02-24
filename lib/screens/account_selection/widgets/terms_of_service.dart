import 'package:flutter/material.dart';

class TermsOfService extends StatelessWidget {
  const TermsOfService({super.key});

  @override
  Widget build(BuildContext context) {
    return Text(
      'By continuing, you agree to Google\'s Terms of Service',
      style: TextStyle(fontSize: 12, color: Colors.grey.shade500),
      textAlign: TextAlign.center,
    );
  }
}