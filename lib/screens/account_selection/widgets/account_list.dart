import 'package:flutter/material.dart';
import 'account_tile.dart';

class AccountListSection extends StatelessWidget {
  final List<Map<String, String>> accounts;
  final int? selectedIndex;
  final Function(int) onAccountSelected;

  const AccountListSection({
    super.key,
    required this.accounts,
    required this.selectedIndex,
    required this.onAccountSelected,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        border: Border.all(color: Colors.grey.shade800),
        borderRadius: BorderRadius.circular(12),
        color: const Color(0xFF1A1A1A),
      ),
      child: Column(
        children: [
          for (int i = 0; i < accounts.length; i++) ...[
            AccountTile(
              account: accounts[i],
              index: i,
              isSelected: selectedIndex == i,
              onTap: () => onAccountSelected(i),
            ),
            if (i < accounts.length - 1)
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 16),
                child: Divider(height: 1, color: Colors.grey.shade800),
              ),
          ],
        ],
      ),
    );
  }
}