import 'package:flutter/material.dart';
import 'widgets/back_button_widget.dart';
import 'widgets/title_section.dart';
import 'widgets/account_list.dart';
import 'widgets/add_account_button.dart';
import 'widgets/security_message.dart';
import 'widgets/continue_button.dart';
import 'widgets/terms_of_service.dart';

class AccountSelectionScreen extends StatefulWidget {
  const AccountSelectionScreen({super.key});

  @override
  State<AccountSelectionScreen> createState() => _AccountSelectionScreenState();
}

class _AccountSelectionScreenState extends State<AccountSelectionScreen> {
  int? _selectedAccountIndex;

  final List<Map<String, String>> accounts = const [
    {
      'name': 'John Anderson',
      'email': 'john.anderson@gmail.com',
    },
    {
      'name': 'Sarah Mitchell',
      'email': 'sarah.mitchell@gmail.com',
    },
    {
      'name': 'Michael Chen',
      'email': 'michael.chen@gmail.com',
    },
    {
      'name': 'Emily Roberts',
      'email': 'emily.roberts@gmail.com',
    },
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.black,
      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.symmetric(horizontal: 24.0, vertical: 0),
          child: ConstrainedBox(
            constraints: const BoxConstraints(maxWidth: 450),
            child: Column(
              mainAxisAlignment: MainAxisAlignment.start,
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [

                const BackButtonWidget(),

                const SizedBox(height: 12),

                const TitleSection(),

                const SizedBox(height: 24),

                AccountListSection(
                  accounts: accounts,
                  selectedIndex: _selectedAccountIndex,
                  onAccountSelected: (index) {
                    setState(() {
                      _selectedAccountIndex = index;
                    });
                  },
                ),

                const SizedBox(height: 20),

                const AddAccountButton(),

                const SizedBox(height: 24),

                const SecurityMessage(),

                const SizedBox(height: 24),

                ContinueButton(
                  isEnabled: _selectedAccountIndex != null,
                  onPressed: () {
                    if (_selectedAccountIndex != null) {
                      _showSnackBar(
                        'Continue with ${accounts[_selectedAccountIndex!]['email']}',
                      );
                    }
                  },
                ),

                const SizedBox(height: 16),

                const TermsOfService(),

                const SizedBox(height: 20),
              ],
            ),
          ),
        ),
      ),
    );
  }

  void _showSnackBar(String message) {
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text(message),
        backgroundColor: Colors.blue.shade800,
        behavior: SnackBarBehavior.floating,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(8),
        ),
      ),
    );
  }
}