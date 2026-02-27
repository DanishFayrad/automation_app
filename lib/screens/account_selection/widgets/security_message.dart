import 'package:flutter/material.dart';

class SecurityMessage extends StatelessWidget {
  const SecurityMessage({super.key});

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Container(
          margin: const EdgeInsets.symmetric(horizontal: 24, vertical: 0),
          padding: const EdgeInsets.symmetric(horizontal: 19, vertical: 18),
          decoration: BoxDecoration(
            color: const Color(0x662A2A2A),
            borderRadius: BorderRadius.circular(12),
            border: Border.all(
              color: const Color(0xCC2A2A2A),
              width: 1.0,
            ),
          ),
          child: Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              SizedBox(
                width: 18,
                height: 26,
                child: Image.asset(
                  'assets/images/security.png',
                  width: 18,
                  height: 22,
                  fit: BoxFit.contain,
                ),
              ),
              const SizedBox(width: 12),
              Expanded(
                child: RichText(
                  text: TextSpan(
                    style: TextStyle(
                      fontSize: 14,
                      color: Colors.grey.shade300,
                      height: 1.5,
                    ),
                    children: const [
                      TextSpan(
                        text: 'Secure Sign-In: ',
                        style: TextStyle(fontWeight: FontWeight.bold),
                      ),
                      TextSpan(
                        text: 'No email or password is stored on this device. Your credentials are verified through Google\'s secure authentication.',
                      ),
                    ],
                  ),
                ),
              ),
            ],
          ),
        ),
        const SizedBox(height: 45),
        Container(
          width: double.infinity,
          height: 1,
          color: const Color(0xCC2A2A2A),
        ),
      ],
    );
  }
}