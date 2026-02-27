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
    return Column(
      children: List.generate(accounts.length, (index) {
        return AccountTile(
          account: accounts[index],
          index: index,
          isSelected: selectedIndex == index,
          onTap: () => onAccountSelected(index),
        );
      }),
    );
  }
}