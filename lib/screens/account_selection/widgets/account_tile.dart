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
    return InkWell(
      onTap: onTap,
      borderRadius: BorderRadius.circular(12),
      child: Container(
        padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
        decoration: BoxDecoration(
          color: isSelected ? Colors.blue.withOpacity(0.15) : Colors.transparent,
          borderRadius: BorderRadius.circular(12),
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