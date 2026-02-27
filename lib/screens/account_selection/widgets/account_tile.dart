import 'package:flutter/material.dart';
import 'account_avatar.dart';
import 'account_details.dart';
import 'selection_indicator.dart';

class AccountTile extends StatelessWidget {
  final Map<String, String> account;
  final int index;
  final bool isSelected;
  final VoidCallback onTap;

  const AccountTile({
    super.key,
    required this.account,
    required this.index,
    required this.isSelected,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        margin: const EdgeInsets.symmetric(horizontal: 8, vertical: 6),
        padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 18),
        decoration: BoxDecoration(
          color: const Color(0x992A2A2A),
          borderRadius: BorderRadius.circular(12),
          border: Border.all(
            color: const Color(0xCC2A2A2A),
            width: 1.0,
          ),
        ),
        child: Row(
          children: [
            AccountAvatar(name: account['name']!, index: index),
            const SizedBox(width: 12),
            Expanded(
              child: AccountDetails(
                name: account['name']!,
                email: account['email']!,
              ),
            ),
            SelectionIndicator(isSelected: isSelected),
          ],
        ),
      ),
    );
  }
}